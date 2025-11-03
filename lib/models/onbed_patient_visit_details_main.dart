


class OnBedPatientVisitDetailsMain {
  final List<OnBedPatientVisitDetails>? getonbedpatientvisitdetails;

  OnBedPatientVisitDetailsMain({
    this.getonbedpatientvisitdetails,
  });



  factory OnBedPatientVisitDetailsMain.fromJson(List<dynamic> parsedJson) {

    List<OnBedPatientVisitDetails> getonbedpatientvisitdetailstemp = [];
    getonbedpatientvisitdetailstemp = parsedJson.map((i)=>OnBedPatientVisitDetails.fromJson(i)).toList();

    return new OnBedPatientVisitDetailsMain(
        getonbedpatientvisitdetails: getonbedpatientvisitdetailstemp
    );
  }


}





class OnBedPatientVisitDetails {
  String? cardNo;
  String? patientId;
  String? caseStatusId;
  String? admissionDate;
  String? patientName;
  String? caseId;
  String? age;
  String? gender;
  String? caseStatus;

  OnBedPatientVisitDetails(
      {this.cardNo,
        this.patientId,
        this.caseStatusId,
        this.admissionDate,
        this.patientName,
        this.caseId,
        this.age,
        this.gender,
        this.caseStatus});

  OnBedPatientVisitDetails.fromJson(Map<String, dynamic> json) {
    cardNo = json['cardNo'];
    patientId = json['patientId'];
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
    data['patientId'] = this.patientId;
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









