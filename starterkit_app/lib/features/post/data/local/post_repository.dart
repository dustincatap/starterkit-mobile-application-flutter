import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:starterkit_app/core/data/database/app_database.dart';
import 'package:starterkit_app/core/data/database/base_repository.dart';
import 'package:starterkit_app/core/data/database/repository.dart';
import 'package:starterkit_app/features/post/domain/models/post_data_table.dart';

@lazySingleton
class PostRepository extends BaseRepository<AppDatabase, PostDataTable, PostDataObject>
    implements Repository<PostDataTable, PostDataObject> {
  PostRepository(super.attachedDatabase);

  @override
  Future<Iterable<PostDataObject>> getAll() {
    final SimpleSelectStatement<PostDataTable, PostDataObject> query = select(table)
      ..orderBy(<OrderClauseGenerator<PostDataTable>>[(PostDataTable t) => OrderingTerm.asc(t.postId)]);

    return query.get();
  }

  Future<void> addOrUpdatePost(PostDataObject post) async {
    await transaction(() async {
      final int updatedRows = await (update(table)..where((PostDataTable t) => t.postId.equals(post.postId))).write(
        PostDataTableCompanion(
          postId: Value<int>(post.postId),
          userId: Value<int>(post.userId),
          title: Value<String>(post.title),
          body: Value<String>(post.body),
        ),
      );

      if (updatedRows == 0) {
        await into(table).insert(post);
      }
    });
  }

  Future<PostDataObject?> getPost(int postId) async {
    final SimpleSelectStatement<PostDataTable, PostDataObject> query = select(table)
      ..where((PostDataTable t) => t.postId.equals(postId));
    final PostDataObject? post = await query.getSingleOrNull();

    return post;
  }
}
