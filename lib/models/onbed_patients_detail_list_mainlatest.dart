class OnBedPatientDetailsListMainLatest {
  String? totalOnBedCount;
  String? balanceOnBedCount;
  List<OnBedList>? onBedList;

  OnBedPatientDetailsListMainLatest({this.totalOnBedCount, this.balanceOnBedCount, this.onBedList});

  OnBedPatientDetailsListMainLatest.fromJson(Map<String, dynamic> json) {
    totalOnBedCount = json['totalOnBedCount'];
    balanceOnBedCount = json['balanceOnBedCount'];
    if (json['onBedList'] != null) {
      onBedList = [];
      json['onBedList'].forEach((v) {
        onBedList!.add(new OnBedList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['totalOnBedCount'] = this.totalOnBedCount;
    data['balanceOnBedCount'] = this.balanceOnBedCount;
    if (this.onBedList != null) {
      data['onBedList'] = this.onBedList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class OnBedList {
  String? caseId;
  String? gender;
  String? patientName;
  String? cardNo;
  String? caseStatusId;
  String? admissionDate;
  String? age;
  String? caseStatus;

  OnBedList(
      {this.caseId,
        this.gender,
        this.patientName,
        this.cardNo,
        this.caseStatusId,
        this.admissionDate,
        this.age,
        this.caseStatus});

  OnBedList.fromJson(Map<String, dynamic> json) {
    caseId = json['caseId'];
    gender = json['gender'];
    patientName = json['patientName'];
    cardNo = json['cardNo'];
    caseStatusId = json['caseStatusId'];
    admissionDate = json['admissionDate'];
    age = json['age'];
    caseStatus = json['caseStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['caseId'] = this.caseId;
    data['gender'] = this.gender;
    data['patientName'] = this.patientName;
    data['cardNo'] = this.cardNo;
    data['caseStatusId'] = this.caseStatusId;
    data['admissionDate'] = this.admissionDate;
    data['age'] = this.age;
    data['caseStatus'] = this.caseStatus;
    return data;
  }
}