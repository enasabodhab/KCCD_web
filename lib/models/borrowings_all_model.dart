class GetBorrowedBooksReportModel {
  late bool status;
  late List<BorrowedBookReport> data;

  GetBorrowedBooksReportModel.fromJson(Map<String, dynamic> json) {
    status = json['status'] ?? false;

    data = [];
    if (json['data'] != null && json['data'] is List) {
      for (var item in json['data']) {
        data.add(BorrowedBookReport.fromJson(item));
      }
    }
  }
}

class BorrowedBookReport {
  late String borrowerName;
  late String bookName;
  late String bookCondition;
  late String sectionName;
  late String borrowDate;

  BorrowedBookReport.fromJson(Map<String, dynamic> json) {
    borrowerName = json['اسم المستعير'] ?? '';
    bookName = json['اسم الكتاب'] ?? '';
    bookCondition = json['حالة الكتاب'] ?? '';
    sectionName = json['اسم القسم'] ?? '';
    borrowDate = json['تاريخ الاستعارة'] ?? '';
  }
}