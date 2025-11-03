







class NetworkHospitalMithraContactNumberResponseModel {
  String? mobileNo;
  String? name;


  String? timestamp;
  String? message;
  String? details;
  int? code;
  String? error;

  NetworkHospitalMithraContactNumberResponseModel(
      {this.mobileNo, this.name,

        this.timestamp, this.message, this.details, this.code, this.error
      });

  NetworkHospitalMithraContactNumberResponseModel.fromJson(Map<String, dynamic> json) {
    mobileNo = json['mobileNo'];
    name = json['name'];


    timestamp = json['timestamp'];
    message = json['message'];
    details = json['details'];
    code = json['code'];
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['mobileNo'] = this.mobileNo;
    data['name'] = this.name;


    data['timestamp'] = this.timestamp;
    data['message'] = this.message;
    data['details'] = this.details;
    data['code'] = this.code;
    data['error'] = this.error;
    return data;
  }
}