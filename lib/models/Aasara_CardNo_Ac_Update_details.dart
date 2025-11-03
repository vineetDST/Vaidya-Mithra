

class AasaraCardNoacUpdateDetailsMain {
  final List<AasaraCardNoacUpdateDetails>? getaasaraCardNoacupdatedetaillist;

  AasaraCardNoacUpdateDetailsMain({
    this.getaasaraCardNoacupdatedetaillist,
  });



  factory AasaraCardNoacUpdateDetailsMain.fromJson(List<dynamic> parsedJson) {

    List<AasaraCardNoacUpdateDetails> 
    getaasaraCardNoacupdatedetaillisttemp = <AasaraCardNoacUpdateDetails>[];
    getaasaraCardNoacupdatedetaillisttemp = parsedJson.map((i)=>AasaraCardNoacUpdateDetails.fromJson(i)).toList();

    return new AasaraCardNoacUpdateDetailsMain(
        getaasaraCardNoacupdatedetaillist: getaasaraCardNoacupdatedetaillisttemp
    );
  }


}







class AasaraCardNoacUpdateDetails {
  String? caseId;
  String? accStatus;
  String? patientName;
  String? hospName;
  String? cardNo;
  String? preAuthDate;
  String? dischargeintimationDate;
  String? accstatusCode;
  String? fatherOrHusband;

  AasaraCardNoacUpdateDetails(
      {this.caseId,
        this.accStatus,
        this.patientName,
        this.hospName,
        this.cardNo,
        this.preAuthDate,
        this.dischargeintimationDate,
        this.accstatusCode,
        this.fatherOrHusband});

  AasaraCardNoacUpdateDetails.fromJson(Map<String, dynamic> json) {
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





