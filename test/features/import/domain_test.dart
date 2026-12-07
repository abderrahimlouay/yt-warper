import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:yt_warper/features/import/domain/json_array_splitter.dart';
import 'package:yt_warper/features/import/domain/watch_record.dart';
import 'package:yt_warper/features/import/domain/youtube_urls.dart';

void main() {
  group('extractVideoId', () {
    const id = 'AbC_d-12345';
    test('accepts every documented URL variant', () {
      for (final url in [
        'https://www.youtube.com/watch?v=$id',
        'https://youtube.com/watch?v=$id&t=42s',
        'https://m.youtube.com/watch?v=$id',
        'https://music.youtube.com/watch?v=$id',
        'https://youtu.be/$id',
        'https://www.youtube.com/shorts/$id',
        'https://www.youtube.com/live/$id',
        'https://www.youtube.com/embed/$id',
        'HTTPS://WWW.YOUTUBE.COM/watch?v=$id',
      ]) {
        expect(extractVideoId(url), id, reason: url);
      }
    });

    test('rejects invalid IDs and other hosts', () {
      for (final url in [
        'https://www.youtube.com/watch?v=short',
        'https://www.youtube.com/watch?v=${id}x',
        'https://example.com/watch?v=$id',
        'https://www.youtube.com/results?search_query=x',
        'https://www.youtube.com/channel/UCxxxxxxxxxxxxxxxxxxxxxx',
        'not a url',
        '',
      ]) {
        expect(extractVideoId(url), isNull, reason: url);
      }
    });

    test('classifies search result links as non-video', () {
      expect(
        classifyUrl('https://www.youtube.com/results?search_query=x'),
        YoutubeUrlKind.other,
      );
      expect(classifyUrl('https://example.com/'), YoutubeUrlKind.notYoutube);
    });
  });

  group('channelKeyFromUrl', () {
    test('channel IDs and handles', () {
      final id = 'UC${'a' * 22}';
      expect(
        channelKeyFromUrl('https://www.youtube.com/channel/$id')?.key,
        'c:$id',
      );
      expect(
        channelKeyFromUrl('https://www.youtube.com/@SomeHandle')?.key,
        'h:somehandle',
      );
      expect(channelKeyFromUrl('https://www.youtube.com/user/legacy'), isNull);
    });
  });

  group('JsonArraySplitter', () {
    List<Object?> splitAll(String text, int chunkSize) {
      final s = JsonArraySplitter();
      final out = <Object?>[];
      for (var i = 0; i < text.length; i += chunkSize) {
        final end = i + chunkSize > text.length ? text.length : i + chunkSize;
        out.addAll(s.add(text.substring(i, end)).map(jsonDecode));
      }
      s.close();
      return out;
    }

    const tricky = [
      {
        'a': '[not] {a} "quoted" \\ backslash',
        'b': <Object?>[1, 2, <Object?>[]],
      },
      'scalar ] string, with comma',
      42,
      null,
      true,
      {
        'nested': {
          'deep': {'x': '}'},
        },
      },
      {'unicode': 'تاريخ 🍝 é'},
    ];

    test('splits correctly at every chunk boundary', () {
      final text = '﻿  ${jsonEncode(tricky)}\n';
      for (var size = 1; size <= 12; size++) {
        expect(splitAll(text, size), tricky, reason: 'chunk size $size');
      }
      expect(splitAll(text, text.length), tricky);
    });

    test('handles empty arrays and whitespace', () {
      expect(splitAll(' [ ] ', 1), isEmpty);
      expect(splitAll('[\n{"a":1} ,\n {"a":2}\n]', 3), [
        {'a': 1},
        {'a': 2},
      ]);
    });

    test('rejects non-arrays, truncation and trailing garbage', () {
      expect(() => splitAll('{"a":1}', 4), throwsFormatException);
      expect(() => splitAll('[{"a":1}', 4), throwsFormatException);
      expect(() => splitAll('[1] x', 4), throwsFormatException);
      expect(() => splitAll('', 4), throwsFormatException);
    });

    test('enforces the element size limit', () {
      final s = JsonArraySplitter(maxElementLength: 10);
      expect(() => s.add('[{"a":"${'x' * 20}"}]'), throwsFormatException);
    });
  });

  group('parseTakeoutTime', () {
    test('parses UTC with and without milliseconds', () {
      expect(
        parseTakeoutTime('2026-03-14T18:22:05.123Z'),
        DateTime.utc(2026, 3, 14, 18, 22, 5, 123).millisecondsSinceEpoch,
      );
      expect(
        parseTakeoutTime('2026-03-14T18:22:05Z'),
        DateTime.utc(2026, 3, 14, 18, 22, 5).millisecondsSinceEpoch,
      );
    });

    test('applies explicit offsets and treats missing offsets as UTC', () {
      expect(
        parseTakeoutTime('2026-03-14T20:22:05+02:00'),
        DateTime.utc(2026, 3, 14, 18, 22, 5).millisecondsSinceEpoch,
      );
      expect(
        parseTakeoutTime('2026-03-14T18:22:05'),
        DateTime.utc(2026, 3, 14, 18, 22, 5).millisecondsSinceEpoch,
      );
    });

    test('rejects garbage', () {
      expect(parseTakeoutTime(''), isNull);
      expect(parseTakeoutTime('yesterday'), isNull);
    });
  });

  group('normalizeRecord', () {
    const id = 'AbC_d-12345';
    Map<String, Object?> base() => {
      'header': 'YouTube',
      'title': 'Watched Some Video',
      'titleUrl': 'https://www.youtube.com/watch?v=$id',
      'subtitles': [
        {'name': 'Chan', 'url': 'https://www.youtube.com/@chan'},
      ],
      'time': '2026-03-14T18:22:05.123Z',
      'products': ['YouTube'],
    };

    test('normal record', () {
      final r = normalizeRecord(base(), titlePrefix: 'Watched').record!;
      expect(r.videoId, id);
      expect(r.title, 'Some Video');
      expect(r.channelKey, 'h:chan');
      expect(r.channelName, 'Chan');
      expect(r.product, Product.youtube);
      expect(r.isAd, isFalse);
    });

    test('removed video keeps the event without a video', () {
      final raw = base()
        ..remove('titleUrl')
        ..remove('subtitles')
        ..['title'] = 'Watched a video that has been removed';
      final r = normalizeRecord(raw).record!;
      expect(r.videoId, isNull);
      expect(r.title, isNull);
      expect(r.channelKey, isNull);
    });

    test('ads and Music', () {
      final ad = base()
        ..['details'] = [
          {'name': 'From Google Ads'},
        ];
      expect(normalizeRecord(ad).record!.isAd, isTrue);
      final music = base()
        ..['header'] = 'YouTube Music'
        ..['titleUrl'] = 'https://music.youtube.com/watch?v=$id';
      expect(normalizeRecord(music).record!.product, Product.youtubeMusic);
    });

    test('skip reasons', () {
      expect(normalizeRecord('x').skip, SkipReason.notAnObject);
      expect(
        normalizeRecord(base()..['time'] = 'nope').skip,
        SkipReason.invalidTime,
      );
      expect(
        normalizeRecord(base()..remove('time')).skip,
        SkipReason.invalidTime,
      );
      expect(
        normalizeRecord(
          base()
            ..['header'] = 'Search'
            ..['products'] = ['Search'],
        ).skip,
        SkipReason.notYoutube,
      );
      expect(
        normalizeRecord(
          base()
            ..['titleUrl'] = 'https://www.youtube.com/results?search_query=a',
        ).skip,
        SkipReason.notAVideoLink,
      );
    });

    test('caps over-long text', () {
      final r = normalizeRecord(
        base()..['title'] = 'Watched ${'x' * 5000}',
        titlePrefix: 'Watched',
      ).record!;
      expect(r.title!.length, maxTextLength);
    });

    test('event key is stable across title changes and prefix settings', () {
      final a = normalizeRecord(base(), titlePrefix: 'Watched').record!;
      final b = normalizeRecord(base()..['title'] = 'Watched Renamed Video')
          .record!;
      expect(a.eventKey, b.eventKey);
      final later = normalizeRecord(
        base()..['time'] = '2026-03-14T18:22:05.124Z',
      ).record!;
      expect(later.eventKey, isNot(a.eventKey));
    });

    test('event key differs by product and for removed videos by title', () {
      final yt = normalizeRecord(base()).record!;
      final music = normalizeRecord(base()..['header'] = 'YouTube Music')
          .record!;
      expect(yt.eventKey, isNot(music.eventKey));
      final r1 = normalizeRecord(base()..remove('titleUrl')).record!;
      final r2 = normalizeRecord(
        base()
          ..remove('titleUrl')
          ..['title'] = 'Watched  some   VIDEO ',
      ).record!;
      expect(r1.eventKey, r2.eventKey);
    });
  });

  group('TitlePrefixDetector', () {
    test('detects one- and two-word prefixes', () {
      final en = TitlePrefixDetector();
      for (var i = 0; i < 20; i++) {
        en.add('Watched Video number $i');
      }
      expect(en.prefix, 'Watched');

      final fr = TitlePrefixDetector();
      for (var i = 0; i < 20; i++) {
        fr.add('A regardé Vidéo $i');
      }
      expect(fr.prefix, 'A regardé');
    });

    test('known prefix wins over a common second word', () {
      final d = TitlePrefixDetector();
      for (var i = 0; i < 20; i++) {
        d.add('Watched Minecraft episode $i');
      }
      expect(d.prefix, 'Watched');
    });

    test('small samples use only a known prefix shared by all', () {
      final d = TitlePrefixDetector()
        ..add('Watched New Title')
        ..add('Watched Old Title');
      expect(d.prefix, 'Watched');
      final unknown = TitlePrefixDetector()
        ..add('Regardé A B')
        ..add('Regardé C D');
      expect(unknown.prefix, isNull);
    });

    test('no prefix when titles disagree', () {
      final mixed = TitlePrefixDetector();
      for (var i = 0; i < 20; i++) {
        mixed.add('${i.isEven ? 'Watched' : 'Saw'} Video $i');
      }
      expect(mixed.prefix, isNull);
    });

    test('stripTitlePrefix only strips a leading prefix', () {
      expect(stripTitlePrefix('Watched Foo', 'Watched'), 'Foo');
      expect(stripTitlePrefix('Foo Watched', 'Watched'), 'Foo Watched');
      expect(stripTitlePrefix('Watched', 'Watched'), 'Watched');
      expect(stripTitlePrefix('Watched Foo', null), 'Watched Foo');
    });
  });
}
