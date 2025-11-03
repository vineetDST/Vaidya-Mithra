

class NetworkHospitalMithraContact {
  final List<NHospitalMithraContact>? getnetworkhospitalmithracontact;

  NetworkHospitalMithraContact({
    this.getnetworkhospitalmithracontact,
  });



  factory NetworkHospitalMithraContact.fromJson(List<dynamic> parsedJson) {

    List<NHospitalMithraContact> getnetworkhospitalmithracontacttemp = [];
    getnetworkhospitalmithracontacttemp = parsedJson.map((i)=>NHospitalMithraContact.fromJson(i)).toList();

    return new NetworkHospitalMithraContact(
        getnetworkhospitalmithracontact: getnetworkhospitalmithracontacttemp
    );
  }


}






class NHospitalMithraContact {
  String? mobileNo;
  String? name;

  NHospitalMithraContact({this.mobileNo, this.name});

  NHospitalMithraContact.fromJson(Map<String, dynamic> json) {
    mobileNo = json['mobileNo'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['mobileNo'] = this.mobileNo;
    data['name'] = this.name;
    return data;
  }
}