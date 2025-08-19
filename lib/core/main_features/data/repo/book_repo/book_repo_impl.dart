import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:yourbook/core/main_features/data/models/create_new_book_request.dart';
import 'package:yourbook/core/main_features/data/models/create_new_book_response/create_new_book_response.dart';
import 'package:yourbook/core/main_features/data/models/create_user_category_request.dart';
import 'package:yourbook/core/main_features/data/models/get_user_categories_response/get_user_categories_response.dart';
import 'package:yourbook/core/main_features/data/models/list_books_request.dart';
import 'package:yourbook/core/main_features/data/models/list_books_response/list_books_response.dart';
import 'package:yourbook/core/main_features/data/models/list_media_request.dart';
import 'package:yourbook/core/main_features/data/models/list_media_response/list_media_response.dart';
import 'package:yourbook/core/main_features/data/models/show_book_request/show_book_response.dart';
import 'package:yourbook/core/main_features/data/models/upload_media_request.dart';
import 'package:yourbook/core/main_features/data/models/upload_media_response/upload_media_response.dart';
import 'package:yourbook/core/main_features/data/repo/book_repo/book_repo.dart';
import 'package:yourbook/core/services/api_services_dio.dart';
import 'package:yourbook/core/services/failures/failure.dart';
import 'package:yourbook/core/services/failures/server_failure_dio.dart';
import 'package:yourbook/features/profile/data/models/update_user_interests_request.dart';

class BookRepoImpl implements BookRepo {
  final DioApiServices dioApiServices;
  BookRepoImpl({required this.dioApiServices});

  @override
  Future<Either<Failure, Unit>> updateUserInterests(
      {required String accessToken,
      required UpdateUserInterestsRequest updateUserInterestsRequest}) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      await dioApiServices.post(
        endPoint: "/api/v1/user/update-interests",
        data: updateUserInterestsRequest.toJson(),
        options: options,
      );
      return const Right(unit);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, CreateNewBookResponse>> createNewBook({
    required CreateNewBookRequest createNewBookRequest,
    required String accessToken,
  }) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      final response = await dioApiServices.post(
        endPoint: "/api/v1/book/store",
        data: createNewBookRequest.toJson(),
        options: options,
      );

      return Right(CreateNewBookResponse.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> createUserCategories(
      {required String accessToken,
      required CreateUserCategoryRequest createUserCategoryRequest}) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      await dioApiServices.post(
        endPoint: "/api/v1/user/categories",
        data: createUserCategoryRequest.toJson(),
        options: options,
      );

      return const Right(unit);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, GetUserCategoriesResponse>> getUserCategories(
      {required String accessToken}) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      final response = await dioApiServices.get(
        endPoint: "/api/v1/user/categories",
        options: options,
      );

      return Right(GetUserCategoriesResponse.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, ListBooksResponse>> listBooks({
    ListBooksRequest? listBooksRequest,
    required String accessToken,
  }) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      final response = await dioApiServices.get(
        endPoint: "/api/v1/books",
        query: (listBooksRequest != null) ? listBooksRequest.toJson() : null,
        options: options,
      );

      return Right(ListBooksResponse.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, ListMediaResponse>> listMedia({
    required String accessToken,
    ListMediaRequest? listMediaRequest,
  }) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      final response = await dioApiServices.get(
        endPoint: "/api/v1/media",
        query: (listMediaRequest != null) ? listMediaRequest.toJson() : null,
        options: options,
      );

      return Right(ListMediaResponse.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, UploadMediaResponse>> uploadMedia(
      {required String accessToken,
      required UploadMediaRequest uploadMediaRequest}) async {
    try {
      FormData? body;
      Map<String, dynamic> otherFields = uploadMediaRequest.toJson();
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });

      Map<String, dynamic> data;
      if (uploadMediaRequest.image != null) {
        File media = uploadMediaRequest.image!;
        String fileName = media.path.split('/').last;
        // Create a Map for other fields
        data = {
          'image': await MultipartFile.fromFile(
            media.path,
            filename: fileName,
          ),
          ...otherFields,
        };
        body = FormData.fromMap(data);
      } else if (uploadMediaRequest.video != null) {
        File media = uploadMediaRequest.video!;

        String fileName = media.path.split('/').last;
        // Create a Map for other fields
        data = {
          'video': await MultipartFile.fromFile(
            media.path,
            filename: fileName,
          ),
          ...otherFields,
        };
        body = FormData.fromMap(data);
      }

      var response = await dioApiServices.post(
        endPoint: "/api/v1/media/upload",
        data: body ?? otherFields,
        options: options,
      );
      return Right(
        UploadMediaResponse.fromJson(response),
      );
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, ShowBookResponse>> getBookDataById({
    required String accessToken,
    required int bookId,
  }) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      final response = await dioApiServices.get(
        endPoint: "/api/v1/book/$bookId",
        options: options,
      );

      return Right(ShowBookResponse.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  Failure _handleError(Object e) {
    if (e is DioException) {
      return ServerFailureDio.handleNetworkErrorType(e);
    }

    return ServerFailureDio(
      exceptionType: DioExceptionType.unknown,
      expMsgCode: NetworkExpMsgCodes.unKnowingExpCode,
      errorMessage: e.toString(),
    );
  }
}
