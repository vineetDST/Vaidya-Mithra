







class ReferredCaseListMain {
  final List<ReferredCaseList>? getreferredcaselist;

  ReferredCaseListMain({
    this.getreferredcaselist,
  });


  factory ReferredCaseListMain.fromJson(
      List<dynamic> parsedJson) {
    List<ReferredCaseList> getreferredcaselisttemp = [];
    getreferredcaselisttemp = parsedJson.map((i) => ReferredCaseList.fromJson(i)).toList();

    return new ReferredCaseListMain(
        getreferredcaselist: getreferredcaselisttemp
    );
  }


}










class ReferredCaseList {
  String? referredDate;
  String? caseId;
  String? patientId;
  String? patientName;
  String? caseNo;
  String? caseStatus;
  String? uhidNo;

  ReferredCaseList({this.referredDate, this.caseId, this.patientId, this.patientName, this.caseNo, this.caseStatus, this.uhidNo});

  ReferredCaseList.fromJson(Map<String, dynamic> json) {
    referredDate = json['referredDate'];
    caseId = json['caseId'];
    patientId = json['patientId'];
    patientName = json['patientName'];
    caseNo = json['caseNo'];
    caseStatus = json['caseStatus'];
    uhidNo = json['uhidNo'];
  }


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['referredDate'] = this.referredDate;
    data['caseId'] = this.caseId;
    data['patientId'] = this.patientId;
    data['patientName'] = this.patientName;
    data['caseNo'] = this.caseNo;
    data['caseStatus'] = this.caseStatus;
    data['uhidNo'] = this.uhidNo;
    return data;
  }
}





