







class QualityAssessmentBean {

  String? timestamp;
  String? message;
  String? details;
  int? code;
  String? error;

  QualityAssessmentBean(
      {

        this.timestamp, this.message, this.details, this.code, this.error
      });

  QualityAssessmentBean.fromJson(Map<String, dynamic> json) {


    timestamp = json['timestamp'];
    message = json['message'];
    details = json['details'];
    code = json['code'];
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['timestamp'] = this.timestamp;
    data['message'] = this.message;
    data['details'] = this.details;
    data['code'] = this.code;
    data['error'] = this.error;
    return data;
  }
}
