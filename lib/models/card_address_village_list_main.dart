

class CardAddressVillageListMain {
  final List<CardAddressVillageList>? getcardaddressvillagelist;

  CardAddressVillageListMain({
    this.getcardaddressvillagelist,
  });

  factory CardAddressVillageListMain.fromJson(List<dynamic> parsedJson) {
    List<CardAddressVillageList> getcardaddressvillagelisttemp = [];
         
    getcardaddressvillagelisttemp =
        parsedJson.map((i) => CardAddressVillageList.fromJson(i)).toList();

    return new CardAddressVillageListMain(
        getcardaddressvillagelist: getcardaddressvillagelisttemp);
  }
}

class CardAddressVillageList {
  String? locId;
  String? locName;

  CardAddressVillageList({this.locId, this.locName});

  CardAddressVillageList.fromJson(Map<String, dynamic> json) {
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
