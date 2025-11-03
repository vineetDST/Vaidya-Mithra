
import 'package:ysr_mithra/models/getspecialities.dart';
class GetSpecialitiesMain {
  final List<GetSpecialities>? getspecialities;

  GetSpecialitiesMain({
    this.getspecialities,
  });



  factory GetSpecialitiesMain.fromJson(List<dynamic> parsedJson) {

    List<GetSpecialities> getspecialitiestemp = [];
    getspecialitiestemp = parsedJson.map((i)=>GetSpecialities.fromJson(i)).toList();

    return new GetSpecialitiesMain(
        getspecialities: getspecialitiestemp
    );
  }


}