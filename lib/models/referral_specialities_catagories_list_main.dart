


class ReferralSpecialitiesListMain {
  final List<ReferralSpecialitiesList>? getreferralspecialitieslist;

  ReferralSpecialitiesListMain({
    this.getreferralspecialitieslist,
  });



  factory ReferralSpecialitiesListMain.fromJson(List<dynamic> parsedJson) {

    List<ReferralSpecialitiesList> getreferralspecialitieslisttemp = [];
    getreferralspecialitieslisttemp = parsedJson.map((i)=>ReferralSpecialitiesList.fromJson(i)).toList();

    return new ReferralSpecialitiesListMain(getreferralspecialitieslist: getreferralspecialitieslisttemp
    );
  }


}




class ReferralSpecialitiesList {
  String? name;
  String? id;

  ReferralSpecialitiesList({this.name, this.id});

  ReferralSpecialitiesList.fromJson(Map<String, dynamic> json) {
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