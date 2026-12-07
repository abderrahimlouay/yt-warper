# UI/UX Specification

Design source of truth: Material Design 3 (https://m3.material.io/). Flutter uses Material 3 by default. Specific component availability is checked against the Flutter version at implementation.

## 1. Principles

1. **Honest first.** Every number has a definition one tap away, and the screen shows no time-watched figure.
2. **Calm, dark-first, expressive where it counts.** The dashboard is calm and legible. Wrapped is bold and full-bleed.
3. **Not an admin panel.** Use cards with narrative headers ("You came back to History in March") instead of bare tables. Tables appear only in History.
4. **Private by design is visible.** A small "On-device" indicator links to the privacy screen.

## 2. Theme and color

- `ThemeMode.system` by default, with a user override. The default brand dark scheme is used on first run when dynamic color is unavailable.
- Dynamic color (Android 12+) is optional and **off by default for Wrapped**, which uses its own curated palettes so recaps look intentional. It is on by default for the dashboard if supported.
- Seed color: deep red-coral (a nod to video, but not YouTube's brand red; the app must not imitate YouTube branding or logo). `ColorScheme.fromSeed` is used for both light and dark.
- Charts use a categorical palette of 8 tokens derived from the scheme, validated for contrast in both themes. "Other" and "Unclassified" always use neutral tones.

## 3. Typography, spacing, shape, motion

- Type: the M3 type scale with a bundled font family (candidate: a variable sans with Arabic coverage, such as Noto Sans + Noto Sans Arabic, OFL). No runtime font fetching.
- Spacing on a 4 dp grid; 16 dp page gutters; 24 dp between cards.
- Shapes: M3 medium (12 dp) for cards, extra-large for Wrapped cards and sheets.
- Motion: M3 standard easing for navigation. Wrapped uses emphasized easing and count-up numbers. All motion is disabled or reduced when the system "Remove animations" setting is on (`MediaQuery.disableAnimations`).

## 4. Navigation (ADR-013)

The M3 navigation bar suits 3–5 destinations. Four are recommended, merging the proposed "Discover" and "Insights":

| Destination | Content |
|---|---|
| **Overview** | Period selector, key numbers, activity chart, top channels, top topics (with coverage badge), comparison, recent imports |
| **History** | Searchable, filterable event list grouped by day; video detail |
| **Interests** | Topics tree, tags, channels; trends (new/emerging/declining/returning); topic detail with timeline |
| **Wrapped** | Range picker, generated recaps, story viewer |

Settings sits in the top app bar overflow (theme, timezone, filters defaults, on-device AI, privacy, data, about/licenses). Import is reached from the Overview FAB / empty-state CTA and from Settings → Data.

On large screens (foldables or tablets), the layout switches to a navigation rail using M3 window size classes. This is best-effort, since the app targets phones.

## 5. Screens

**Overview.** The top app bar has the period chip. Below it come:
- A key-number row: watch events, videos, channels, active days. Each is a tappable card leading to "About".
- An activity chart: bars by day, week, or month depending on the range, with a toggle for hour-of-day and weekday heatmaps.
- Top channels (5) and top topics (5) with a coverage badge ("62% classified").
- A "Changes vs previous period" card.

**History.** A search field, a filter-chips row (period, product, topic, channel), and a list item showing title, channel, local time, and topic chip. Removed videos appear as "Unavailable video" in muted style. The video detail sheet shows all events, title history, the classification with source chips, and actions (Edit, Open in YouTube).

**Interests.** Segmented button: Topics / Tags / Channels. Topic detail shows a monthly event line, top channels within the topic, related topics, and dynamics badges (New, Emerging, Declining, Returning) with definitions.

**Wrapped.** A list of generated recaps, plus a "Create" action that takes a range. The story viewer:
- Is full-screen and edge-to-edge, with a progress segments bar at the top.
- Advances with a tap on the right, goes back with a tap on the left, and pauses on long-press. Swiping down closes it.
- Has an "About this number" (i) button and a Share button on each card.
- Shows these cards in order, and only when their data exists: Year in numbers → Top channels → Top interests → Most distinctive topic → New discoveries → How interests changed (stacked share chart, Jan→Dec) → Your rhythm (busiest month, weekday, hour) → Closing summary.
- Paces auto-advance at 6 s per card, with auto-advance off when a screen reader is active.

**Settings → On-device AI.** Shows the state (none / installed / enabled), model card (name, size, SHA-256, license), compatibility result, job progress, and reprocess options.

**Settings → Privacy.** States "This app has no internet permission" and lists what is stored, backup status, export, and reset.

## 6. Empty, loading and error states

| State | Treatment |
|---|---|
| No data | Illustration, a 3-step Takeout guide, and an Import button |
| Importing | Linear progress with bytes and records, plus Cancel. Other tabs show a "Import in progress" banner |
| No classification | Topic sections show "Topics unavailable — classify videos" with a CTA, instead of empty charts |
| Low coverage (< 30%) | Topic cards show a warning chip and an explanation |
| Insufficient data for Wrapped | Explains the minimum (20 events) and suggests a wider range |
| Errors | Inline banner with the category message and action (retry / choose another file) |
| Loading | Skeletons for at most 300 ms before content; no spinners on the dashboard for cached data |

## 7. Avoiding misleading visualizations

- Bar and line axes start at zero for counts. No 3-D charts and no dual axes.
- Percentages always state their denominator ("of classified events").
- Small samples (n < 5) are not ranked or highlighted.
- Partial periods (the current month) are marked "so far". Comparisons with a partial period are labelled or use the same elapsed days.
- Wrapped never extrapolates ("on track for…") and never ranks the user against others; there is no population data.

## 8. Accessibility

- Every chart has a text alternative (summary sentence plus a data table view).
- Minimum 48×48 dp targets; WCAG AA contrast is checked for both themes and all Wrapped palettes.
- Supports 200% font scale without truncation of key numbers (layouts wrap). RTL layout is supported (Arabic titles, and the UI if localized).
- Semantics labels on story controls. Screen-reader users get a list view of Wrapped cards as an alternative to the story mode.

## 9. Localization

The MVP UI is in English, with all strings externalized (ARB). Titles are displayed in their original language with correct bidi handling. Additional UI languages are an open question (Q5).

## 10. Implementation notes (Phase 2, 2026-12-07)

- **Charts** are drawn with a small `CustomPaint` bar chart and ranked progress bars (`lib/core/widgets/charts.dart`); no charting dependency (ADR-016). Each chart has a screen-reader summary. Progress bars are excluded from semantics.
- **Interests** uses segments: Topics (dynamics chips and expandable categories), Channels, Tags (with "Manage"). Topic detail shows an all-time monthly chart and top channels.
- **Wrapped:**
  - story mode is chosen unless a **screen reader** (Android touch exploration) is on, in which case the cards appear as a list;
  - users can switch in either direction (ADR-017);
  - cards fill the screen on curated gradients;
  - the share preview shows the exact PNG before the Android share sheet opens.
- **Dynamic color** is deferred; the brand seed scheme is used in both themes. Theme mode (system, dark or light) is in Settings → Appearance.
- **Plurals:** counts use `countNoun` ("1 different video", "2 different videos").
