

class MaritalStatusListMain {
  final List<MaritalStatusListList>? getmariitalstatusmainlist;

  MaritalStatusListMain({
    this.getmariitalstatusmainlist,
  });

  factory MaritalStatusListMain.fromJson(List<dynamic> parsedJson) {
    List<MaritalStatusListList> getmariitalstatusmainlisttemp = [];
        
    getmariitalstatusmainlisttemp =
        parsedJson.map((i) => MaritalStatusListList.fromJson(i)).toList();

    return new MaritalStatusListMain(
        getmariitalstatusmainlist: getmariitalstatusmainlisttemp);
  }
}

class MaritalStatusListList {
  String? name;
  String? id;

  MaritalStatusListList({this.name, this.id});

  MaritalStatusListList.fromJson(Map<String, dynamic> json) {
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
