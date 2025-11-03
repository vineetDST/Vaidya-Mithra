

class ReferralCardDetailModel {
  String? maritialStatusName;
  String? caste;
  String? occupation;
  String? gender;
  String? dateOfBirth;
  String? familyHeadName;
  String? maritialStatus;
  String? relationCode;
  String? occupationCode;
  String? houseNo;
  String? street;
  String? villageName;
  String? hamletName;
  String? refId;
  String? refDate;
  String? casteName;
  String? age;
  String? householdcardno;
  String? relationName;
  String? districtCode;
  String? hamletCode;
  String? mandalCode;
  String? pinCode;
  String? villageCode;
  String? districtName;
  String? mobileNo;
  String? slNo;
  String? mandalName;
  String? name;
  String? timestamp;
  String? message;
  String? details;
  int? code;
  int? statusCode;

  ReferralCardDetailModel(
      {this.caste,
        this.occupation,
        this.gender,
        this.dateOfBirth,
        this.familyHeadName,
        this.maritialStatus,
        this.relationCode,
        this.occupationCode,
        this.maritialStatusName,
        this.houseNo,
        this.street,
        this.villageName,
        this.hamletName,
        this.refId,
        this.refDate,
        this.casteName,
        this.age,
        this.householdcardno,
        this.relationName,
        this.districtCode,
        this.hamletCode,
        this.mandalCode,
        this.pinCode,
        this.villageCode,
        this.districtName,
        this.mobileNo,
        this.slNo,
        this.mandalName,
        this.name,
        this.timestamp,
        this.message,
        this.details,
        this.code,
        this.statusCode});


  ReferralCardDetailModel.fromJson(Map<String, dynamic> json) {
    caste = json['caste'];
    occupation = json['occupation'];
    gender = json['gender'];
    dateOfBirth = json['dateOfBirth'];
    familyHeadName = json['familyHeadName'];
    maritialStatus = json['maritialStatus'];
    relationCode = json['relationCode'];
    occupationCode = json['occupationCode'];
    maritialStatusName = json['maritialStatusName'];
    houseNo = json['houseNo'];
    street = json['street'];
    villageName = json['villageName'];
    hamletName = json['hamletName'];
    refId = json['refId'];
    refDate = json['refDate'];
    casteName = json['casteName'];
    age = json['age'];
    householdcardno = json['householdcardno'];
    relationName = json['relationName'];
    districtCode = json['districtCode'];
    hamletCode = json['hamletCode'];
    mandalCode = json['mandalCode'];
    pinCode = json['pinCode'];
    villageCode = json['villageCode'];
    districtName = json['districtName'];
    mobileNo = json['mobileNo'];
    slNo = json['slNo'];
    mandalName = json['mandalName'];
    name = json['name'];
    timestamp = json['timestamp'];
    message = json['message'];
    details = json['details'];
    code = json['code'];
    statusCode = json['statusCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['caste'] = this.caste;
    data['occupation'] = this.occupation;
    data['gender'] = this.gender;
    data['dateOfBirth'] = this.dateOfBirth;
    data['familyHeadName'] = this.familyHeadName;
    data['maritialStatus'] = this.maritialStatus;
    data['relationCode'] = this.relationCode;
    data['occupationCode'] = this.occupationCode;
    data['maritialStatusName'] = this.maritialStatusName;
    data['houseNo'] = this.houseNo;
    data['street'] = this.street;
    data['villageName'] = this.villageName;
    data['hamletName'] = this.hamletName;
    data['refId'] = this.refId;
    data['refDate'] = this.refDate;
    data['casteName'] = this.casteName;
    data['age'] = this.age;
    data['householdcardno'] = this.householdcardno;
    data['relationName'] = this.relationName;
    data['districtCode'] = this.districtCode;
    data['hamletCode'] = this.hamletCode;
    data['mandalCode'] = this.mandalCode;
    data['pinCode'] = this.pinCode;
    data['villageCode'] = this.villageCode;
    data['districtName'] = this.districtName;
    data['mobileNo'] = this.mobileNo;
    data['slNo'] = this.slNo;
    data['mandalName'] = this.mandalName;
    data['name'] = this.name;
    data['timestamp'] = this.timestamp;
    data['message'] = this.message;
    data['details'] = this.details;
    data['code'] = this.code;
    data['statusCode'] = this.statusCode;
    return data;
  }


  void setname(name) {
    this.name = name;
  }


  void setstatuscode(code) {
    this.statusCode = code;
  }



}