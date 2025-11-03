import 'dart:async';
import 'package:ysr_mithra/models/getspecialities.dart';
import 'package:ysr_mithra/models/getspecialitiesmain.dart';
import 'package:ysr_mithra/services/api_service.dart';

class SpecialitiesBLoC {

  APIService apiService = new APIService();

  Stream<GetSpecialitiesMain> get specialitiesList async* {
    yield await apiService.getSpecialitylist();
  }

  final StreamController<GetSpecialitiesMain> _userSpecialities = StreamController<GetSpecialitiesMain>();

  Stream<GetSpecialitiesMain> get userSpecialities => _userSpecialities.stream;

  SpecialitiesBLoC() {
    specialitiesList.listen((GetSpecialitiesMain) => _userSpecialities.add(GetSpecialitiesMain));
  }
}
