

class AasaraAcUpdateGetBankDetailsMain {
  final List<AasaraAcUpdateGetBankDetails>? getaasaraAcGetBankdetaillist;

  AasaraAcUpdateGetBankDetailsMain({
    this.getaasaraAcGetBankdetaillist,
  });


  factory AasaraAcUpdateGetBankDetailsMain.fromJson(
      List<dynamic> parsedJson) {
    List<AasaraAcUpdateGetBankDetails>
    getaasaraAcGetBankdetaillisttemp = <AasaraAcUpdateGetBankDetails>[];
    getaasaraAcGetBankdetaillisttemp = parsedJson.map((i) => AasaraAcUpdateGetBankDetails.fromJson(i)).toList();

    return new AasaraAcUpdateGetBankDetailsMain(
        getaasaraAcGetBankdetaillist: getaasaraAcGetBankdetaillisttemp
    );
  }


}










class AasaraAcUpdateGetBankDetails {
  String? branchName;
  String? ifscCode;
  String? bankName;
  String? bankId;

  AasaraAcUpdateGetBankDetails({this.branchName, this.ifscCode, this.bankName, this.bankId});

  AasaraAcUpdateGetBankDetails.fromJson(Map<String, dynamic> json) {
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





