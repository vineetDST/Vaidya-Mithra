

class GetHospitalsFromDistrict {
  String? district;
  String? hospName;
  String? hospId;
  String? city;
  String? mitraPhone1;
  String? mitraPhone2;
  String? mitraPhone3;
  String? specialityId;
  String? specialityName;
  String? longtitude;
  String? lattitude;
  String? mitraName;
  String? hospContactNo;
  String? hospContactPerson;

  GetHospitalsFromDistrict(
      {this.district,
        this.hospName,
        this.hospId,
        this.city,
        this.mitraPhone1,
        this.mitraPhone2,
        this.mitraPhone3,
        this.specialityId,
        this.specialityName,
        this.longtitude,
        this.lattitude,
        this.mitraName,
        this.hospContactNo,
        this.hospContactPerson});

  GetHospitalsFromDistrict.fromJson(Map<String, dynamic> json) {
    district = json['district'];
    hospName = json['hospName'];
    hospId = json['hospId'];
    city = json['city'];
    mitraPhone1 = json['mitraPhone1'];
    mitraPhone2 = json['mitraPhone2'];
    mitraPhone3 = json['mitraPhone3'];
    specialityId = json['specialityId'];
    specialityName = json['specialityName'];
    longtitude = json['longtitude'];
    lattitude = json['lattitude'];
    mitraName = json['mitraName'];
    hospContactNo = json['hospContactNo'];
    hospContactPerson = json['hospContactPerson'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['district'] = this.district;
    data['hospName'] = this.hospName;
    data['hospId'] = this.hospId;
    data['city'] = this.city;
    data['mitraPhone1'] = this.mitraPhone1;
    data['mitraPhone2'] = this.mitraPhone2;
    data['mitraPhone3'] = this.mitraPhone3;
    data['specialityId'] = this.specialityId;
    data['specialityName'] = this.specialityName;
    data['longtitude'] = this.longtitude;
    data['lattitude'] = this.lattitude;
    data['mitraName'] = this.mitraName;
    data['hospContactNo'] = this.hospContactNo;
    data['hospContactPerson'] = this.hospContactPerson;
    return data;
  }
}