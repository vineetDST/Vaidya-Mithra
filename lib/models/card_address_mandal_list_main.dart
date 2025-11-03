
import 'package:ysr_mithra/models/card_address_mandal_list.dart';
import 'package:ysr_mithra/models/getdistricts.dart';


class CardAddressMandalListMain {
  final List<CardAddressMandalList>? getcardaddressmandallist;

  CardAddressMandalListMain({
    this.getcardaddressmandallist,
  });



  factory CardAddressMandalListMain.fromJson(List<dynamic> parsedJson) {

    List<CardAddressMandalList> 
    getcardaddressmandallisttemp = <CardAddressMandalList>[];
    getcardaddressmandallisttemp = parsedJson.map((i)=>CardAddressMandalList.fromJson(i)).toList();

    return new CardAddressMandalListMain(getcardaddressmandallist: getcardaddressmandallisttemp
    );
  }


}