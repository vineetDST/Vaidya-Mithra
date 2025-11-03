

class AasaraUHIDacUpdateDetailsMain {
  final List<AasaraUHIDacUpdateDetails>? geaasarauhidacupdatedetaillist;

  AasaraUHIDacUpdateDetailsMain({
    this.geaasarauhidacupdatedetaillist,
  });



  factory AasaraUHIDacUpdateDetailsMain.fromJson(List<dynamic> parsedJson) {

    List<AasaraUHIDacUpdateDetails> 
    geaasarauhidacupdatedetaillisttemp = <AasaraUHIDacUpdateDetails>[];
    geaasarauhidacupdatedetaillisttemp = parsedJson.map((i)=>AasaraUHIDacUpdateDetails.fromJson(i)).toList();

    return new AasaraUHIDacUpdateDetailsMain(
        geaasarauhidacupdatedetaillist: geaasarauhidacupdatedetaillisttemp
    );
  }


}







class AasaraUHIDacUpdateDetails {
  String? caseId;
  String? accStatus;
  String? patientName;
  String? hospName;
  String? cardNo;
  String? preAuthDate;
  String? dischargeintimationDate;
  String? accstatusCode;
  String? fatherOrHusband;

  AasaraUHIDacUpdateDetails(
      {this.caseId,
        this.accStatus,
        this.patientName,
        this.hospName,
        this.cardNo,
        this.preAuthDate,
        this.dischargeintimationDate,
        this.accstatusCode,
        this.fatherOrHusband});

  AasaraUHIDacUpdateDetails.fromJson(Map<String, dynamic> json) {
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





