

class AasaraAcUpdateGetIFSCDetailsMain {
  final List<AasaraAcUpdateGetIFSCDetails>? getaasaraAcGetIFSCdetaillist;

  AasaraAcUpdateGetIFSCDetailsMain({
    this.getaasaraAcGetIFSCdetaillist,
  });


  factory AasaraAcUpdateGetIFSCDetailsMain.fromJson(
      List<dynamic> parsedJson) {
    List<AasaraAcUpdateGetIFSCDetails> 
    getaasaraAcGetIFSCdetaillisttemp = <AasaraAcUpdateGetIFSCDetails>[];
    getaasaraAcGetIFSCdetaillisttemp = parsedJson.map((i) => AasaraAcUpdateGetIFSCDetails.fromJson(i)).toList();

    return new AasaraAcUpdateGetIFSCDetailsMain(
        getaasaraAcGetIFSCdetaillist: getaasaraAcGetIFSCdetaillisttemp
    );
  }


}










class AasaraAcUpdateGetIFSCDetails {
  String? branchName;
  String? ifscCode;
  String? bankName;
  String? bankId;

  AasaraAcUpdateGetIFSCDetails({this.branchName, this.ifscCode, this.bankName, this.bankId});

  AasaraAcUpdateGetIFSCDetails.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName'];
    ifscCode = json['ifscCode'];
    bankName = json['bankName'];
    bankId = json['bankId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchName'] = this.branchName;
    data['ifscCode'] = this.ifscCode;
    data['bankName'] = this.bankName;
    data['bankId'] = this.bankId;
    return data;
  }
}





