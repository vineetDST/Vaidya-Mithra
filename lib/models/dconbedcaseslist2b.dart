class DCNWHCaseslist2BMain {
  final List<DCNWHCaseslist2B>? getdcnwhcases2b;

  DCNWHCaseslist2BMain({
    this.getdcnwhcases2b,
  });

  factory DCNWHCaseslist2BMain.fromJson(List<dynamic> parsedJson) {
    List<DCNWHCaseslist2B> getdcnwhcases2btemp = [];
    getdcnwhcases2btemp =
        parsedJson.map((i) => DCNWHCaseslist2B.fromJson(i)).toList();

    return new DCNWHCaseslist2BMain(getdcnwhcases2b: getdcnwhcases2btemp);
  }
}

class DCNWHCaseslist2B {
  String? onBedCasesCount;
  String? caseStatusId;
  String? caseStatusName;

  DCNWHCaseslist2B(
      {this.onBedCasesCount, this.caseStatusId, this.caseStatusName});

  DCNWHCaseslist2B.fromJson(Map<String, dynamic> json) {
    onBedCasesCount = json['onBedCasesCount'];
    caseStatusId = json['caseStatusId'];
    caseStatusName = json['caseStatusName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['onBedCasesCount'] = this.onBedCasesCount;
    data['caseStatusId'] = this.caseStatusId;
    data['caseStatusName'] = this.caseStatusName;
    return data;
  }
}
