

class RelationshipWithFamilyHeadListMain {
  final List<RelationshipWithFamilyHeadList>? getrelationshipwithfamilyheadlist;

  RelationshipWithFamilyHeadListMain({
    this.getrelationshipwithfamilyheadlist,
  });

  factory RelationshipWithFamilyHeadListMain.fromJson(
      List<dynamic> parsedJson) {
    List<RelationshipWithFamilyHeadList> getrelationshipwithfamilyheadlisttemp = [];
        
    getrelationshipwithfamilyheadlisttemp = parsedJson
        .map((i) => RelationshipWithFamilyHeadList.fromJson(i))
        .toList();

    return new RelationshipWithFamilyHeadListMain(
        getrelationshipwithfamilyheadlist:
            getrelationshipwithfamilyheadlisttemp);
  }
}

class RelationshipWithFamilyHeadList {
  String? name;
  String? id;

  RelationshipWithFamilyHeadList({this.name, this.id});

  RelationshipWithFamilyHeadList.fromJson(Map<String, dynamic> json) {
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
