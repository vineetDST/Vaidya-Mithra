

class CommunicationAddressMandalListMain {
  final List<CommunicationAddressMandalLis>? getcommaddressmandallist;

  CommunicationAddressMandalListMain({
    this.getcommaddressmandallist,
  });

  factory CommunicationAddressMandalListMain.fromJson(
      List<dynamic> parsedJson) {
    List<CommunicationAddressMandalLis> getcommaddressmandallisttemp = [];
        
    getcommaddressmandallisttemp = parsedJson
        .map((i) => CommunicationAddressMandalLis.fromJson(i))
        .toList();

    return new CommunicationAddressMandalListMain(
        getcommaddressmandallist: getcommaddressmandallisttemp);
  }
}

class CommunicationAddressMandalLis {
  String? locId;
  String? locName;

  CommunicationAddressMandalLis({this.locId, this.locName});

  CommunicationAddressMandalLis.fromJson(Map<String, dynamic> json) {
    locId = json['locId'];
    locName = json['locName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['locId'] = this.locId;
    data['locName'] = this.locName;
    return data;
  }
}
