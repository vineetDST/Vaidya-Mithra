

class GetMithraDetails {
  String? hospName;
  String? district;
  String? due;
  String? lastUpdDt;
  String? hospId;
  String? userId;
  String? newEmpCode;
  String? encryptPassword;
  String? activeYN;
  String? role;

  GetMithraDetails(
      {this.hospName,
        this.district,
        this.due,
        this.lastUpdDt,
        this.hospId,
        this.userId,
        this.newEmpCode,
        this.encryptPassword,
        this.activeYN,
        this.role});

  GetMithraDetails.fromJson(Map<String, dynamic> json) {
    hospName = json['hospName'];
    district = json['district'];
    due = json['due'];
    lastUpdDt = json['lastUpdDt'];
    hospId = json['hospId'];
    userId = json['userId'];
    newEmpCode = json['newEmpCode'];
    encryptPassword = json['encryptPassword'];
    activeYN = json['activeYN'];
    role = json['role'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['hospName'] = this.hospName;
    data['district'] = this.district;
    data['due'] = this.due;
    data['lastUpdDt'] = this.lastUpdDt;
    data['hospId'] = this.hospId;
    data['userId'] = this.userId;
    data['newEmpCode'] = this.newEmpCode;
    data['encryptPassword'] = this.encryptPassword;
    data['activeYN'] = this.activeYN;
    data['role'] = this.role;
    return data;
  }
}
