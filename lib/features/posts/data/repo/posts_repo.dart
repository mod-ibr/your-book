import 'package:dartz/dartz.dart';
import 'package:yourbook/features/posts/data/model/get_my_posts_response/GetMyPostsResponseModel.dart';
import 'package:yourbook/features/posts/data/model/get_post_reaction/GetPostReactionModel.dart';
import 'package:yourbook/features/posts/data/model/get_post_response/GetPostResponseModel.dart';
import 'package:yourbook/features/posts/data/model/request_create_post/request_create_post.dart';
import 'package:yourbook/features/posts/data/model/response_activity_and_moods/response_activity_and_moods.dart';
import 'package:yourbook/features/posts/data/model/response_create_post/response_create_post.dart';
import '../../../../core/services/failures/failure.dart';

abstract class PostsRepo {

  Future<Either<Failure,GetPostResponseModel>> getPost({required String postId,required String token});
  Future<Either<Failure,GetMyPostsResponseModel>> getMyPosts({required String token,String ? url});
  Future<Either<Failure,void>> reactToPost({required String reaction,required String postId,required String token});
  Future<Either<Failure,GetPostReactionModel>> getPostReaction({required String postId,required String token});
  Future<Either<Failure, ResponseActivityAndMoods>> getActivityAndMoods({
    required String accessToken,
  });
  Future<Either<Failure, ResponseCreatePost>> createPost({
    required String accessToken,
    required RequestCreatePost requestCreatePost,
  });
}
