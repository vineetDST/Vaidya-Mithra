

class CasteReferralListMain {
  final List<CasteReferralList>? getcastereferrallist;

  CasteReferralListMain({
    this.getcastereferrallist,
  });

  factory CasteReferralListMain.fromJson(List<dynamic> parsedJson) {
    List<CasteReferralList> getcastereferrallisttemp = [];
         
    getcastereferrallisttemp =
        parsedJson.map((i) => CasteReferralList.fromJson(i)).toList();

    return new CasteReferralListMain(
        getcastereferrallist: getcastereferrallisttemp);
  }
}

class CasteReferralList {
  String? name;
  String? id;

  CasteReferralList({this.name, this.id});

  CasteReferralList.fromJson(Map<String, dynamic> json) {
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
