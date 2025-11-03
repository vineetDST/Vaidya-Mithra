


class LoginResponseModelnew {
  String? accessToken;
  String? refreshToken;
  String? tokenType;
  String? expiresIn;
  String? scope;
  String? userid;
  String? jti;
  String? userRole;
  String? cardNumber;

  String? photoflag;
  String? encodedString;

  String? timestamp;
  String? message;
  String? details;
  int? code;
  String? error;

  LoginResponseModelnew(
      {this.accessToken,
        this.refreshToken,
        this.tokenType,
        this.expiresIn,
        this.scope,
        this.userid,
        this.jti,
        this.userRole,
        this.cardNumber,

        this.photoflag,
        this.encodedString,


        this.timestamp, this.message, this.details, this.code, this.error
      });

  LoginResponseModelnew.fromJson(Map<String, dynamic> json) {
    accessToken = json['access_token'];
    refreshToken = json['refresh_token'];
    tokenType = json['token_type'];
    expiresIn = json['expires_in'];
    scope = json['scope'];
    userid = json['userid'];
    jti = json['jti'];
    userRole = json['userRole'];
    cardNumber = json['cardNumber'];

    photoflag = json['photoflag'];
    encodedString = json['encodedString'];

    timestamp = json['timestamp'];
    message = json['message'];
    details = json['details'];
    code = json['code'];
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['access_token'] = this.accessToken;
    data['refresh_token'] = this.refreshToken;
    data['token_type'] = this.tokenType;
    data['expires_in'] = this.expiresIn;
    data['scope'] = this.scope;
    data['userid'] = this.userid;
    data['jti'] = this.jti;
    data['userRole'] = this.userRole;
    data['cardNumber'] = this.cardNumber;

    data['photoflag'] = this.photoflag;
    data['encodedString'] = this.encodedString;

    data['timestamp'] = this.timestamp;
    data['message'] = this.message;
    data['details'] = this.details;
    data['code'] = this.code;
    data['error'] = this.error;
    return data;
  }
}