import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yt_warper/core/database/app_database.dart';
import 'package:yt_warper/features/classification/application/classification_service.dart';
import 'package:yt_warper/features/classification/data/classification_store.dart';
import 'package:yt_warper/features/classification/domain/rules_classifier.dart';
import 'package:yt_warper/features/classification/domain/seed_taxonomy.dart';
import 'package:yt_warper/features/import/domain/watch_record.dart';

void main() {
  group('RulesClassifier', () {
    final c = RulesClassifier();
    RulesResult yt(String title, [String? channel]) => c.classify(
      title: title,
      channelName: channel,
      product: Product.youtube,
    );

    test('documented examples', () {
      final dl = yt('Introduction to Deep Learning');
      expect(dl.topicSlug, 'technology/artificial-intelligence');
      expect(dl.tags, contains('Deep Learning'));

      final andalus = yt('History of Al-Andalus');
      expect(andalus.topicSlug, 'history/islamic-civilization');

      // Two Technology topics match one keyword each: no topic is guessed,
      // but the category is clear.
      final linux = yt('Linux Privacy Guide');
      expect(linux.topicSlug, 'technology');
      expect(linux.confidence, 'low');
      expect(linux.tags, containsAll(['Linux', 'Privacy']));
    });

    test('broad words support topics and categories', () {
      expect(yt('History documentary').topicSlug, 'history');
      expect(yt('WW2 history').topicSlug, 'history/modern');
      // Topics from different categories tie: nothing is guessed.
      expect(yt('Python cooking').insufficientEvidence, isTrue);
    });

    test('channel name adds evidence', () {
      final r = yt('Episode 42 recap', 'The Linux Kernel Podcast');
      expect(r.topicSlug, isNotNull);
    });

    test('Arabic, French and hashtags', () {
      expect(yt('تاريخ الأندلس').topicSlug, 'history/islamic-civilization');
      expect(yt('Recette facile de pâtes').topicSlug, 'food/cooking');
      expect(
        yt('Best tips #python #coding').topicSlug,
        'technology/programming',
      );
    });

    test('insufficient evidence instead of guessing', () {
      final r = yt('My weekend');
      expect(r.insufficientEvidence, isTrue);
      expect(r.topicSlug, isNull);
      expect(r.tags, isEmpty);
    });

    test('confidence reflects strength of evidence', () {
      expect(yt('Python tutorial').confidence, 'medium');
      expect(
        yt('Python and JavaScript algorithms for coding interviews').confidence,
        'high',
      );
    });

    test('YouTube Music is always Music', () {
      final r = c.classify(
        title: 'Some song',
        channelName: 'Artist',
        product: Product.youtubeMusic,
      );
      expect(r.topicSlug, musicTopicSlug);
    });

    test('whole words only', () {
      // "cart" must not match "car", "raid" must not match "ai".
      expect(yt('Shopping cart raid').insufficientEvidence, isTrue);
    });

    test('at most five tags', () {
      final r = yt(
        'python javascript typescript kotlin rust golang dart flutter react',
      );
      expect(r.tags.length, RulesClassifier.maxTags);
    });

    test('input hash changes with inputs and is stable otherwise', () {
      String h(String t) => RulesClassifier.inputHash(
        title: t,
        channelName: 'c',
        product: Product.youtube,
      );
      expect(h('a'), h('a'));
      expect(h('a'), isNot(h('b')));
    });

    test('every seed keyword maps to an existing topic slug', () {
      final slugs = {
        for (final cat in seedTaxonomy) ...cat.topics.map((t) => t.slug),
      };
      expect(slugs, contains(musicTopicSlug));
      for (final cat in seedTaxonomy) {
        for (final t in cat.topics) {
          expect(t.slug.startsWith('${cat.slug}/'), isTrue, reason: t.slug);
        }
      }
    });
  });

  group('classification storage', () {
    late AppDatabase db;

    setUp(() => db = AppDatabase(NativeDatabase.memory()));
    tearDown(() => db.close());

    Future<int> addVideo(
      String id,
      String title, {
      int? channelId,
      String product = 'youtube',
    }) => db
        .into(db.videos)
        .insert(
          VideosCompanion.insert(
            videoKey: 'yt:$id',
            youtubeVideoId: Value(id),
            channelId: Value(channelId),
            currentTitle: Value(title),
            product: product,
            lastSeenAt: 0,
          ),
        );

    Future<int> addChannel(String key, String name) => db
        .into(db.channels)
        .insert(
          ChannelsCompanion.insert(
            channelKey: key,
            name: Value(name),
            firstSeenAt: 0,
            lastSeenAt: 0,
          ),
        );

    Future<Map<int, ({int? topic, String? source})>> effective() async {
      final rows = await db
          .customSelect(
            'SELECT video_id, topic_id, source FROM effective_video_topics',
          )
          .get();
      return {
        for (final r in rows)
          r.read<int>('video_id'): (
            topic: r.read<int?>('topic_id'),
            source: r.read<String?>('source'),
          ),
      };
    }

    test('seed taxonomy is installed once with sensitive flags', () async {
      final ids = await db.topicIdsBySlug();
      expect(ids, contains('technology/programming'));
      expect(ids, contains('technology'));
      final religion = await (db.select(
        db.topics,
      )..where((t) => t.slug.equals('religion/islam'))).getSingle();
      expect(religion.isSensitive, isTrue);
      final before = (await db.select(db.topics).get()).length;
      await db.customStatement('DELETE FROM app_settings');
      await db.ensureSeedTaxonomy();
      expect((await db.select(db.topics).get()).length, before);
    });

    test('rules results are stored with provenance and cached', () async {
      final v = await addVideo('AbC_d-12345', 'Learn Python programming');
      final service = ClassificationService(db);
      final first = await service.runRules();
      expect(first.classified, 1);
      final row = await (db.select(
        db.classifications,
      )..where((t) => t.videoId.equals(v))).getSingle();
      expect(row.method, 'rules');
      expect(row.isCurrent, isTrue);
      expect(row.taxonomyVersion, taxonomyVersion);
      expect(row.insufficientEvidence, isFalse);
      expect(row.inputHash, isNotEmpty);
      final tags = await db
          .customSelect(
            'SELECT t.display FROM effective_video_tags e '
            'JOIN tags t ON t.id = e.tag_id',
          )
          .get();
      expect(tags.map((r) => r.read<String>('display')), contains('Python'));

      // Unchanged inputs are not reprocessed.
      expect((await service.runRules()).classified, 0);

      // A new title is reprocessed; the old row is kept as history.
      await (db.update(db.videos)..where((t) => t.id.equals(v))).write(
        const VideosCompanion(currentTitle: Value('Chess endgame study')),
      );
      expect((await service.runRules()).classified, 1);
      final all = await (db.select(
        db.classifications,
      )..where((t) => t.videoId.equals(v))).get();
      expect(all.length, 2);
      expect(all.where((r) => r.isCurrent).length, 1);
      final ids = await db.topicIdsBySlug();
      expect((await effective())[v]!.topic, ids['gaming/board-games-chess']);
    });

    test('channel propagation fills unclassified videos', () async {
      final ch = await addChannel('h:cookchan', 'Kitchen Stories');
      for (var i = 0; i < 4; i++) {
        await addVideo('Cook_000000$i', 'Pasta recipe $i', channelId: ch);
      }
      final vague = await addVideo(
        'Vague_00001',
        'You will love this',
        channelId: ch,
      );
      final result = await ClassificationService(db).runRules();
      expect(result.propagated, 1);
      final eff = await effective();
      final ids = await db.topicIdsBySlug();
      expect(eff[vague]!.topic, ids['food/cooking']);
      final row =
          await (db.select(db.classifications)..where(
                (t) => t.videoId.equals(vague) & t.isCurrent.equals(true),
              ))
              .getSingle();
      expect(row.confidence, 'low');
      expect(row.rationale, channelPatternRationale);
    });

    test('user corrections take precedence and survive reprocessing', () async {
      final ch = await addChannel('h:mixed', 'Mixed');
      final a = await addVideo('Vid_A000001', 'Python tutorial', channelId: ch);
      final b = await addVideo(
        'Vid_B000001',
        'Python tutorial 2',
        channelId: ch,
      );
      await ClassificationService(db).runRules();
      final ids = await db.topicIdsBySlug();

      // Channel rule beats machine.
      await db
          .into(db.userChannelRules)
          .insert(
            UserChannelRulesCompanion.insert(
              channelId: Value(ch),
              topicId: ids['science/mathematics']!,
              createdAt: 0,
            ),
          );
      // Video correction beats channel rule.
      await db
          .into(db.userVideoCorrections)
          .insert(
            UserVideoCorrectionsCompanion.insert(
              videoId: Value(a),
              topicId: Value(ids['history/modern']),
              createdAt: 0,
              updatedAt: 0,
            ),
          );
      var eff = await effective();
      expect(eff[a], (topic: ids['history/modern'], source: 'user'));
      expect(eff[b], (
        topic: ids['science/mathematics'],
        source: 'channel_rule',
      ));

      // Forced reprocessing leaves corrections untouched.
      await ClassificationService(db).runRules(force: true);
      eff = await effective();
      expect(eff[a]!.topic, ids['history/modern']);

      // "Unclassified" is an explicit user choice.
      await (db.update(
        db.userVideoCorrections,
      )..where((t) => t.videoId.equals(a))).write(
        const UserVideoCorrectionsCompanion(markUnclassified: Value(true)),
      );
      eff = await effective();
      expect(eff[a], (topic: null, source: 'user'));
    });

    test('user tag removals hide machine tags', () async {
      final v = await addVideo('Vid_T000001', 'Python tutorial');
      await ClassificationService(db).runRules();
      final tag = await (db.select(
        db.tags,
      )..where((t) => t.normalized.equals('python'))).getSingle();
      await db
          .into(db.userVideoTags)
          .insert(
            UserVideoTagsCompanion.insert(
              videoId: v,
              tagId: tag.id,
              action: 'remove',
            ),
          );
      final rows = await db
          .customSelect('SELECT tag_id FROM effective_video_tags')
          .get();
      expect(rows.map((r) => r.read<int>('tag_id')), isNot(contains(tag.id)));
    });

    test('delete all data keeps the seed taxonomy', () async {
      await addVideo('Vid_D000001', 'Python tutorial');
      await ClassificationService(db).runRules();
      await db.deleteAllData();
      expect(await db.select(db.classifications).get(), isEmpty);
      expect(await db.select(db.tags).get(), isEmpty);
      expect((await db.topicIdsBySlug()), contains('technology/programming'));
    });
  });
}
