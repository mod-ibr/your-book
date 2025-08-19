part of 'book_cubit.dart';

@immutable
sealed class BookState {}

//* Common States
final class BookInitial extends BookState {}

final class BookLoading extends BookState {}

final class BookFailure extends BookState {
  final Failure? failure;

  BookFailure({
    this.failure,
  });
}

//* Create New Book State
// To create new book
final class CreateNewBookSuccess extends BookState {
  CreateNewBookSuccess();
}

// To create new sub book
final class CreateNewSubBookSuccess extends BookState {
  final CreateNewBookResponse createNewBookResponse;
  CreateNewSubBookSuccess({required this.createNewBookResponse});
}

//* List Books State
final class GetBooksSuccess extends BookState {
  final ListBooksResponse listBooksResponse;
  GetBooksSuccess({required this.listBooksResponse});
}

final class GetBooksLoading extends BookState {}

//* Get User Categories State
final class GetUserCategoriesSuccess extends BookState {
  GetUserCategoriesSuccess(
      {required GetUserCategoriesResponse getUserCategoriesResponse});
}

//* Create User Categories State
final class CreateUserCategoriesSuccess extends BookState {
  CreateUserCategoriesSuccess();
}

//* Upload Media State
final class UploadMediaSuccess extends BookState {
  final UploadMediaResponse uploadMediaResponse;

  UploadMediaSuccess({required this.uploadMediaResponse});
}

//* List Media State
final class ListMediaSuccess extends BookState {
  final ListMediaResponse listMediaResponse;
  ListMediaSuccess({
    required this.listMediaResponse,
  });
}

//* Show Book data State
final class GetBookDataByIdSuccess extends BookState {
  final ShowBookResponse showBookResponse;
  GetBookDataByIdSuccess({
    required this.showBookResponse,
  });
}
