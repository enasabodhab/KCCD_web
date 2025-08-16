class ShowOneBookModel {
  final bool status;
  final BookDetails? book;
  final String? message;

  ShowOneBookModel({
    required this.status,
    this.book,
    this.message,
  });

  factory ShowOneBookModel.fromJson(Map<String, dynamic> json) {
    return ShowOneBookModel(
      status: json['status'] as bool? ?? false,
      book: json['book'] != null ? BookDetails.fromJson(json['book']) : null,
      message: json['message'] as String?,
    );
  }
}

class BookDetails {
  final int id;
  final String title;
  final String author;
  final String description;
  final int pageCount;
  final String status;
  final String physicalState;
  final String? coverPhoto;
  final List<Section> sections;

  BookDetails({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.pageCount,
    required this.status,
    required this.physicalState,
    this.coverPhoto,
    required this.sections,
  });

  factory BookDetails.fromJson(Map<String, dynamic> json) {
    return BookDetails(
      id: int.tryParse(json['id'].toString()) ?? 0,  // تحويل آمن من String إلى int
      title: json['Title'] as String? ?? '',
      author: json['Author'] as String? ?? '',
      description: json['Description'] as String? ?? '',
      pageCount: int.tryParse(json['PageCount'].toString()) ?? 0,  // نفس التحويل هنا
      status: json['Status'] as String? ?? '',
      physicalState: json['PhysicalState'] as String? ?? '',
      coverPhoto: json['CoverPhoto'] as String?,
      sections: json['sections'] != null
          ? (json['sections'] as List).map((e) => Section.fromJson(e)).toList()
          : [],
    );
  }}

class Section {
  final int id;
  final String sectionName;
  final String description;

  Section({
    required this.id,
    required this.sectionName,
    required this.description,
  });

  factory Section.fromJson(Map<String, dynamic> json) {
    return Section(
      id: int.tryParse(json['id'].toString()) ?? 0,
      sectionName: json['SectionName'] as String? ?? '',
      description: json['description'] as String? ?? '',
    );
  }
}
