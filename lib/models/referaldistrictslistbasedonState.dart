

class DistrictListMainbasedonState {
  final List<DistrictLisbasedonState>? getdistrictlist;

  DistrictListMainbasedonState({
    this.getdistrictlist,
  });

  factory DistrictListMainbasedonState.fromJson(
      List<dynamic> parsedJson) {
    List<DistrictLisbasedonState> getdistrictlisttemp = [];
     
    getdistrictlisttemp = parsedJson
        .map((i) => DistrictLisbasedonState.fromJson(i))
        .toList();

    return new DistrictListMainbasedonState(
        getdistrictlist: getdistrictlisttemp);
  }
}

class DistrictLisbasedonState {
  String? distId;
  String? distName;

  DistrictLisbasedonState({this.distId, this.distName});

  DistrictLisbasedonState.fromJson(Map<String, dynamic> json) {
    distId = json['distId'];
    distName = json['distName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['distId'] = this.distId;
    data['distName'] = this.distName;
    return data;
  }
}
