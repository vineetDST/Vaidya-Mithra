



class AasaraAcUpdateDetailsDisplayMain {
  final List<AasaraAcUpdateDetailsDisplay>? getaasaraacupdatedetaildisplaylist;

  AasaraAcUpdateDetailsDisplayMain({
    this.getaasaraacupdatedetaildisplaylist,
  });



  factory AasaraAcUpdateDetailsDisplayMain.fromJson(List<dynamic> parsedJson) {

    List<AasaraAcUpdateDetailsDisplay>
     getaasaraacupdatedetaildisplaylisttemp = <AasaraAcUpdateDetailsDisplay>[];
    getaasaraacupdatedetaildisplaylisttemp = parsedJson.map((i)=>AasaraAcUpdateDetailsDisplay.fromJson(i)).toList();

    return new AasaraAcUpdateDetailsDisplayMain(
        getaasaraacupdatedetaildisplaylist: getaasaraacupdatedetaildisplaylisttemp
    );
  }


}







class AasaraAcUpdateDetailsDisplay {
  String? caseId;
  String? accStatus;
  String? patientName;
  String? hospName;
  String? cardNo;
  String? preAuthDate;
  String? dischargeintimationDate;
  String? accstatusCode;
  String? fatherOrHusband;

  AasaraAcUpdateDetailsDisplay(
      {this.caseId,
        this.accStatus,
        this.patientName,
        this.hospName,
        this.cardNo,
        this.preAuthDate,
        this.dischargeintimationDate,
        this.accstatusCode,
        this.fatherOrHusband});

  AasaraAcUpdateDetailsDisplay.fromJson(Map<String, dynamic> json) {
    caseId = json['caseId'];
    accStatus = json['accStatus'];
    patientName = json['patientName'];
    hospName = json['hospName'];
    cardNo = json['cardNo'];
    preAuthDate = json['preAuthDate'];
    dischargeintimationDate = json['dischargeintimationDate'];
    accstatusCode = json['accstatusCode'];
    fatherOrHusband = json['fatherOrHusband'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['caseId'] = this.caseId;
    data['accStatus'] = this.accStatus;
    data['patientName'] = this.patientName;
    data['hospName'] = this.hospName;
    data['cardNo'] = this.cardNo;
    data['preAuthDate'] = this.preAuthDate;
    data['dischargeintimationDate'] = this.dischargeintimationDate;
    data['accstatusCode'] = this.accstatusCode;
    data['fatherOrHusband'] = this.fatherOrHusband;
    return data;
  }
}





