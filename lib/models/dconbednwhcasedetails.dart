class DCNWHonbedCaseDetailsMain {
  final List<DCNWHonbedCaseDetails>? getdcnwhcasedetails;

  DCNWHonbedCaseDetailsMain({
    this.getdcnwhcasedetails,
  });

  factory DCNWHonbedCaseDetailsMain.fromJson(List<dynamic> parsedJson) {
    List<DCNWHonbedCaseDetails> getdcnwhcasedetailstemp = [];
         
    getdcnwhcasedetailstemp =
        parsedJson.map((i) => DCNWHonbedCaseDetails.fromJson(i)).toList();

    return new DCNWHonbedCaseDetailsMain(
        getdcnwhcasedetails: getdcnwhcasedetailstemp);
  }
}

class DCNWHonbedCaseDetails {
  String? hospitalName;
  String? healthCardNo;
  String? caseStatusName;
  String? specialty;
  String? procedure;
  String? questionaryFlag;
  String? lstUpdDt;
  String? caseId;
  String? caseStatus;
  String? uhid;
  String? gender;
  String? patientName;
  String? userId;
  String? hospId;
  String? age;

  DCNWHonbedCaseDetails(
      {this.hospitalName,
      this.healthCardNo,
      this.caseStatusName,
      this.specialty,
      this.procedure,
      this.questionaryFlag,
      this.lstUpdDt,
      this.caseId,
      this.caseStatus,
      this.uhid,
      this.gender,
      this.patientName,
      this.userId,
      this.hospId,
      this.age});

  DCNWHonbedCaseDetails.fromJson(Map<String, dynamic> json) {
    hospitalName = json['hospitalName'];
    healthCardNo = json['healthCardNo'];
    caseStatusName = json['caseStatusName'];
    specialty = json['specialty'];
    procedure = json['procedure'];
    questionaryFlag = json['questionaryFlag'];
    lstUpdDt = json['lstUpdDt'];
    caseId = json['caseId'];
    caseStatus = json['caseStatus'];
    uhid = json['uhid'];
    gender = json['gender'];
    patientName = json['patientName'];
    userId = json['userId'];
    hospId = json['hospId'];
    age = json['age'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['hospitalName'] = this.hospitalName;
    data['healthCardNo'] = this.healthCardNo;
    data['caseStatusName'] = this.caseStatusName;
    data['specialty'] = this.specialty;
    data['procedure'] = this.procedure;
    data['questionaryFlag'] = this.questionaryFlag;
    data['lstUpdDt'] = this.lstUpdDt;
    data['caseId'] = this.caseId;
    data['caseStatus'] = this.caseStatus;
    data['uhid'] = this.uhid;
    data['gender'] = this.gender;
    data['patientName'] = this.patientName;
    data['userId'] = this.userId;
    data['hospId'] = this.hospId;
    data['age'] = this.age;
    return data;
  }
}
