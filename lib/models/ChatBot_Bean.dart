



class ChatBotBean {
  String? URL;
  int? timestamp;
  String? message;
  String? details;
  int? code;
  String? error;


  ChatBotBean({this.URL, this.timestamp, this.message, this.details, this.code, this.error});

  ChatBotBean.fromJson(Map<String, dynamic> json) {
    URL = json['URL'];
    timestamp = json['timestamp'];
    message = json['message'];
    details = json['details'];
    code = json['code'];
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['URL'] = this.URL;
    data['timestamp'] = this.timestamp;
    data['message'] = this.message;
    data['details'] = this.details;
    data['code'] = this.code;
    data['error'] = this.error;
    return data;
  }
}