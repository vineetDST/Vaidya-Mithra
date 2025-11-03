class DCNWHlist3AMain {
  final List<DCNWHlist3A>? getdcnwh3ahosp;

  DCNWHlist3AMain({
    this.getdcnwh3ahosp,
  });

  factory DCNWHlist3AMain.fromJson(List<dynamic> parsedJson) {
    List<DCNWHlist3A> getdcnwh3ahosptemp = [];
    getdcnwh3ahosptemp =
        parsedJson.map((i) => DCNWHlist3A.fromJson(i)).toList();

    return new DCNWHlist3AMain(getdcnwh3ahosp: getdcnwh3ahosptemp);
  }
}

class DCNWHlist3A {
  String? caseId;
  String? hospId;
  String? hospName;
  String? hospType;
  String? caseStatus;
  String? uhid;
  String? patientName;
  String? gender;
  String? age;
  String? totalOnBedCasesCount;
  String? onBedCasesCount;
  String? casesCount;

  DCNWHlist3A(
      {this.caseId,
      this.hospId,
      this.hospName,
      this.hospType,
      this.caseStatus,
      this.uhid,
      this.patientName,
      this.gender,
      this.age,
      this.totalOnBedCasesCount,
      this.onBedCasesCount,
      this.casesCount});

  DCNWHlist3A.fromJson(Map<String, dynamic> json) {
    caseId = json['caseId'];
    hospId = json['hospId'];
    hospName = json['hospName'];
    hospType = json['hospType'];
    caseStatus = json['caseStatus'];
    uhid = json['uhid'];
    patientName = json['patientName'];
    gender = json['gender'];
    age = json['age'];
    totalOnBedCasesCount = json['totalOnBedCasesCount'];
    onBedCasesCount = json['onBedCasesCount'];
    casesCount = json['casesCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['caseId'] = this.caseId;
    data['hospId'] = this.hospId;
    data['hospName'] = this.hospName;
    data['hospType'] = this.hospType;
    data['caseStatus'] = this.caseStatus;
    data['uhid'] = this.uhid;
    data['patientName'] = this.patientName;
    data['gender'] = this.gender;
    data['age'] = this.age;
    data['totalOnBedCasesCount'] = this.totalOnBedCasesCount;
    data['onBedCasesCount'] = this.onBedCasesCount;
    data['casesCount'] = this.casesCount;
    return data;
  }
}
