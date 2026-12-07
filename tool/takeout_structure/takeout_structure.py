#!/usr/bin/env python3
"""Summarise the *structure* of a Google Takeout YouTube history export.

Purpose: answer docs/OPEN_QUESTIONS.md Q1 without exposing personal data.

What it reports:
  - which files look like activity-history JSON (by content, not by name)
  - record count, field names/paths, value types, presence counts, string lengths
  - timestamp *shapes* (digits replaced by 9), precision, ordering
  - URL *patterns* (IDs, handles and other path segments replaced by placeholders)
  - duplicate/near-duplicate counts relevant to deduplication design
  - product labels (header, products, activityControls, details.name) and the
    common localised title prefix (e.g. "Watched"), but only values that occur
    at least MIN_LABEL_COUNT times, so rare (potentially personal) values are
    never printed

What it never reports: video titles, channel names, video/channel IDs, handles,
full URLs, or individual timestamps.

Safety: standard library only, no network access, read-only. A zip is read in
place (nothing extracted to disk). Review the output before sharing it.

Usage:
  python3 -I takeout_structure.py <watch-history.json | takeout.zip> [--out report.json]
"""

import argparse
import collections
import json
import re
import sys
import zipfile
from datetime import datetime
from urllib.parse import parse_qsl, urlsplit

TOOL_VERSION = "1"
MAX_ENTRY_BYTES = 2 * 1024**3  # refuse anything larger (zip-bomb / memory guard)
SNIFF_BYTES = 4096
MIN_LABEL_COUNT = 20  # label values rarer than this are never printed
LABEL_PATHS = {"header", "products[]", "activityControls[]", "details[].name"}
SAFE_PATH_SEGMENTS = {
    "watch", "shorts", "live", "embed", "channel", "c", "user", "playlist",
    "results", "post", "feed", "browse", "v", "e", "attribution_link",
}
VIDEO_ID = re.compile(r"^[A-Za-z0-9_-]{11}$")
CHANNEL_ID = re.compile(r"^UC[A-Za-z0-9_-]{22}$")


def time_shape(s):
    return re.sub(r"\d", "9", s)


def parse_time(s):
    try:
        return datetime.fromisoformat(s.replace("Z", "+00:00"))
    except (ValueError, AttributeError):
        return None


def url_pattern(u):
    """Return a URL with every potentially identifying part replaced."""
    try:
        p = urlsplit(u)
    except ValueError:
        return "<unparseable>"
    host = (p.hostname or "").lower() or "<no-host>"
    segs = []
    for seg in p.path.split("/"):
        if not seg:
            continue
        if seg.lower() in SAFE_PATH_SEGMENTS:
            segs.append(seg.lower())
        elif CHANNEL_ID.match(seg):
            segs.append("<channel-id>")
        elif seg.startswith("@"):
            segs.append("<@handle>")
        elif VIDEO_ID.match(seg):
            segs.append("<11-char-id>")
        else:
            segs.append("<segment>")
    out = f"{p.scheme or '<no-scheme>'}://{host}/" + "/".join(segs)
    try:
        params = parse_qsl(p.query, keep_blank_values=True)
    except ValueError:
        params = [("<unparseable-query>", "")]
    if params:
        parts = []
        for k, v in params:
            kind = "11-char-id" if VIDEO_ID.match(v) else ("empty" if v == "" else "value")
            parts.append(f"{k}=<{kind}>")
        out += "?" + "&".join(parts)
    return out


class FieldStats:
    def __init__(self):
        self.records_with = 0
        self.types = collections.Counter()
        self.str_len_min = None
        self.str_len_max = None
        self.list_len_max = 0

    def to_dict(self):
        d = {"records_with": self.records_with, "types": dict(self.types)}
        if self.str_len_min is not None:
            d["string_length_min"] = self.str_len_min
            d["string_length_max"] = self.str_len_max
        if self.list_len_max:
            d["list_length_max"] = self.list_len_max
        return d


def type_name(v):
    if v is None:
        return "null"
    if isinstance(v, bool):
        return "bool"
    if isinstance(v, (int, float)):
        return "number"
    return {str: "string", list: "array", dict: "object"}.get(type(v), type(v).__name__)


