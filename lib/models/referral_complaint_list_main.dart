


class ReferralComplaintListMain {
  final List<ReferralComplaintList>? getreferralcomplaintlist;

  ReferralComplaintListMain({
    this.getreferralcomplaintlist,
  });



  factory ReferralComplaintListMain.fromJson(List<dynamic> parsedJson) {

    List<ReferralComplaintList> getreferralcomplaintlisttemp = [];
    getreferralcomplaintlisttemp = parsedJson.map((i)=>ReferralComplaintList.fromJson(i)).toList();

    return new ReferralComplaintListMain(getreferralcomplaintlist: getreferralcomplaintlisttemp
    );
  }


}





class ReferralComplaintList {
  String? name;
  String? id;

  ReferralComplaintList({this.name, this.id});

  ReferralComplaintList.fromJson(Map<String, dynamic> json) {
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