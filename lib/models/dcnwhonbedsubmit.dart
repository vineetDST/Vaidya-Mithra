class DcNwhonbedSubmit {
  String? caseId;
  String? status;
  String? timestamp;
  String? message;
  String? details;
  int? code;
  String? error;

  DcNwhonbedSubmit(
      {this.caseId,
      this.status,
      this.timestamp,
      this.message,
      this.details,
      this.code,
      this.error});

  DcNwhonbedSubmit.fromJson(Map<String, dynamic> json) {
    caseId = json['caseId'];
    status = json['status'];
    timestamp = json['timestamp'];
    message = json['message'];
    details = json['details'];
    code = json['code'];
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['caseId'] = this.caseId;
    data['status'] = this.status;
    data['timestamp'] = this.timestamp;
    data['message'] = this.message;
    data['details'] = this.details;
    data['code'] = this.code;
    data['error'] = this.error;
    return data;
  }
}
