class ShowAllBooksModel {
  bool? status;
  SectionData? section;
  List<BookData>? books;

  ShowAllBooksModel({this.status, this.section, this.books});

  factory ShowAllBooksModel.fromJson(Map<String, dynamic> json) {
    return ShowAllBooksModel(
      status: json['status'],
      section: json['section'] != null
          ? SectionData.fromJson(json['section'])
          : null,
      books: json['books'] != null
          ? List<BookData>.from(
          json['books'].map((x) => BookData.fromJson(x)))
          : null,
    );
  }
}

class SectionData {
  final int id;
  final String name;
  final String description;
  final int booksCount;

  SectionData({
    required this.id,
    required this.name,
    required this.description,
    required this.booksCount,
  });

  factory SectionData.fromJson(Map<String, dynamic> json) {
    return SectionData(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      booksCount: json['books_count'],
    );
  }
}

class BookData {
  final int id;
  final String title;
  final String author;
  final String description;
  final String status;
  final String physicalState;
  final String coverPhoto;

  BookData({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.status,
    required this.physicalState,
    required this.coverPhoto,
  });

  factory BookData.fromJson(Map<String, dynamic> json) {
    return BookData(
      id: json['id'],
      title: json['Title'],
      author: json['Author'],
      description: json['Description'],
      status: json['Status'],
      physicalState: json['PhysicalState'],
      coverPhoto: json['CoverPhoto'],
    );
  }
}