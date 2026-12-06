import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:starterkit_app/common/localization/localization.dart';
import 'package:starterkit_app/core/domain/models/result.dart';
import 'package:starterkit_app/core/presentation/navigation/navigation_router.gr.dart';
import 'package:starterkit_app/core/presentation/navigation/navigation_service.dart';
import 'package:starterkit_app/core/presentation/view_models/initializable.dart';
import 'package:starterkit_app/features/post/domain/models/post_entity.dart';
import 'package:starterkit_app/features/post/domain/models/posts_list_state.dart';
import 'package:starterkit_app/features/post/domain/services/post_service.dart';

@injectable
class PostsViewModel implements Initializable {
  final NavigationService _navigationService;
  final PostService _postService;

  PostsViewModel(this._navigationService, this._postService);

  final ValueNotifier<PostsListState> _postsState = ValueNotifier<PostsListState>(const PostsListLoadingState());
  ValueListenable<PostsListState> get postsState => _postsState;

  bool _isRefreshingPosts = false;

  @override
  Future<void> onInitialize(Object? parameter) async {
    await onGetPosts();
  }

  Future<void> onGetPosts() async {
    if (_isRefreshingPosts) {
      return;
    }

    _isRefreshingPosts = true;

    try {
      final Result<Iterable<PostEntity>> getPostsResult = await _postService.getPosts();

      switch (getPostsResult) {
        case Success<Iterable<PostEntity>>(value: final Iterable<PostEntity> posts):
          _postsState.value = PostsListLoadedState(List<PostEntity>.unmodifiable(posts));

        case Failure<Iterable<PostEntity>>():
          _postsState.value = PostsListErrorState(Localization.current.failedToGetPosts);
      }
    } finally {
      _isRefreshingPosts = false;
    }
  }

  Future<void> onPostSelected(PostEntity post) async {
    await _navigationService.push(PostDetailsViewRoute(postId: post.id));
  }
}
