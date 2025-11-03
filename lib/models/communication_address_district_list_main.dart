

class CommunicationAddressDistrictListMain {
  final List<CommunicationAddressDistrictList>? getcommaddressdistrictlist;

  CommunicationAddressDistrictListMain({
    this.getcommaddressdistrictlist,
  });

  factory CommunicationAddressDistrictListMain.fromJson(
      List<dynamic> parsedJson) {
    List<CommunicationAddressDistrictList> getcommaddressdistrictlisttemp = [];
        
    getcommaddressdistrictlisttemp = parsedJson
        .map((i) => CommunicationAddressDistrictList.fromJson(i))
        .toList();

    return new CommunicationAddressDistrictListMain(
        getcommaddressdistrictlist: getcommaddressdistrictlisttemp);
  }
}

class CommunicationAddressDistrictList {
  String? locId;
  String? locName;

  CommunicationAddressDistrictList({this.locId, this.locName});

  CommunicationAddressDistrictList.fromJson(Map<String, dynamic> json) {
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
