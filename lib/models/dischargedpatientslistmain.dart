




import 'package:ysr_mithra/models/gerreferralcarddetailfinalliat.dart';
import 'package:ysr_mithra/models/getcardfinallist.dart';

class DischargedPatientsPatientDetailsListMain {
  final List<DischargedPatientDetailsList>? getDischargedpatientdetaillist;

  DischargedPatientsPatientDetailsListMain({
    this.getDischargedpatientdetaillist,
  });



  factory DischargedPatientsPatientDetailsListMain.fromJson(List<dynamic> parsedJson) {

    List<DischargedPatientDetailsList> getDischargedpatientdetaillisttemp = [];
    getDischargedpatientdetaillisttemp = parsedJson.map((i)=>DischargedPatientDetailsList.fromJson(i)).toList();

    return new DischargedPatientsPatientDetailsListMain(
        getDischargedpatientdetaillist: getDischargedpatientdetaillisttemp
    );
  }


}









class DischargedPatientDetailsList {
  String? healthCardNo;
  String? patientName;
  String? caseId;
  String? admissionDate;
  String? patientId;
  String? age;
  String? gender;
  String? uhid;
  String? status;

  DischargedPatientDetailsList(
      {this.healthCardNo,
        this.patientName,
        this.caseId,
        this.admissionDate,
        this.patientId,
        this.age,
        this.gender,
        this.uhid,
        this.status});

  DischargedPatientDetailsList.fromJson(Map<String, dynamic> json) {
    healthCardNo = json['healthCardNo'];
    patientName = json['patientName'];
    caseId = json['caseId'];
    admissionDate = json['admissionDate'];
    patientId = json['patientId'];
    age = json['age'];
    gender = json['gender'];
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
    data['uhid'] = this.uhid;
    data['status'] = this.status;
    return data;
  }
}