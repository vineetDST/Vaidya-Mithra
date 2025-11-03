

class GetStatesPHCReferralCard {
  final List<GetStatesPHCReferral>? getstateslist;

  GetStatesPHCReferralCard({
    this.getstateslist,
  });

  factory GetStatesPHCReferralCard.fromJson(
      List<dynamic> parsedJson) {
    List<GetStatesPHCReferral> getstateslisttemp = [];
    
    getstateslisttemp = parsedJson
        .map((i) => GetStatesPHCReferral.fromJson(i))
        .toList();

    return new GetStatesPHCReferralCard(
        getstateslist: getstateslisttemp);
  }
}

class GetStatesPHCReferral {
  String? id;
  String? name;

  GetStatesPHCReferral({this.id, this.name});

  GetStatesPHCReferral.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}
