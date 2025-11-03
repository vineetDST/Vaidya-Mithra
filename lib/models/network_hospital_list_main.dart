


import 'package:ysr_mithra/models/getcardfinallist.dart';

class NetworkHospitalListMain {
  final List<NetworkHospitalList>? getnetworkhospitallist;

  NetworkHospitalListMain({
    this.getnetworkhospitallist,
  });



  factory NetworkHospitalListMain.fromJson(List<dynamic> parsedJson) {

    List<NetworkHospitalList> getnetworkhospitallisttemp = [];
    getnetworkhospitallisttemp = parsedJson.map((i)=>NetworkHospitalList.fromJson(i)).toList();

    return new NetworkHospitalListMain(
        getnetworkhospitallist: getnetworkhospitallisttemp
    );
  }


}









class NetworkHospitalList {
  String? hospId;
  String? hospName;

  NetworkHospitalList({this.hospId, this.hospName});

  NetworkHospitalList.fromJson(Map<String, dynamic> json) {
    hospId = json['hospId'];
    hospName = json['hospName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['hospId'] = this.hospId;
    data['hospName'] = this.hospName;
    return data;
  }
}