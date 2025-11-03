


import 'package:ysr_mithra/models/gerreferralcarddetailfinalliat.dart';
import 'package:ysr_mithra/models/getcardfinallist.dart';

class ReferralCardDetailsMain {
  final List<GetReferralCardListFinal>? getreferralcarddetaillist;
  int? statusCode;

  ReferralCardDetailsMain({
    this.getreferralcarddetaillist,
    this.statusCode,
  });



  factory ReferralCardDetailsMain.fromJson(List<dynamic> parsedJson) {

    List<GetReferralCardListFinal> getreferralcarddetailslisttemp = [];
    getreferralcarddetailslisttemp = parsedJson.map((i)=>GetReferralCardListFinal.fromJson(i)).toList();

    return new ReferralCardDetailsMain(getreferralcarddetaillist: getreferralcarddetailslisttemp
    );
  }







  void setstatuscode(code) {
    this.statusCode = code;
  }

}