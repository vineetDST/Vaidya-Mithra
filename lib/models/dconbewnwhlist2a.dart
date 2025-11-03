class DCNWHlist2AMain {
  final List<DCNWHlist2A>? getdcnwh2ahosp;

  DCNWHlist2AMain({
    this.getdcnwh2ahosp,
  });

  factory DCNWHlist2AMain.fromJson(List<dynamic> parsedJson) {
    List<DCNWHlist2A> getdcnwh2ahosptemp = [];
    getdcnwh2ahosptemp =
        parsedJson.map((i) => DCNWHlist2A.fromJson(i)).toList();

    return new DCNWHlist2AMain(getdcnwh2ahosp: getdcnwh2ahosptemp);
  }
}

class DCNWHlist2A {
  String? onBedCasesCount;
  String? hospId;
  String? hospType;
  String? patientName;
  String? specialityCode;
  String? specialityName;
  String? age;
  String? gender;
  String? uhid;
  String? caseId;
  String? hospName;
  String? caseStatus;
  String? totalOnBedCasesCount;
  String? casesCount;

  DCNWHlist2A(
      {this.onBedCasesCount,
      this.hospId,
      this.hospType,
      this.patientName,
      this.specialityCode,
      this.specialityName,
      this.age,
      this.gender,
      this.uhid,
      this.caseId,
      this.hospName,
      this.caseStatus,
      this.totalOnBedCasesCount,
      this.casesCount});

  DCNWHlist2A.fromJson(Map<String, dynamic> json) {
    onBedCasesCount = json['onBedCasesCount'];
    hospId = json['hospId'];
    hospType = json['hospType'];
    patientName = json['patientName'];
    specialityCode = json['specialityCode'];
    specialityName = json['specialityName'];
    age = json['age'];
    gender = json['gender'];
    uhid = json['uhid'];
    caseId = json['caseId'];
    hospName = json['hospName'];
    caseStatus = json['caseStatus'];
    totalOnBedCasesCount = json['totalOnBedCasesCount'];
    casesCount = json['casesCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['onBedCasesCount'] = this.onBedCasesCount;
    data['hospId'] = this.hospId;
    data['hospType'] = this.hospType;
    data['patientName'] = this.patientName;

    data['specialityCode'] = this.specialityCode;
    data['specialityName'] = this.specialityName;
    data['age'] = this.age;
    data['gender'] = this.gender;
    data['uhid'] = this.uhid;
    data['caseId'] = this.caseId;
    data['hospName'] = this.hospName;
    data['caseStatus'] = this.caseStatus;
    data['totalOnBedCasesCount'] = this.totalOnBedCasesCount;
    data['casesCount'] = this.casesCount;
    return data;
  }
}
