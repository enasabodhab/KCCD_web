import 'SearchBooksModel.dart';

class AddBookModel {
  final bool status;
  final String message;
  final List<BookData> addedBooks;
  final List<dynamic> errors;

  AddBookModel({
    required this.status,
    required this.message,
    required this.addedBooks,
    required this.errors,
  });

  factory AddBookModel.fromJson(Map<String, dynamic> json) {
    return AddBookModel(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      addedBooks: (json['added_books'] as List<dynamic>? ?? [])
          .map((e) => BookData.fromJson(e))
          .toList(),
      errors: json['errors'] ?? [],
    );
  }
}

class BookData {
  final String title;
  final String author;
  final String description;
  final int pageCount;
  final String status;
  final String physicalState;
  final String coverPhoto;
  final String updatedAt;
  final String createdAt;
  final int id;
  final List<Section> sections;

  BookData({
    required this.title,
    required this.author,
    required this.description,
    required this.pageCount,
    required this.status,
    required this.physicalState,
    required this.coverPhoto,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
    required this.sections,
  });

  factory BookData.fromJson(Map<String, dynamic> json) {
    return BookData(
      title: json['Title'] ?? '',
      author: json['Author'] ?? '',
      description: json['Description'] ?? '',
      pageCount: json['PageCount'] is int
          ? json['PageCount']
          : (int.tryParse(json['PageCount']?.toString() ?? '0') ?? 0),
      status: json['Status'] ?? '',
      physicalState: json['PhysicalState'] ?? '',
      coverPhoto: json['CoverPhoto'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      createdAt: json['created_at'] ?? '',
      id: json['id'] ?? 0,
      sections: (json['sections'] as List<dynamic>? ?? [])
          .map((e) => Section.fromJson(e))
          .toList(),
    );
  }
}