def walk(value, path, seen, stats, labels, urls):
    if path:
        st = stats.setdefault(path, FieldStats())
        if path not in seen:
            seen.add(path)
            st.records_with += 1
        st.types[type_name(value)] += 1
        if isinstance(value, str):
            n = len(value)
            st.str_len_min = n if st.str_len_min is None else min(st.str_len_min, n)
            st.str_len_max = n if st.str_len_max is None else max(st.str_len_max, n)
            if path in LABEL_PATHS:
                labels[path][value] += 1
            if path.endswith("url") or path.endswith("Url"):
                urls[path][url_pattern(value)] += 1
        elif isinstance(value, list):
            st.list_len_max = max(st.list_len_max, len(value))
    if isinstance(value, dict):
        for k, v in value.items():
            walk(v, f"{path}.{k}" if path else k, seen, stats, labels, urls)
    elif isinstance(value, list):
        for v in value:
            walk(v, f"{path}[]", seen, stats, labels, urls)


def thresholded(counter, total_label="other values (each below threshold)"):
    shown = {k: c for k, c in counter.most_common() if c >= MIN_LABEL_COUNT}
    hidden = sum(c for k, c in counter.items() if c < MIN_LABEL_COUNT)
    hidden_distinct = sum(1 for c in counter.values() if c < MIN_LABEL_COUNT)
    if hidden:
        shown[f"<{hidden_distinct} {total_label}>"] = hidden
    return shown


def analyse_records(data):
    report = {"top_level_type": type_name(data)}
    if not isinstance(data, list):
        return report
    report["record_count"] = len(data)
    stats, labels, urls = {}, collections.defaultdict(collections.Counter), collections.defaultdict(collections.Counter)
    non_object = 0
    time_shapes = collections.Counter()
    unparseable_times = 0
    first_tok, first_two = collections.Counter(), collections.Counter()
    titles_without_url = collections.Counter()
    keys_exact = collections.Counter()
    by_time = collections.Counter()
    url_times = []  # (titleUrl, datetime) for near-duplicate detection; kept in memory only
    times_in_order = []

    for rec in data:
        if not isinstance(rec, dict):
            non_object += 1
            continue
        walk(rec, "", set(), stats, labels, urls)
        t = rec.get("time")
        dt = None
        if isinstance(t, str):
            time_shapes[time_shape(t)] += 1
            dt = parse_time(t)
            if dt is None:
                unparseable_times += 1
        times_in_order.append(dt)
        title = rec.get("title")
        url = rec.get("titleUrl")
        if isinstance(title, str):
            toks = title.split()
            if toks:
                first_tok[toks[0]] += 1
            if len(toks) >= 2:
                first_two[" ".join(toks[:2])] += 1
            if not url:
                titles_without_url[title] += 1
        keys_exact[(t, url, title if not url else None)] += 1
        by_time[t] += 1
        if isinstance(url, str) and dt is not None:
            url_times.append((url, dt))

    n = len(data)
    valid_times = [d for d in times_in_order if d is not None]
    pairs = list(zip(valid_times, valid_times[1:]))
    desc = sum(1 for a, b in pairs if a >= b)
    tz_aware = sum(1 for d in valid_times if d.tzinfo is not None)
    with_ms = sum(1 for d in valid_times if d.microsecond)

    # near duplicates: same URL within 1 second (but not identical time)
    url_times.sort()
    near_dup = 0
    for (u1, t1), (u2, t2) in zip(url_times, url_times[1:]):
        if u1 == u2 and t1 != t2 and abs((t2 - t1).total_seconds()) <= 1:
            near_dup += 1

    report.update({
        "non_object_records": non_object,
        "fields": {p: s.to_dict() for p, s in sorted(stats.items())},
        "label_values": {p: thresholded(c) for p, c in sorted(labels.items())},
        "url_patterns": {p: thresholded(c, "other patterns (each below threshold)") for p, c in sorted(urls.items())},
        "time": {
            "shapes": thresholded(time_shapes, "other shapes (each below threshold)"),
            "unparseable": unparseable_times,
            "timezone_aware": tz_aware,
            "with_sub_second_precision": with_ms,
            "consecutive_pairs_descending_fraction": round(desc / len(pairs), 4) if pairs else None,
        },
        "title_prefix": {
            "first_token": {k: c for k, c in first_tok.most_common(5) if c >= max(MIN_LABEL_COUNT, 0.05 * n)},
            "first_two_tokens": {k: c for k, c in first_two.most_common(5) if c >= max(MIN_LABEL_COUNT, 0.20 * n)},
        },
        "titles_of_records_without_titleUrl": thresholded(titles_without_url),
        "duplicates": {
            "exact_duplicate_records_(same_time_url_title)": sum(c - 1 for c in keys_exact.values() if c > 1),
            "records_sharing_a_timestamp_with_another_record": sum(c for c in by_time.values() if c > 1),
            "same_url_within_1s_but_different_time": near_dup,
        },
    })
    return report


