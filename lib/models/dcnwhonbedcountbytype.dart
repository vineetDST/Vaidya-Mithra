class DCNWHonbedcountbytypeMain {
  final List<DCNWHonbedcountbytype>? getnehcountbytype;

  DCNWHonbedcountbytypeMain({
    this.getnehcountbytype,
  });

  factory DCNWHonbedcountbytypeMain.fromJson(List<dynamic> parsedJson) {
    List<DCNWHonbedcountbytype> getnehcountbytypetemp = [];
         
    getnehcountbytypetemp =
        parsedJson.map((i) => DCNWHonbedcountbytype.fromJson(i)).toList();

    return new DCNWHonbedcountbytypeMain(
        getnehcountbytype: getnehcountbytypetemp);
  }
}

class DCNWHonbedcountbytype {
  String? hospId;
  String? hospName;
  String? hospType;
  String? distId;
  String? distName;
  String? onBedCasesCount; // To Be Visisited For OnBed Cases
  String? submitCasesCount; // Verified
  String? onBedNwhCount; // To Be Visisited
  String? patAvailable;
  String? submitHospCount;
  String? patNotAvailable;

  DCNWHonbedcountbytype(
      {this.hospId,
      this.hospName,
      this.hospType,
      this.distId,
      this.distName,
      this.onBedCasesCount,
      this.submitCasesCount,
      this.onBedNwhCount,
      this.patAvailable,
        this.submitHospCount,
      this.patNotAvailable});

  DCNWHonbedcountbytype.fromJson(Map<String, dynamic> json) {
    hospId = json['hospId'];
    hospName = json['hospName'];
    hospType = json['hospType'];
    distId = json['distId'];
    distName = json['distName'];
    onBedCasesCount = json['onBedCasesCount'];
    submitCasesCount = json['submitCasesCount'];
    onBedNwhCount = json['onBedNwhCount'];
    patAvailable = json['patAvailable'];
    submitHospCount = json['submitHospCount'];
    patNotAvailable = json['patNotAvailable'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['hospId'] = this.hospId;
    data['hospName'] = this.hospName;
    data['hospType'] = this.hospType;
    data['distId'] = this.distId;
    data['distName'] = this.distName;
    data['onBedCasesCount'] = this.onBedCasesCount;
    data['submitCasesCount'] = this.submitCasesCount;
    data['onBedNwhCount'] = this.onBedNwhCount;
    data['patAvailable'] = this.patAvailable;
    data['submitHospCount'] = this.submitHospCount;
    data['patNotAvailable'] = this.patNotAvailable;
    return data;
  }
}
