

class LoginResponseModel {
  final String? token;
  String? message;
  String? msg;
  String? userid;
  String? userRole;
  String? apkVersion;


  String get gettoken => token ?? "";

  LoginResponseModel({this.token, this.message,this.msg, this.userid, this.userRole, this.apkVersion});

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      token: json["access_token"] != null ? json["access_token"] : "",
      message: json["message"] != null ? json["message"] : "",
      msg: json["msg"] != null ? json["msg"] : "",
      userid: json["userId"] != null ? json["userId"] : "",
      userRole: json["userRole"] != null ? json["userRole"] : "",
      apkVersion: json["apkVersion"] != null ? json["apkVersion"] : "",



    );
  }
}

class LoginRequestModel {
  String? email;
  String? password;

  LoginRequestModel({
    this.email,
    this.password,
  });

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      'userName': email!.trim(),
      'password': password!.trim(),
    };
    return map;
  }
}