def looks_like_activity_json(head):
    s = head.lstrip(b"\xef\xbb\xbf").lstrip()
    return s.startswith(b"[") and b'"time"' in head


def load_json_bytes(raw):
    return json.loads(raw.decode("utf-8-sig"))


def analyse_zip(path):
    out = {"input_kind": "zip", "candidates": [], "other_files_by_extension": collections.Counter(), "html_history_files": 0}
    with zipfile.ZipFile(path) as zf:
        for info in zf.infolist():
            if info.is_dir():
                continue
            name = info.filename
            ext = name.rsplit(".", 1)[-1].lower() if "." in name.rsplit("/", 1)[-1] else "<none>"
            if ext == "html" and "/history/" in name.lower():
                out["html_history_files"] += 1
            if ext != "json" or info.file_size > MAX_ENTRY_BYTES:
                out["other_files_by_extension"][ext] += 1
                continue
            with zf.open(info) as fh:
                head = fh.read(SNIFF_BYTES)
            if not looks_like_activity_json(head):
                out["other_files_by_extension"][ext] += 1
                continue
            with zf.open(info) as fh:
                raw = fh.read(MAX_ENTRY_BYTES + 1)
            if len(raw) > MAX_ENTRY_BYTES:
                out["candidates"].append({"path_in_zip": name, "error": "too large"})
                continue
            rep = {"path_in_zip": name, "uncompressed_bytes": info.file_size}
            try:
                rep.update(analyse_records(load_json_bytes(raw)))
            except (UnicodeDecodeError, json.JSONDecodeError) as e:
                rep["error"] = f"{type(e).__name__} at position {getattr(e, 'pos', '?')}"
            out["candidates"].append(rep)
    out["other_files_by_extension"] = dict(out["other_files_by_extension"])
    return out


def analyse_file(path):
    with open(path, "rb") as fh:
        raw = fh.read(MAX_ENTRY_BYTES + 1)
    if len(raw) > MAX_ENTRY_BYTES:
        return {"input_kind": "file", "error": "too large"}
    rep = {"input_kind": "file", "bytes": len(raw)}
    head = raw[:SNIFF_BYTES]
    if b"<html" in head.lower():
        rep["detected"] = "html (not JSON)"
        return rep
    try:
        rep.update(analyse_records(load_json_bytes(raw)))
    except (UnicodeDecodeError, json.JSONDecodeError) as e:
        rep["error"] = f"{type(e).__name__} at position {getattr(e, 'pos', '?')}"
    return rep


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("input", help="watch-history.json or a Takeout .zip")
    ap.add_argument("--out", help="write the report to this file instead of stdout")
    args = ap.parse_args()

    if zipfile.is_zipfile(args.input):
        report = analyse_zip(args.input)
    else:
        report = analyse_file(args.input)
    report = {
        "tool": f"takeout_structure v{TOOL_VERSION}",
        "privacy": f"No titles, channels, IDs, full URLs or individual timestamps. Label values shown only if seen >= {MIN_LABEL_COUNT} times.",
        **report,
    }
    text = json.dumps(report, indent=2, ensure_ascii=False, default=str)
    if args.out:
        with open(args.out, "w", encoding="utf-8") as fh:
            fh.write(text + "\n")
        print(f"Report written to {args.out}", file=sys.stderr)
    else:
        print(text)


if __name__ == "__main__":
    main()
