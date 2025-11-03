







class DistFeedDetailsMain {
  final List<DistFeedDetails>? getdischargefeedreslist;

  DistFeedDetailsMain({
    this.getdischargefeedreslist,
  });


  factory DistFeedDetailsMain.fromJson(
      List<dynamic> parsedJson) {
    List<DistFeedDetails> getdischargefeedreslisttemp = [];
    getdischargefeedreslisttemp = parsedJson.map((i) => DistFeedDetails.fromJson(i)).toList();

    return new DistFeedDetailsMain(
        getdischargefeedreslist: getdischargefeedreslisttemp
    );
  }


}










class DistFeedDetails {
  String? mandalName;
  String? admissionDate;
  String? dischargeDate;
  String? hospDistId;
  String? hospDistName;
  String? asaraCase;
  String? asaraStatus;
  String? mandalCode;
  String? caseId;
  String? patientId;
  String? patientName;
  String? hospName;
  String? hospId;
  String? status;
  String? asaraAmount;


  DistFeedDetails({this.mandalName , this.admissionDate, this.dischargeDate, this.hospDistId, this.hospDistName, this.asaraCase, this.asaraStatus,
    this.mandalCode, this.caseId, this.patientId, this.patientName, this.hospName, this.hospId, this.status, this.asaraAmount});

  DistFeedDetails.fromJson(Map<String, dynamic> json) {
    mandalName = json['mandalName'];
    admissionDate = json['admissionDate'];
    dischargeDate = json['dischargeDate'];
    hospDistId = json['hospDistId'];
    hospDistName = json['hospDistName'];
    asaraCase = json['asaraCase'];
    asaraStatus = json['asaraStatus'];
    mandalCode = json['mandalCode'];
    caseId = json['caseId'];
    patientId = json['patientId'];
    patientName = json['patientName'];
    hospName = json['hospName'];
    hospId = json['hospId'];
    status = json['status'];
    asaraAmount = json['asaraAmount'];

  }


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['mandalName'] = this.mandalName;
    data['admissionDate'] = this.admissionDate;
    data['dischargeDate'] = this.dischargeDate;
    data['hospDistId'] = this.hospDistId;
    data['hospDistName'] = this.hospDistName;
    data['asaraCase'] = this.asaraCase;
    data['asaraStatus'] = this.asaraStatus;
    data['mandalCode'] = this.mandalCode;
    data['caseId'] = this.caseId;
    data['patientId'] = this.patientId;
    data['patientName'] = this.patientName;
    data['hospName'] = this.hospName;
    data['hospId'] = this.hospId;
    data['status'] = this.status;
    data['asaraAmount'] = this.asaraAmount;

    return data;
  }
}





