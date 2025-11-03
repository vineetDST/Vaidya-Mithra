







class AasarabankbranchFromIfscMain {
  final List<AasarabankbranchFromIfsc>? getbankbranchfromifsclist;

  AasarabankbranchFromIfscMain({
    this.getbankbranchfromifsclist,
  });


  factory AasarabankbranchFromIfscMain.fromJson(
      List<dynamic> parsedJson) {
    List<AasarabankbranchFromIfsc> 
    getbankbranchfromifsclisttemp = <AasarabankbranchFromIfsc>[];
    getbankbranchfromifsclisttemp = parsedJson.map((i) => AasarabankbranchFromIfsc.fromJson(i)).toList();

    return new AasarabankbranchFromIfscMain(
        getbankbranchfromifsclist: getbankbranchfromifsclisttemp
    );
  }


}










class AasarabankbranchFromIfsc {
  String? branchName;
  String? ifscCode;
  String? bankName;
  String? bankId;

  AasarabankbranchFromIfsc({this.branchName, this.ifscCode, this.bankName, this.bankId});

  AasarabankbranchFromIfsc.fromJson(Map<String, dynamic> json) {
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





