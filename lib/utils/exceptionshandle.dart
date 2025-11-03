

class ExceptionHandle {
  String? timestamp;
  String? message;
  String? details;
  int? code;
  String? error;


  ExceptionHandle({this.timestamp, this.message, this.details, this.code, this.error});

  ExceptionHandle.fromJson(Map<String, dynamic> json) {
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