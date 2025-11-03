







class PDischargeFeedBean {

  String? timestamp;
  String? message;
  String? details;
  String? caseId;
  String? status;
  String? flagId;
  int? code;
  String? error;

  PDischargeFeedBean(
      {

        this.timestamp, this.message, this.details, this.caseId,this.status,this.flagId, this.code, this.error
      });

  PDischargeFeedBean.fromJson(Map<String, dynamic> json) {


    timestamp = json['timestamp'];
    message = json['message'];
    details = json['details'];
    caseId = json['caseId'];
    status = json['status'];
    flagId = json['flagId'];
    code = json['code'];
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['timestamp'] = this.timestamp;
    data['message'] = this.message;
    data['details'] = this.details;
    data['caseId'] = this.caseId;
    data['status'] = this.status;
    data['flagId'] = this.flagId;
    data['code'] = this.code;
    data['error'] = this.error;
    return data;
  }
}
