

import 'package:ysr_mithra/models/gethospitals.dart';

class GetHospitalsMainFromDistrict {
  final List<GetHospitalsFromDistrict>? gethospitals;

  GetHospitalsMainFromDistrict({
    this.gethospitals,
  });



  factory GetHospitalsMainFromDistrict.fromJson(List<dynamic> parsedJson) {

    List<GetHospitalsFromDistrict> gethospitalstemp = [];
    gethospitalstemp = parsedJson.map((i)=>GetHospitalsFromDistrict.fromJson(i)).toList();

    return new GetHospitalsMainFromDistrict(
        gethospitals: gethospitalstemp
    );
  }


}