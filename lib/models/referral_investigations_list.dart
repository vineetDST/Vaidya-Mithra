

class ReferralInvestigationsListMain {
  final List<ReferralInvestigationsList>? getreferralinvestigationlist;

  ReferralInvestigationsListMain({
    this.getreferralinvestigationlist,
  });



  factory ReferralInvestigationsListMain.fromJson(List<dynamic> parsedJson) {

    List<ReferralInvestigationsList> getreferralinvestigationlisttemp = [];
    getreferralinvestigationlisttemp = parsedJson.map((i)=>ReferralInvestigationsList.fromJson(i)).toList();

    return new ReferralInvestigationsListMain(
        getreferralinvestigationlist: getreferralinvestigationlisttemp
    );
  }


}




class ReferralInvestigationsList {
  String? name;
  String? id;

  ReferralInvestigationsList({this.name, this.id});

  ReferralInvestigationsList.fromJson(Map<String, dynamic> json) {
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