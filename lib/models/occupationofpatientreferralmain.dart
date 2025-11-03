

class OccupationInReferralListMain {
  final List<OccupationInReferralList>? getoccupationreferallist;

  OccupationInReferralListMain({
    this.getoccupationreferallist,
  });

  factory OccupationInReferralListMain.fromJson(List<dynamic> parsedJson) {
    List<OccupationInReferralList> getoccupationreferallisttemp = [];
        
    getoccupationreferallisttemp =
        parsedJson.map((i) => OccupationInReferralList.fromJson(i)).toList();

    return new OccupationInReferralListMain(
        getoccupationreferallist: getoccupationreferallisttemp);
  }
}

class OccupationInReferralList {
  String? name;
  String? id;

  OccupationInReferralList({this.name, this.id});

  OccupationInReferralList.fromJson(Map<String, dynamic> json) {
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
