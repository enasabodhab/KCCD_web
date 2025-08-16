class SearchBooksModel {
  final bool status;
  final List<BookData> books;

  SearchBooksModel({
    required this.status,
    required this.books,
  });

  factory SearchBooksModel.fromJson(Map<String, dynamic> json) {
    return SearchBooksModel(
      status: json['status'] is bool ? json['status'] : false,
      books: (json['books'] as List<dynamic>?)
          ?.map((e) => BookData.fromJson(e))
          .toList() ??
          [],
    );
  }
}

class BookData {
  final int? id;
  final String? title;
  final String? author;
  final String? description;
  final int? pageCount;
  final String? status;
  final String? physicalState;
  final String? coverPhoto;
  final String? createdAt;
  final String? updatedAt;
  final List<BookSection> bookSection;

  BookData({
    this.id,
    this.title,
    this.author,
    this.description,
    this.pageCount,
    this.status,
    this.physicalState,
    this.coverPhoto,
    this.createdAt,
    this.updatedAt,
    required this.bookSection,
  });

  factory BookData.fromJson(Map<String, dynamic> json) {
    return BookData(
      id: json['id'] is int ? json['id'] : null,
      title: json['Title'] is String ? json['Title'] : null,
      author: json['Author'] is String ? json['Author'] : null,
      description: json['Description'] is String ? json['Description'] : null,
      pageCount: json['PageCount'] is int
          ? json['PageCount']
          : (json['PageCount'] is String
          ? int.tryParse(json['PageCount'])
          : null) ?? 0,
      status: json['Status'] is String ? json['Status'] : null,
      physicalState: json['PhysicalState'] is String ? json['PhysicalState'] : null,
      coverPhoto: json['CoverPhoto'] is String ? json['CoverPhoto'] : null,
      createdAt: json['created_at'] is String ? json['created_at'] : null,
      updatedAt: json['updated_at'] is String ? json['updated_at'] : null,
      bookSection: (json['book_section'] as List<dynamic>?)
          ?.map((e) => BookSection.fromJson(e))
          .toList() ??
          [],
    );
  }
}

class BookSection {
  final int? id;
  final int? bookId;
  final int? sectionId;
  final String? createdAt;
  final String? updatedAt;
  final Section? section;

  BookSection({
    this.id,
    this.bookId,
    this.sectionId,
    this.createdAt,
    this.updatedAt,
    this.section,
  });

  factory BookSection.fromJson(Map<String, dynamic> json) {
    return BookSection(
      id: json['id'] is int ? json['id'] : null,
      bookId: json['book_id'] is int ? json['book_id'] : null,
      sectionId: json['section_id'] is int ? json['section_id'] : null,
      createdAt: json['created_at'] is String ? json['created_at'] : null,
      updatedAt: json['updated_at'] is String ? json['updated_at'] : null,
      section: json['sections'] is Map<String, dynamic>
          ? Section.fromJson(json['sections'])
          : null,
    );
  }
}

class Section {
  final int? id;
  final String? sectionName;
  final String? description;
  final int? booksCount;
  final String? createdAt;
  final String? updatedAt;

  Section({
    this.id,
    this.sectionName,
    this.description,
    this.booksCount,
    this.createdAt,
    this.updatedAt,
  });

  factory Section.fromJson(Map<String, dynamic> json) {
    return Section(
      id: json['id'] is int ? json['id'] : null,
      sectionName: json['SectionName'] is String ? json['SectionName'] : null,
      description: json['description'] is String ? json['description'] : null,
      booksCount: json['books_count'] is int
          ? json['books_count']
          : (json['books_count'] is String
          ? int.tryParse(json['books_count'])
          : null) ?? 0,
      createdAt: json['created_at'] is String ? json['created_at'] : null,
      updatedAt: json['updated_at'] is String ? json['updated_at'] : null,
    );
  }
}