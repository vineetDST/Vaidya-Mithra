



class ReferralTreatmentListMain {
  final List<ReferralTreatmentList>? getreferraltreatmentlist;

  ReferralTreatmentListMain({
    this.getreferraltreatmentlist,
  });



  factory ReferralTreatmentListMain.fromJson(List<dynamic> parsedJson) {

    List<ReferralTreatmentList> getreferraltreatmentlisttemp = [];
    getreferraltreatmentlisttemp = parsedJson.map((i)=>ReferralTreatmentList.fromJson(i)).toList();

    return new ReferralTreatmentListMain(
        getreferraltreatmentlist: getreferraltreatmentlisttemp
    );
  }


}




class ReferralTreatmentList {
  String? name;
  String? id;

  ReferralTreatmentList({this.name, this.id});

  ReferralTreatmentList.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['id'] = this.id;
    return data;
  }
}