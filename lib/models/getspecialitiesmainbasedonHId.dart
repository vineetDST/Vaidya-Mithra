
import 'package:ysr_mithra/models/getdistricts.dart';
import 'package:ysr_mithra/models/getmithradetails.dart';
import 'package:ysr_mithra/models/getspecialities.dart';
import 'package:ysr_mithra/models/getspecialitiesbasedonHId.dart';
class GetSpecialitiesMainBasedonHId {
  final List<GetSpecialitiesBasedonHId>? getspecialitiesbasedonhid;

  GetSpecialitiesMainBasedonHId({
    this.getspecialitiesbasedonhid,
  });



  factory GetSpecialitiesMainBasedonHId.fromJson(List<dynamic> parsedJson) {

    List<GetSpecialitiesBasedonHId> getspecialitiesbasedonhidtemp = [];
    getspecialitiesbasedonhidtemp = parsedJson.map((i)=>GetSpecialitiesBasedonHId.fromJson(i)).toList();

    return new GetSpecialitiesMainBasedonHId(
        getspecialitiesbasedonhid: getspecialitiesbasedonhidtemp
    );
  }


}