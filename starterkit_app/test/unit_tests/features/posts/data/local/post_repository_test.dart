import 'package:drift/drift.dart' hide isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:starterkit_app/core/data/database/app_database.dart';
import 'package:starterkit_app/features/post/data/local/post_repository.dart';

import '../../../../../database/in_memory_app_database.dart';

void main() {
  group(PostRepository, () {
    late AppDatabase database;

    setUp(() {
      driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
      database = InMemoryAppDatabase();
    });

    tearDown(() async {
      await database.close();
    });

    PostRepository createUnitToTest() {
      return PostRepository(database);
    }

    PostDataObject createPost({required String id, required int postId, String title = ''}) {
      return PostDataObject(id: id, postId: postId, userId: 1, title: title, body: '');
    }

    group('getAll', () {
      test('should return posts ordered by post ID when called', () async {
        final PostRepository unit = createUnitToTest();

        await unit.addOrUpdateAll(<PostDataObject>[
          createPost(id: 'c', postId: 3),
          createPost(id: 'a', postId: 1),
          createPost(id: 'b', postId: 2),
        ]);
        final Iterable<PostDataObject> actualPosts = await unit.getAll();

        expect(actualPosts.map((PostDataObject post) => post.postId), equals(<int>[1, 2, 3]));
      });
    });

    group('getPost', () {
      test('should return post with the given post ID when called', () async {
        final PostRepository unit = createUnitToTest();

        await unit.addOrUpdateAll(<PostDataObject>[createPost(id: 'a', postId: 1), createPost(id: 'b', postId: 2)]);
        final PostDataObject? actualPost = await unit.getPost(2);

        expect(actualPost?.id, equals('b'));
      });

      test('should return null when post is not cached', () async {
        final PostRepository unit = createUnitToTest();

        final PostDataObject? actualPost = await unit.getPost(1);

        expect(actualPost, isNull);
      });
    });

    group('addOrUpdatePost', () {
      test('should update cached post in place and keep its local ID when post is cached', () async {
        final PostRepository unit = createUnitToTest();

        await unit.addOrUpdateAll(<PostDataObject>[
          createPost(id: 'a', postId: 1, title: 'old'),
          createPost(id: 'b', postId: 2),
        ]);
        await unit.addOrUpdatePost(createPost(id: 'new', postId: 1, title: 'new'));
        final Iterable<PostDataObject> actualPosts = await unit.getAll();

        expect(actualPosts.map((PostDataObject post) => post.postId), equals(<int>[1, 2]));
        expect(actualPosts.first.id, equals('a'));
        expect(actualPosts.first.title, equals('new'));
      });

      test('should add post when post is not cached', () async {
        final PostRepository unit = createUnitToTest();

        await unit.addOrUpdatePost(createPost(id: 'a', postId: 1));
        final Iterable<PostDataObject> actualPosts = await unit.getAll();

        expect(actualPosts.map((PostDataObject post) => post.id), equals(<String>['a']));
      });
    });
  });
}
