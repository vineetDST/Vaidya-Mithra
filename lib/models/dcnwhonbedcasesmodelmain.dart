class DCNWHonbedCasesListMain {
  final List<DCNWHonbedCasesList>? getdcnwhonbedcaseslist;

  DCNWHonbedCasesListMain({
    this.getdcnwhonbedcaseslist,
  });

  factory DCNWHonbedCasesListMain.fromJson(List<dynamic> parsedJson) {
    List<DCNWHonbedCasesList> getdcnwhonbedcaseslisttemp = [];
         
    getdcnwhonbedcaseslisttemp =
        parsedJson.map((i) => DCNWHonbedCasesList.fromJson(i)).toList();

    return new DCNWHonbedCasesListMain(
        getdcnwhonbedcaseslist: getdcnwhonbedcaseslisttemp);
  }
}

class DCNWHonbedCasesList {
  String? onBedNwhCount; // To Be Visisited
  String? submitCasesCount; // Visited
  String? districtId;
  String? districtName;
  String? onBedCasesCount; // To Be Visisited For OnBed Cases
  String? patAvailable;
  String? submitHospCount;
  String? patNotAvailable;

  DCNWHonbedCasesList(
      {this.onBedNwhCount,
      this.submitCasesCount,
      this.districtId,
      this.districtName,
      this.onBedCasesCount,
      this.patAvailable,
      this.submitHospCount,
      this.patNotAvailable});

  DCNWHonbedCasesList.fromJson(Map<String, dynamic> json) {
    onBedNwhCount = json['onBedNwhCount'];
    submitCasesCount = json['submitCasesCount'];
    districtId = json['districtId'];
    districtName = json['districtName'];
    onBedCasesCount = json['onBedCasesCount'];
    patAvailable = json['patAvailable'];
    submitHospCount = json['submitHospCount'];
    patNotAvailable = json['patNotAvailable'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['onBedNwhCount'] = this.onBedNwhCount;
    data['submitCasesCount'] = this.submitCasesCount;
    data['districtId'] = this.districtId;
    data['districtName'] = this.districtName;
    data['onBedCasesCount'] = this.onBedCasesCount;
    data['patAvailable'] = this.patAvailable;
    data['submitHospCount'] = this.submitHospCount;
    data['patNotAvailable'] = this.patNotAvailable;
    return data;
  }
}
