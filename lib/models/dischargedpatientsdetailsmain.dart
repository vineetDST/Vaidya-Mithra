





class DischargedPatientVisitDetailsMain {
  final List<DischargedPatientVisitDetails>? getdischargedpatientvisitdetails;

  DischargedPatientVisitDetailsMain({
    this.getdischargedpatientvisitdetails,
  });



  factory DischargedPatientVisitDetailsMain.fromJson(List<dynamic> parsedJson) {

    List<DischargedPatientVisitDetails> getdischargedpatientvisitdetailstemp =[];
    getdischargedpatientvisitdetailstemp = parsedJson.map((i)=>DischargedPatientVisitDetails.fromJson(i)).toList();

    return new DischargedPatientVisitDetailsMain(
        getdischargedpatientvisitdetails: getdischargedpatientvisitdetailstemp
    );
  }


}




class DischargedPatientVisitDetails {
  String? healthCardNo;
  String? patientName;
  String? caseId;
  String? admissionDate;
  String? patientId;
  String? age;
  String? gender;
  String? capturedAttach;
  String? uhid;
  String? status;

  DischargedPatientVisitDetails(
      {this.healthCardNo,
        this.patientName,
        this.caseId,
        this.admissionDate,
        this.patientId,
        this.age,
        this.gender,
        this.capturedAttach,
        this.uhid,
        this.status});

  DischargedPatientVisitDetails.fromJson(Map<String, dynamic> json) {
    healthCardNo = json['healthCardNo'];
    patientName = json['patientName'];
    caseId = json['caseId'];
    admissionDate = json['admissionDate'];
    patientId = json['patientId'];
    age = json['age'];
    gender = json['gender'];
    capturedAttach = json['capturedAttach'];
    uhid = json['uhid'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['healthCardNo'] = this.healthCardNo;
    data['patientName'] = this.patientName;
    data['caseId'] = this.caseId;
    data['admissionDate'] = this.admissionDate;
    data['patientId'] = this.patientId;
    data['age'] = this.age;
    data['gender'] = this.gender;
    data['capturedAttach'] = this.capturedAttach;
    data['uhid'] = this.uhid;
    data['status'] = this.status;
    return data;
  }
}
