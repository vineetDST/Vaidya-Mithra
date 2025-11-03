


class OnBedPatientDetailsMain {
  String? onBedPatient;
  String? updated;
  String? toBeUpdate;
  String? hospName;


  String? timestamp;
  String? message;
  String? details;
  int? code;

  OnBedPatientDetailsMain(
      {this.onBedPatient,
        this.updated,
        this.toBeUpdate,
        this.hospName,

        this.timestamp,
        this.message,
        this.details,
        this.code});

  OnBedPatientDetailsMain.fromJson(Map<String, dynamic> json) {
    onBedPatient = json['onBedPatient'];
    updated = json['updated'];
    toBeUpdate = json['toBeUpdate'];
    hospName = json['hospName'];

    timestamp = json['timestamp'];
    message = json['message'];
    details = json['details'];
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['onBedPatient'] = this.onBedPatient;
    data['updated'] = this.updated;
    data['toBeUpdate'] = this.toBeUpdate;
    data['hospName'] = this.hospName;

    data['timestamp'] = this.timestamp;
    data['message'] = this.message;
    data['details'] = this.details;
    data['code'] = this.code;
    return data;
  }
}












