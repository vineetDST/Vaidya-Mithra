


class GetDistricts {
  String? locDesc;
  String? distId;
  String? distName;
  String? locType;
  String? parentLocName;

  GetDistricts(
      {this.locDesc,
        this.distId,
        this.distName,
        this.locType,
        this.parentLocName});

  GetDistricts.fromJson(Map<String, dynamic> json) {
    locDesc = json['locDesc'];
    distId = json['distId'];
    distName = json['distName'];
    locType = json['locType'];
    parentLocName = json['parentLocName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['locDesc'] = this.locDesc;
    data['distId'] = this.distId;
    data['distName'] = this.distName;
    data['locType'] = this.locType;
    data['parentLocName'] = this.parentLocName;
    return data;
  }
}