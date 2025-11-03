class CEONWHDistrictListMain {
  final List<CEONWHDistrictList>? getceonwhdistricts;

  CEONWHDistrictListMain({
    this.getceonwhdistricts,
  });

  factory CEONWHDistrictListMain.fromJson(List<dynamic> parsedJson) {
    List<CEONWHDistrictList> getceonwhdistrictstemp = [];
        
    getceonwhdistrictstemp =
        parsedJson.map((i) => CEONWHDistrictList.fromJson(i)).toList();

    return new CEONWHDistrictListMain(
        getceonwhdistricts: getceonwhdistrictstemp);
  }
}

class CEONWHDistrictList {
  String? state;
  String? distName;
  String? distId;

  CEONWHDistrictList({this.state, this.distName, this.distId});

  CEONWHDistrictList.fromJson(Map<String, dynamic> json) {
    state = json['state'];
    distName = json['distName'];
    distId = json['distId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['state'] = this.state;
    data['distName'] = this.distName;
    data['distId'] = this.distId;
    return data;
  }
}
