





class OnBedPatientDetailsListMain {
  final List<OnBedPatientDetailsList>? getonbedpatientdetaillist;

  OnBedPatientDetailsListMain({
    this.getonbedpatientdetaillist,
  });



  factory OnBedPatientDetailsListMain.fromJson(List<dynamic> parsedJson) {

    List<OnBedPatientDetailsList> getonbedpatientdetaillisttemp = [];
    getonbedpatientdetaillisttemp = parsedJson.map((i)=>OnBedPatientDetailsList.fromJson(i)).toList();

    return new OnBedPatientDetailsListMain(
        getonbedpatientdetaillist: getonbedpatientdetaillisttemp
    );
  }


}









class OnBedPatientDetailsList {
  String? cardNo;
  String? caseStatusId;
  String? admissionDate;
  String? patientName;
  String? caseId;
  String? age;
  String? gender;
  String? caseStatus;

  OnBedPatientDetailsList(
      {this.cardNo,
        this.caseStatusId,
        this.admissionDate,
        this.patientName,
        this.caseId,
        this.age,
        this.gender,
        this.caseStatus});

  OnBedPatientDetailsList.fromJson(Map<String, dynamic> json) {
    cardNo = json['cardNo'];
    caseStatusId = json['caseStatusId'];
    admissionDate = json['admissionDate'];
    patientName = json['patientName'];
    caseId = json['caseId'];
    age = json['age'];
    gender = json['gender'];
    caseStatus = json['caseStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['cardNo'] = this.cardNo;
    data['caseStatusId'] = this.caseStatusId;
    data['admissionDate'] = this.admissionDate;
    data['patientName'] = this.patientName;
    data['caseId'] = this.caseId;
    data['age'] = this.age;
    data['gender'] = this.gender;
    data['caseStatus'] = this.caseStatus;
    return data;
  }
}