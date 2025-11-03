
import 'package:ysr_mithra/models/getmithradetails.dart';
class GetMithraDetailsMain {
  final List<GetMithraDetails>? getmithradetails;

  GetMithraDetailsMain({
    this.getmithradetails,
  });



  factory GetMithraDetailsMain.fromJson(List<dynamic> parsedJson) {

    List<GetMithraDetails> getmithradetailsmaininst = [];
    getmithradetailsmaininst = parsedJson.map((i)=>GetMithraDetails.fromJson(i)).toList();

    return new GetMithraDetailsMain(
        getmithradetails: getmithradetailsmaininst
    );
  }


}