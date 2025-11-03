class DCNWHcountsbyHospitalsMain {
  final List<DCNWHcountsbyhosp>? getdcnewhcountsbyhosp;

  DCNWHcountsbyHospitalsMain({
    this.getdcnewhcountsbyhosp,
  });

  factory DCNWHcountsbyHospitalsMain.fromJson(List<dynamic> parsedJson) {
    List<DCNWHcountsbyhosp> getdcnewhcountsbyhosptemp = [];
        
    getdcnewhcountsbyhosptemp =
        parsedJson.map((i) => DCNWHcountsbyhosp.fromJson(i)).toList();

    return new DCNWHcountsbyHospitalsMain(
        getdcnewhcountsbyhosp: getdcnewhcountsbyhosptemp);
  }
}

class DCNWHcountsbyhosp {
  String? hospId;
  String? patientName;
  String? age;
  String? gender;
  String? uhid;
  String? caseId;
  String? hospName;
  String? onBedCasesCount; // To Be Visisited For OnBed Cases
  String? submitCasesCount; // Verified
  String? patAvailable;
  String? submitHospCount;
  String? patNotAvailable;

  DCNWHcountsbyhosp(
      {this.hospId,
      this.patientName,
      this.age,
      this.gender,
      this.uhid,
      this.caseId,
      this.hospName,
      this.onBedCasesCount,
      this.submitCasesCount,
      this.patAvailable,
        this.submitHospCount,
      this.patNotAvailable});

  DCNWHcountsbyhosp.fromJson(Map<String, dynamic> json) {
    hospId = json['hospId'];
    patientName = json['patientName'];
    age = json['age'];
    gender = json['gender'];
    uhid = json['uhid'];
    caseId = json['caseId'];
    hospName = json['hospName'];
    onBedCasesCount = json['onBedCasesCount'];
    submitCasesCount = json['submitCasesCount'];
    patAvailable = json['patAvailable'];
    submitHospCount = json['submitHospCount'];
    patNotAvailable = json['patNotAvailable'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['hospId'] = this.hospId;
    data['patientName'] = this.patientName;
    data['age'] = this.age;
    data['gender'] = this.gender;
    data['uhid'] = this.uhid;
    data['caseId'] = this.caseId;
    data['hospName'] = this.hospName;
    data['onBedCasesCount'] = this.onBedCasesCount;
    data['submitCasesCount'] = this.submitCasesCount;
    data['patAvailable'] = this.patAvailable;
    data['submitHospCount'] = this.submitHospCount;
    data['patNotAvailable'] = this.patNotAvailable;
    return data;
  }
}
