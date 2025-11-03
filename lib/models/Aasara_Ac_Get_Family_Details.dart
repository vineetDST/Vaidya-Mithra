




class AasaraAcUpdateGetFamilyDetailsMain {
  final List<AasaraAcUpdateGetFamilyDetails>? getaasaraAcGetFamilyupdatedetaillist;

  AasaraAcUpdateGetFamilyDetailsMain({
    this.getaasaraAcGetFamilyupdatedetaillist,
  });


  factory AasaraAcUpdateGetFamilyDetailsMain.fromJson(
      List<dynamic> parsedJson) {
    List<AasaraAcUpdateGetFamilyDetails> 
    getaasaraAcGetFamilyupdatedetaillisttemp = <AasaraAcUpdateGetFamilyDetails>[];


    getaasaraAcGetFamilyupdatedetaillisttemp =
        parsedJson.map((i) => AasaraAcUpdateGetFamilyDetails.fromJson(i))
            .toList();

    return new AasaraAcUpdateGetFamilyDetailsMain(
        getaasaraAcGetFamilyupdatedetaillist: getaasaraAcGetFamilyupdatedetaillisttemp
    );
  }


}




  class AasaraAcUpdateGetFamilyDetails {
  String? cardNo;
  String? slNo;
  String? memberName;

  AasaraAcUpdateGetFamilyDetails({this.cardNo, this.slNo, this.memberName});

  AasaraAcUpdateGetFamilyDetails.fromJson(Map<String, dynamic> json) {
  cardNo = json['cardNo'];
  slNo = json['slNo'];
  memberName = json['memberName'];
  }

  Map<String, dynamic> toJson() {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['cardNo'] = this.cardNo;
  data['slNo'] = this.slNo;
  data['memberName'] = this.memberName;
  return data;
  }
  }




