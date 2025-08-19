class ListBooksRequest {
  int? bookId;
  int? page;

  ListBooksRequest({
    this.bookId,
    this.page,
  });

  factory ListBooksRequest.fromJson(Map<String, dynamic> json) {
    return ListBooksRequest(
      bookId: json['book_id'],
      page: json['page'],
    );
  }

  Map<String, dynamic> toJson() => {
        'book_id': bookId,
        'page': page,
      };
}
