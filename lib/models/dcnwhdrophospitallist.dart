class DCNWHdrophospitallistListMain {
  final List<DCNWHdrophospitallistList>? getdcnewhdrophospitallist;

  DCNWHdrophospitallistListMain({
    this.getdcnewhdrophospitallist,
  });

  factory DCNWHdrophospitallistListMain.fromJson(List<dynamic> parsedJson) {
    List<DCNWHdrophospitallistList> getdcnewhdrophospitallisttemp = [];
       
    getdcnewhdrophospitallisttemp =
        parsedJson.map((i) => DCNWHdrophospitallistList.fromJson(i)).toList();

    return new DCNWHdrophospitallistListMain(
        getdcnewhdrophospitallist: getdcnewhdrophospitallisttemp);
  }
}

class DCNWHdrophospitallistList {
  String? patientName;
  String? hospId;
  String? hospType;
  String? age;
  String? gender;
  String? uhid;
  String? caseId;
  String? hospName;
  String? caseStatus;
  String? totalOnBedCasesCount;
  String? onBedCasesCount;
  String? casesCount;

  DCNWHdrophospitallistList(
      {this.patientName,
      this.hospId,
      this.hospType,
      this.age,
      this.gender,
      this.uhid,
      this.caseId,
      this.hospName,
      this.caseStatus,
      this.totalOnBedCasesCount,
      this.onBedCasesCount,
      this.casesCount});

  DCNWHdrophospitallistList.fromJson(Map<String, dynamic> json) {
    patientName = json['patientName'];
    hospId = json['hospId'];
    hospType = json['hospType'];
    age = json['age'];
    gender = json['gender'];
    uhid = json['uhid'];
    caseId = json['caseId'];
    hospName = json['hospName'];
    caseStatus = json['caseStatus'];
    totalOnBedCasesCount = json['totalOnBedCasesCount'];
    onBedCasesCount = json['onBedCasesCount'];
    casesCount = json['casesCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['patientName'] = this.patientName;
    data['hospId'] = this.hospId;
    data['hospType'] = this.hospType;
    data['age'] = this.age;
    data['gender'] = this.gender;
    data['uhid'] = this.uhid;
    data['caseId'] = this.caseId;
    data['hospName'] = this.hospName;
    data['caseStatus'] = this.caseStatus;
    data['totalOnBedCasesCount'] = this.totalOnBedCasesCount;
    data['onBedCasesCount'] = this.onBedCasesCount;
    data['casesCount'] = this.casesCount;
    return data;
  }
}
