class SetKCCDProgramWorkTimesModel {
  late String message;

  SetKCCDProgramWorkTimesModel({required this.message});

  SetKCCDProgramWorkTimesModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }
}
