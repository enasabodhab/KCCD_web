class GetBorrowedBooksModel {
  late bool status;
  late String message;
  late List<BorrowedBook> borrowedBooks;

  GetBorrowedBooksModel.fromJson(Map<String, dynamic> json) {
    status = json['status'] ?? false;
    message = json['message'] ?? '';

    borrowedBooks = [];
    if (json['borrowed_books'] != null && json['borrowed_books'] is List) {
      for (var item in json['borrowed_books']) {
        borrowedBooks.add(BorrowedBook.fromJson(item));
      }
    }
  }
}

class BorrowedBook {
  late int id;
  late int bookId;
  late int userId;
  late String requestStatus;
  late String startDate;
  late String endDate;
  late String createdAt;
  late String updatedAt;
  late Book book;

  BorrowedBook.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    bookId = json['book_id'] ?? 0;
    userId = json['user_id'] ?? 0;
    requestStatus = json['RequestStatus'] ?? '';
    startDate = json['StartDate'] ?? '';
    endDate = json['EndDate'] ?? '';
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
    book = Book.fromJson(json['book'] ?? {});
  }
}

class Book {
  late int id;
  late String title;
  late String author;
  late String coverPhoto;
  late String status;
  late String physicalState;

  Book.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    title = json['Title'] ?? '';
    author = json['Author'] ?? '';
    coverPhoto = json['CoverPhoto'] ?? '';
    status = json['Status'] ?? '';
    physicalState = json['PhysicalState'] ?? '';
  }
}