


class CommAddressVillageListMain {
  final List<CommAddressVillageList>? getcommaddressvillagelist;

  CommAddressVillageListMain({
    this.getcommaddressvillagelist,
  });

  factory CommAddressVillageListMain.fromJson(List<dynamic> parsedJson) {
    List<CommAddressVillageList> getcommaddressvillagelisttemp = [];
    
    getcommaddressvillagelisttemp =
        parsedJson.map((i) => CommAddressVillageList.fromJson(i)).toList();

    return new CommAddressVillageListMain(
        getcommaddressvillagelist: getcommaddressvillagelisttemp);
  }
}

class CommAddressVillageList {
  String? locId;
  String? locName;

  CommAddressVillageList({this.locId, this.locName});

  CommAddressVillageList.fromJson(Map<String, dynamic> json) {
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
