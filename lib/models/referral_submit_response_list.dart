

class ReferralSubmitResponseList {
  String? patientId;
  String? status;
  String? cardNo;

  String? timestamp;
  String? message;
  String? details;
  int? code;

  ReferralSubmitResponseList(
      {this.patientId,
        this.status,
        this.cardNo,
        this.timestamp,
        this.message,
        this.details,
        this.code});

  ReferralSubmitResponseList.fromJson(Map<String, dynamic> json) {
    patientId = json['patientId'];
    status = json['status'];
    cardNo = json['cardNo'];
    timestamp = json['timestamp'];
    message = json['message'];
    details = json['details'];
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['patientId'] = this.patientId;
    data['status'] = this.status;
    data['cardNo'] = this.cardNo;
    data['timestamp'] = this.timestamp;
    data['message'] = this.message;
    data['details'] = this.details;
    data['code'] = this.code;
    return data;
  }
}












