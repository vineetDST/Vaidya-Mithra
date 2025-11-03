






class MedcoPatientDetailsListMain {
  final List<MedcoPatientDetailsList>? getmedcopatientdetaillist;

  MedcoPatientDetailsListMain({
    this.getmedcopatientdetaillist,
  });



  factory MedcoPatientDetailsListMain.fromJson(List<dynamic> parsedJson) {

    List<MedcoPatientDetailsList> getmedcopatientdetaillisttemp = [];
    getmedcopatientdetaillisttemp = parsedJson.map((i)=>MedcoPatientDetailsList.fromJson(i)).toList();

    return new MedcoPatientDetailsListMain(
        getmedcopatientdetaillist: getmedcopatientdetaillisttemp
    );
  }


}









class MedcoPatientDetailsList {
  String? cardNo;
  String? caseStatusId;
  String? patientId;
  String? patientName;
  String? caseId;
  String? age;
  String? gender;
  String? caseStatus;

  MedcoPatientDetailsList(
      {this.cardNo,
        this.caseStatusId,
        this.patientId,
        this.patientName,
        this.caseId,
        this.age,
        this.gender,
        this.caseStatus});

  MedcoPatientDetailsList.fromJson(Map<String, dynamic> json) {
    cardNo = json['cardNo'];
    caseStatusId = json['caseStatusId'];
    patientId = json['patientId'];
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
    data['patientId'] = this.patientId;
    data['patientName'] = this.patientName;
    data['caseId'] = this.caseId;
    data['age'] = this.age;
    data['gender'] = this.gender;
    data['caseStatus'] = this.caseStatus;
    return data;
  }
}