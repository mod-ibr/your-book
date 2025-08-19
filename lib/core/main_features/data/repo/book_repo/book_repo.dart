import 'package:dartz/dartz.dart';
import 'package:yourbook/core/main_features/data/models/create_new_book_request.dart';
import 'package:yourbook/core/main_features/data/models/create_new_book_response/create_new_book_response.dart';
import 'package:yourbook/core/main_features/data/models/create_user_category_request.dart';
import 'package:yourbook/core/main_features/data/models/get_user_categories_response/get_user_categories_response.dart';
import 'package:yourbook/core/main_features/data/models/list_books_request.dart';
import 'package:yourbook/core/main_features/data/models/list_books_response/list_books_response.dart';
import 'package:yourbook/core/main_features/data/models/list_media_request.dart';
import 'package:yourbook/core/main_features/data/models/list_media_response/list_media_response.dart';
import 'package:yourbook/core/main_features/data/models/upload_media_request.dart';
import 'package:yourbook/core/main_features/data/models/upload_media_response/upload_media_response.dart';
import 'package:yourbook/core/services/failures/failure.dart';
import 'package:yourbook/features/profile/data/models/update_user_interests_request.dart';

import '../../models/show_book_request/show_book_response.dart';

abstract class BookRepo {
  Future<Either<Failure, Unit>> updateUserInterests({
    required String accessToken,
    required UpdateUserInterestsRequest updateUserInterestsRequest,
  });

  Future<Either<Failure, CreateNewBookResponse>> createNewBook({
    required CreateNewBookRequest createNewBookRequest,
    required String accessToken,
  });
  Future<Either<Failure, ListBooksResponse>> listBooks({
    ListBooksRequest? listBooksRequest,
    required String accessToken,
  });

  Future<Either<Failure, GetUserCategoriesResponse>> getUserCategories({
    required String accessToken,
  });

  Future<Either<Failure, Unit>> createUserCategories({
    required String accessToken,
    required CreateUserCategoryRequest createUserCategoryRequest,
  });

  Future<Either<Failure, UploadMediaResponse>> uploadMedia({
    required String accessToken,
    required UploadMediaRequest uploadMediaRequest,
  });
  Future<Either<Failure, ListMediaResponse>> listMedia({
    required String accessToken,
    ListMediaRequest? listMediaRequest,
  });
  Future<Either<Failure, ShowBookResponse>> getBookDataById({
    required String accessToken,
    required int bookId,
  });
}
