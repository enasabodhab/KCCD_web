// import 'SearchBooksModel.dart';
//
// class AddBookModel {
//   final bool status;
//   final String message;
//   final List<BookData> addedBooks;
//   final List<dynamic> errors;
//
//   AddBookModel({
//     required this.status,
//     required this.message,
//     required this.addedBooks,
//     required this.errors,
//   });
//
//   factory AddBookModel.fromJson(Map<String, dynamic> json) {
//     return AddBookModel(
//       status: json['status'] ?? false,
//       message: json['message'] ?? '',
//       addedBooks: (json['added_books'] as List<dynamic>? ?? [])
//           .map((e) => BookData.fromJson(e))
//           .toList(),
//       errors: json['errors'] ?? [],
//     );
//   }
// }
//
// class BookData {
//   final String title;
//   final String author;
//   final String description;
//   final int pageCount;
//   final String status;
//   final String physicalState;
//   final String coverPhoto;
//   final String updatedAt;
//   final String createdAt;
//   final int id;
//   final List<Section> sections;
//
//   BookData({
//     required this.title,
//     required this.author,
//     required this.description,
//     required this.pageCount,
//     required this.status,
//     required this.physicalState,
//     required this.coverPhoto,
//     required this.updatedAt,
//     required this.createdAt,
//     required this.id,
//     required this.sections,
//   });
//
//   factory BookData.fromJson(Map<String, dynamic> json) {
//     return BookData(
//       title: json['Title'] ?? '',
//       author: json['Author'] ?? '',
//       description: json['Description'] ?? '',
//       pageCount: json['PageCount'] is int
//           ? json['PageCount']
//           : (int.tryParse(json['PageCount']?.toString() ?? '0') ?? 0),
//       status: json['Status'] ?? '',
//       physicalState: json['PhysicalState'] ?? '',
//       coverPhoto: json['CoverPhoto'] ?? '',
//       updatedAt: json['updated_at'] ?? '',
//       createdAt: json['created_at'] ?? '',
//       id: json['id'] ?? 0,
//       sections: (json['sections'] as List<dynamic>? ?? [])
//           .map((e) => Section.fromJson(e))
//           .toList(),
//     );
//   }
// }
class AddBookModel {
  late bool status;
  late String message;
  late List<AddedBook> addedBooks;
  late List<dynamic> errors;

  AddBookModel.fromJson(Map<String, dynamic> json) {
    status = json['status'] ?? false;
    message = json['message'] ?? '';
    errors = json['errors'] ?? [];

    addedBooks = [];
    if (json['added_books'] != null && json['added_books'] is List) {
      for (var item in json['added_books']) {
        addedBooks.add(AddedBook.fromJson(item));
      }
    }
  }
}

class AddedBook {
  late int id;
  late String title;
  late String author;
  late String description;
  late String pageCount;
  late String status;
  late String physicalState;
  late String coverPhoto;
  late String createdAt;
  late String updatedAt;
  late List<Section> sections;

  AddedBook.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    title = json['Title'] ?? '';
    author = json['Author'] ?? '';
    description = json['Description'] ?? '';
    pageCount = json['PageCount'] ?? '';
    status = json['Status'] ?? '';
    physicalState = json['PhysicalState'] ?? '';
    coverPhoto = json['CoverPhoto'] ?? '';
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';

    sections = [];
    if (json['sections'] != null && json['sections'] is List) {
      for (var item in json['sections']) {
        sections.add(Section.fromJson(item));
      }
    }
  }
}

class Section {
  late int id;
  late String sectionName;
  late String description;
  late int booksCount;
  late String createdAt;
  late String updatedAt;
  late Pivot pivot;

  Section.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    sectionName = json['SectionName'] ?? '';
    description = json['description'] ?? '';
    booksCount = json['books_count'] ?? 0;
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
    pivot = Pivot.fromJson(json['pivot'] ?? {});
  }
}

class Pivot {
  late int bookId;
  late int sectionId;
  late String createdAt;
  late String updatedAt;

  Pivot.fromJson(Map<String, dynamic> json) {
    bookId = json['book_id'] ?? 0;
    sectionId = json['section_id'] ?? 0;
    createdAt = json['created_at'] ?? '';
    updatedAt = json['updated_at'] ?? '';
  }
}