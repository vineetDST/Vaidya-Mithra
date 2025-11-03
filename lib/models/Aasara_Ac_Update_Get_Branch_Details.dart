




class AasaraAcUpdateGetBranchDetailsMain {
  final List<AasaraAcUpdateGetBranchDetails>? getaasaraAcGetBranchdetaillist;

  AasaraAcUpdateGetBranchDetailsMain({
    this.getaasaraAcGetBranchdetaillist,
  });


  factory AasaraAcUpdateGetBranchDetailsMain.fromJson(
      List<dynamic> parsedJson) {
    List<AasaraAcUpdateGetBranchDetails> 
    getaasaraAcGetBranchdetaillisttemp = <AasaraAcUpdateGetBranchDetails>[];
    getaasaraAcGetBranchdetaillisttemp = parsedJson.map((i) => AasaraAcUpdateGetBranchDetails.fromJson(i)).toList();

    return new AasaraAcUpdateGetBranchDetailsMain(
        getaasaraAcGetBranchdetaillist: getaasaraAcGetBranchdetaillisttemp
    );
  }


}










class AasaraAcUpdateGetBranchDetails {
  String? branchName;
  String? ifscCode;
  String? bankName;
  String? bankId;

  AasaraAcUpdateGetBranchDetails({this.branchName, this.ifscCode, this.bankName, this.bankId});

  AasaraAcUpdateGetBranchDetails.fromJson(Map<String, dynamic> json) {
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





