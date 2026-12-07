import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yt_warper/core/database/app_database.dart';
import 'package:yt_warper/features/classification/application/classification_service.dart';
import 'package:yt_warper/features/classification/data/classification_store.dart';
import 'package:yt_warper/features/classification/data/corrections_store.dart';

void main() {
  late AppDatabase db;
  late int v1;
  late int v2;
  late int channel;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    channel = await db
        .into(db.channels)
        .insert(
          ChannelsCompanion.insert(
            channelKey: 'h:c',
            name: const Value('Chan'),
            firstSeenAt: 0,
            lastSeenAt: 0,
          ),
        );
    Future<int> video(String id, String title) => db
        .into(db.videos)
        .insert(
          VideosCompanion.insert(
            videoKey: 'yt:$id',
            youtubeVideoId: Value(id),
            channelId: Value(channel),
            currentTitle: Value(title),
            product: 'youtube',
            lastSeenAt: 0,
          ),
        );
    v1 = await video('Vid_1000001', 'Python tutorial');
    v2 = await video('Vid_2000002', 'Coding with Python');
    await ClassificationService(db).runRules();
  });

  tearDown(() => db.close());

  Future<List<String>> tagsOf(int v) async =>
      (await db.videoClassification(v)).tags.map((t) => t.display).toList();

  test('video classification reports source and machine tags', () async {
    final c = await db.videoClassification(v1);
    expect(c.source, TopicSource.rules);
    expect(c.topicId, isNotNull);
    expect(c.channelName, 'Chan');
    expect(c.tags.map((t) => t.display), contains('Python'));
  });

  test('topic correction, reset, unclassified and channel rule', () async {
    final ids = await db.topicIdsBySlug();
    await db.setVideoTopic(v1, topicId: ids['history/modern']);
    var c = await db.videoClassification(v1);
    expect((c.topicId, c.source), (ids['history/modern'], TopicSource.user));

    await db.setVideoTopic(v1);
    c = await db.videoClassification(v1);
    expect(c.source, TopicSource.rules);

    await db.setVideoTopic(v1, unclassified: true);
    c = await db.videoClassification(v1);
    expect((c.topicId, c.source), (null, TopicSource.user));

    await db.setVideoTopic(v1);
    await db.setChannelRule(channel, ids['science/mathematics']);
    c = await db.videoClassification(v2);
    expect(c.source, TopicSource.channelRule);
    expect(c.channelRuleTopicId, ids['science/mathematics']);
    await db.setChannelRule(channel, null);
    expect((await db.videoClassification(v2)).source, TopicSource.rules);
  });

  test('add, remove and restore tags', () async {
    await db.addUserTag(v1, 'Beginner');
    expect(await tagsOf(v1), contains('Beginner'));
    final c = await db.videoClassification(v1);
    final python = c.tags.firstWhere((t) => t.display == 'Python');
    final beginner = c.tags.firstWhere((t) => t.display == 'Beginner');
    expect(beginner.userAdded, isTrue);

    await db.removeTagFromVideo(v1, python.tagId);
    await db.removeTagFromVideo(v1, beginner.tagId);
    expect(await tagsOf(v1), isNot(contains('Python')));
    expect(await tagsOf(v1), isNot(contains('Beginner')));
    expect(
      (await db.videoClassification(v1)).removedTags.map((t) => t.display),
      ['Python'],
    );
    // Other videos keep the machine tag.
    expect(await tagsOf(v2), contains('Python'));

    await db.restoreTag(v1, python.tagId);
    expect(await tagsOf(v1), contains('Python'));

    // Reprocessing keeps user tag corrections.
    await db.removeTagFromVideo(v1, python.tagId);
    await ClassificationService(db).runRules(force: true);
    expect(await tagsOf(v1), isNot(contains('Python')));
  });

  test('renaming into an existing tag merges and keeps an alias', () async {
    await db.addUserTag(v2, 'Py');
    final usage = await db.tagUsage();
    final py = usage.firstWhere((t) => t.display == 'Py');
    await db.renameTag(py.tagId, 'python');
    final after = await db.tagUsage();
    expect(after.where((t) => t.display == 'Py'), isEmpty);
    expect(await tagsOf(v2), contains('Python'));
    // The old name now resolves to the merged tag.
    await db.addUserTag(v1, 'py');
    final pythons = (await db.videoClassification(v1)).tags
        .where((t) => t.display == 'Python');
    expect(pythons.length, 1);
  });

  test('plain rename keeps the tag and adds an alias', () async {
    final python = (await db.tagUsage()).firstWhere(
      (t) => t.display == 'Python',
    );
    await db.renameTag(python.tagId, 'Python 3');
    expect(await tagsOf(v1), contains('Python 3'));
    await ClassificationService(db).runRules(force: true);
    // New machine output for "python" resolves through the alias.
    expect(await tagsOf(v1), contains('Python 3'));
    expect(await tagsOf(v1), isNot(contains('Python')));
  });

  test('user topics get a unique slug under their category', () async {
    final ids = await db.topicIdsBySlug();
    final a = await db.createUserTopic(ids['technology']!, 'Retro computing');
    final b = await db.createUserTopic(ids['technology']!, 'Retro computing');
    expect(a, isNot(b));
    await db.setVideoTopic(v1, topicId: a);
    expect((await db.videoClassification(v1)).topicId, a);
  });
}
