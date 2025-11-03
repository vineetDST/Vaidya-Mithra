


class DischargePatientDetailsMain {
  String? dischargeDate;
  String? dischargeLettertobeGiven;
  String? dischargePatient;
  String? dischargeLetterGiven;


  String? timestamp;
  String? message;
  String? details;
  int? code;

  DischargePatientDetailsMain(
      {this.dischargeDate,
        this.dischargeLettertobeGiven,
        this.dischargePatient,
        this.dischargeLetterGiven,

        this.timestamp,
        this.message,
        this.details,
        this.code});

  DischargePatientDetailsMain.fromJson(Map<String, dynamic> json) {
    dischargeDate = json['dischargeDate'];
    dischargeLettertobeGiven = json['dischargeLettertobeGiven'];
    dischargePatient = json['dischargePatient'];
    dischargeLetterGiven = json['dischargeLetterGiven'];

    timestamp = json['timestamp'];
    message = json['message'];
    details = json['details'];
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['dischargeDate'] = this.dischargeDate;
    data['dischargeLettertobeGiven'] = this.dischargeLettertobeGiven;
    data['dischargePatient'] = this.dischargePatient;
    data['dischargeLetterGiven'] = this.dischargeLetterGiven;

    data['timestamp'] = this.timestamp;
    data['message'] = this.message;
    data['details'] = this.details;
    data['code'] = this.code;
    return data;
  }
}












