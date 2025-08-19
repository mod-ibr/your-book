import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
import 'package:yourbook/core/main_features/presentation/manager/preferences_cubit/preferences_cubit.dart';
import 'package:yourbook/core/network/network_connection_checker.dart';
import 'package:yourbook/core/services/failures/failure.dart';

part 'book_state.dart';

enum MediaCollection { images, videos, audios }

enum PrivacyGroupValue { public, private, friends } // TODO : Ask the Backend to make this values same  [friends] not []

class BookCubit extends Cubit<BookState> {
  final BookRepo bookRepo;
  final PreferencesCubit preferenceCubit;
  final NetworkConnectionChecker networkConnectionChecker;
  BookCubit({
    required this.bookRepo,
    required this.preferenceCubit,
    required this.networkConnectionChecker,
  }) : super(BookInitial());

//* For API calls
// Creating a New Book

  Future<void> createNewBook(
      {required CreateNewBookRequest createNewBookRequest}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(BookLoading());

      var result = await bookRepo.createNewBook(
        accessToken: preferenceCubit.userToken.toString(),
        createNewBookRequest: createNewBookRequest,
      );
      result.fold(
        (failure) => emit(BookFailure(failure: failure)),
        (response) {
          // we here check if we create a new book or new sub book to emit the right state
          if (createNewBookRequest.parentId != null) {
            log("Sub book Parent Id : ${createNewBookRequest.parentId}");
            emit(CreateNewSubBookSuccess(createNewBookResponse: response));
          } else {
            emit(CreateNewBookSuccess());
          }
        },
      );
    } else {
      return emit(
        BookFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

// List Books
  ListBooksResponse? listBooksResponse;
  Future<void> getBooks({ListBooksRequest? listBooksRequest}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(GetBooksLoading());

      var result = await bookRepo.listBooks(
        accessToken: preferenceCubit.userToken.toString(),
        listBooksRequest: listBooksRequest,
      );
      result.fold(
        (failure) => emit(BookFailure(failure: failure)),
        (response) {
          log("Book Listed Successfully");
          listBooksResponse = response;
          emit(GetBooksSuccess(listBooksResponse: response));
        },
      );
    } else {
      return emit(
        BookFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

// Get the user Categories
  GetUserCategoriesResponse? userCategories;
  Future<void> getUserCategories() async {
    if (await networkConnectionChecker.isConnected) {
      emit(BookLoading());

      var result = await bookRepo.getUserCategories(
        accessToken: preferenceCubit.userToken.toString(),
      );
      result.fold(
        (failure) => emit(BookFailure(failure: failure)),
        (response) {
          userCategories = response;
          emit(GetUserCategoriesSuccess(getUserCategoriesResponse: response));
        },
      );
    } else {
      return emit(
        BookFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

// Create the user Categories
  Future<void> createUserCategories(
      {required CreateUserCategoryRequest createUserCategoryRequest}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(BookLoading());

      var result = await bookRepo.createUserCategories(
        accessToken: preferenceCubit.userToken.toString(),
        createUserCategoryRequest: createUserCategoryRequest,
      );
      result.fold(
        (failure) => emit(BookFailure(failure: failure)),
        (response) => emit(CreateUserCategoriesSuccess()),
      );
    } else {
      return emit(
        BookFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

// Upload Media
  Future<void> uploadMedia(
      {required UploadMediaRequest uploadMediaRequest}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(BookLoading());
      var result = await bookRepo.uploadMedia(
        accessToken: preferenceCubit.userToken.toString(),
        uploadMediaRequest: uploadMediaRequest,
      );
      result.fold(
        (failure) => emit(BookFailure(failure: failure)),
        (response) => emit(UploadMediaSuccess(uploadMediaResponse: response)),
      );
    } else {
      return emit(
        BookFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

// get Media
  Future<void> getMedia({ListMediaRequest? listMediaRequest}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(BookLoading());

      var result = await bookRepo.listMedia(
        accessToken: preferenceCubit.userToken.toString(),
        listMediaRequest: listMediaRequest,
      );
      result.fold(
        (failure) => emit(BookFailure(failure: failure)),
        (response) => emit(ListMediaSuccess(listMediaResponse: response)),
      );
    } else {
      return emit(
        BookFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

// get Book data by book id
  Future<void> getBookDataById({required int bookId}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(BookLoading());

      var result = await bookRepo.getBookDataById(
          accessToken: preferenceCubit.userToken.toString(), bookId: bookId);
      result.fold(
        (failure) => emit(BookFailure(failure: failure)),
        (response) => emit(GetBookDataByIdSuccess(showBookResponse: response)),
      );
    } else {
      return emit(
        BookFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

//* Book Name handler
  String? _bookName;
  String? get getBookName => _bookName;
  set setBookName(String bookName) {
    _bookName = bookName;
    emit(BookInitial());
  }

//* Book Category handler
  String? _bookCategoryName;
  String? get getBookCategoryName => _bookCategoryName;
  set setBookCategoryName(String bookCategoryName) {
    _bookCategoryName = bookCategoryName;
    emit(BookInitial());
  }

  int? _bookCategoryIndex;
  int? get getBookCategoryIndex => _bookCategoryIndex;
  set setBookCategoryIndex(int bookCategoryIndex) {
    _bookCategoryIndex = bookCategoryIndex;
    emit(BookInitial());
  }

//* For book privacy Selection Handler
  PrivacyGroupValue? bookPrivacyGroupValue;
  String privacy = '';
  void changeBookPrivacy(
      {required PrivacyGroupValue selectedBookPrivacyGroupValue,
      required String privacyValue}) {
    bookPrivacyGroupValue = selectedBookPrivacyGroupValue;
    privacy = privacyValue;
    emit(BookInitial());
  }

//* Reset the Adding Book Values
  void resetAddingBookValues() {
    _bookName = null;
    _bookCategoryName = null;
    bookPrivacyGroupValue = null;
  }
}

BookCubit getBookCubit(BuildContext context, {bool listen = false}) =>
    BlocProvider.of<BookCubit>(context, listen: listen);
