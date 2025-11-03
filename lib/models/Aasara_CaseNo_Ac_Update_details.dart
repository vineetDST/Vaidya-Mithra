



class AasaraCaseNumberacUpdateDetailsMain {
  final List<AasaraCaseNumberacUpdateDetails>? geaasaraCaseNoacupdatedetaillist;

  AasaraCaseNumberacUpdateDetailsMain({
    this.geaasaraCaseNoacupdatedetaillist,
  });



  factory AasaraCaseNumberacUpdateDetailsMain.fromJson(List<dynamic> parsedJson) {

    List<AasaraCaseNumberacUpdateDetails> 
    geaasaraCaseNoacupdatedetaillisttemp = <AasaraCaseNumberacUpdateDetails>[];
    geaasaraCaseNoacupdatedetaillisttemp = parsedJson.map((i)=>AasaraCaseNumberacUpdateDetails.fromJson(i)).toList();

    return new AasaraCaseNumberacUpdateDetailsMain(
        geaasaraCaseNoacupdatedetaillist: geaasaraCaseNoacupdatedetaillisttemp
    );
  }


}







class AasaraCaseNumberacUpdateDetails {
  String? caseId;
  String? accStatus;
  String? patientName;
  String? hospName;
  String? cardNo;
  String? preAuthDate;
  String? dischargeintimationDate;
  String? accstatusCode;
  String? fatherOrHusband;

  AasaraCaseNumberacUpdateDetails(
      {this.caseId,
        this.accStatus,
        this.patientName,
        this.hospName,
        this.cardNo,
        this.preAuthDate,
        this.dischargeintimationDate,
        this.accstatusCode,
        this.fatherOrHusband});

  AasaraCaseNumberacUpdateDetails.fromJson(Map<String, dynamic> json) {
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





