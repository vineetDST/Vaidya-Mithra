


import 'package:ysr_mithra/models/card_address_mandal_list.dart';
import 'package:ysr_mithra/models/getdistricts.dart';


class CardAddressHamletsListMain {
  final List<CardAddressHamletsList>? getcardaddresshamletslist;

  CardAddressHamletsListMain({
    this.getcardaddresshamletslist,
  });



  factory CardAddressHamletsListMain.fromJson(List<dynamic> parsedJson) {

    List<CardAddressHamletsList> 
    getcardaddresshamletslisttemp = <CardAddressHamletsList>[];
    getcardaddresshamletslisttemp = parsedJson.map((i)=>CardAddressHamletsList.fromJson(i)).toList();

    return new CardAddressHamletsListMain(getcardaddresshamletslist: getcardaddresshamletslisttemp
    );
  }


}



class CardAddressHamletsList {
  String? locId;
  String? locName;

  CardAddressHamletsList({this.locId, this.locName});

  CardAddressHamletsList.fromJson(Map<String, dynamic> json) {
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