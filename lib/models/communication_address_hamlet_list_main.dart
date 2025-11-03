


import 'package:ysr_mithra/models/card_address_mandal_list.dart';
import 'package:ysr_mithra/models/getdistricts.dart';


class CommuAddressHamletsListMain {
  final List<CommuAddressHamletsList>? getcommaddresshamletslist;

  CommuAddressHamletsListMain({
    this.getcommaddresshamletslist,
  });



  factory CommuAddressHamletsListMain.fromJson(List<dynamic> parsedJson) {

    List<CommuAddressHamletsList> getcommaddresshamletslisttemp = [];
    getcommaddresshamletslisttemp = parsedJson.map((i)=>CommuAddressHamletsList.fromJson(i)).toList();

    return new CommuAddressHamletsListMain(getcommaddresshamletslist: getcommaddresshamletslisttemp
    );
  }


}



class CommuAddressHamletsList {
  String? locId;
  String? locName;

  CommuAddressHamletsList({this.locId, this.locName});

  CommuAddressHamletsList.fromJson(Map<String, dynamic> json) {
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