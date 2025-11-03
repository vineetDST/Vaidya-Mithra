


class AasaraAcCaptureSubmitResponseList {
  String? caseId;
  String? status;
  String? flagId;


  String? timestamp;
  String? message;
  String? details;
  int? code;

  AasaraAcCaptureSubmitResponseList(
      {this.caseId,
        this.status,
        this.flagId,

        this.timestamp,
        this.message,
        this.details,
        this.code});

  AasaraAcCaptureSubmitResponseList.fromJson(Map<String, dynamic> json) {
    caseId = json['caseId'];
    status = json['status'];
    flagId = json['flagId'];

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

    data['timestamp'] = this.timestamp;
    data['message'] = this.message;
    data['details'] = this.details;
    data['code'] = this.code;
    return data;
  }
}












