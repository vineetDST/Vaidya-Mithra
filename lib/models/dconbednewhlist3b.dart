class DCNWHlist3BMain {
  final List<DCNWHlist3B>? getdcnwh3bhosp;

  DCNWHlist3BMain({
    this.getdcnwh3bhosp,
  });

  factory DCNWHlist3BMain.fromJson(List<dynamic> parsedJson) {
    List<DCNWHlist3B> getdcnwh3bhosptemp = [];
    getdcnwh3bhosptemp =
        parsedJson.map((i) => DCNWHlist3B.fromJson(i)).toList();

    return new DCNWHlist3BMain(getdcnwh3bhosp: getdcnwh3bhosptemp);
  }
}

class DCNWHlist3B {
  String? healthCardNo;
  String? specialty;
  String? procedure;
  String? questionaryFlag;
  String? lstUpdDt;
  String? patientName;
  String? age;
  String? gender;
  String? uhid;
  String? caseId;
  String? caseStatus;
  String? caseStatusName;
  String? hospitalName;

  DCNWHlist3B(
      {this.healthCardNo,
      this.specialty,
      this.procedure,
      this.questionaryFlag,
      this.lstUpdDt,
      this.patientName,
      this.age,
      this.gender,
      this.uhid,
      this.caseId,
      this.caseStatus,
      this.caseStatusName,
      this.hospitalName});

  DCNWHlist3B.fromJson(Map<String, dynamic> json) {
    healthCardNo = json['healthCardNo'];
    specialty = json['specialty'];
    procedure = json['procedure'];
    questionaryFlag = json['questionaryFlag'];
    lstUpdDt = json['lstUpdDt'];
    patientName = json['patientName'];
    age = json['age'];
    gender = json['gender'];
    uhid = json['uhid'];
    caseId = json['caseId'];
    caseStatus = json['caseStatus'];
    caseStatusName = json['caseStatusName'];
    hospitalName = json['hospitalName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['healthCardNo'] = this.healthCardNo;
    data['specialty'] = this.specialty;
    data['procedure'] = this.procedure;
    data['questionaryFlag'] = this.questionaryFlag;
    data['lstUpdDt'] = this.lstUpdDt;
    data['patientName'] = this.patientName;
    data['age'] = this.age;
    data['gender'] = this.gender;
    data['uhid'] = this.uhid;
    data['caseId'] = this.caseId;
    data['caseStatus'] = this.caseStatus;
    data['caseStatusName'] = this.caseStatusName;
    data['hospitalName'] = this.hospitalName;
    return data;
  }
}
