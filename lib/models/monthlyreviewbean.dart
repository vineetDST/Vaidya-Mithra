class MonthlyReviewSubmitRes {
  String? caseId;
  String? status;
  String? flagId;
  String? error;

  String? timestamp;
  String? message;
  String? details;
  int? code;

  MonthlyReviewSubmitRes(
      {this.caseId,
      this.status,
      this.flagId,
      this.error,
      this.timestamp,
      this.message,
      this.details,
      this.code});

  MonthlyReviewSubmitRes.fromJson(Map<String, dynamic> json) {
    caseId = json['caseId'];
    status = json['status'];
    flagId = json['flagId'];
    error = json['error'];

    timestamp = json['timestamp'];
    message = json['message'];
    details = json['details'];
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['caseId'] = this.caseId;
    data['status'] = this.status;
    data['flagId'] = this.flagId;
    data['error'] = this.error;

    data['timestamp'] = this.timestamp;
    data['message'] = this.message;
    data['details'] = this.details;
    data['code'] = this.code;
    return data;
  }
}
