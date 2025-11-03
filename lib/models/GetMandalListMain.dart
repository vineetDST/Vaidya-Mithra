






class GetMandalListMain {

  final List<MandalMasterList>? gemandallistmain;

  GetMandalListMain({
    this.gemandallistmain,
  });

  factory GetMandalListMain.fromJson(List<dynamic> parsedJson) {

    List<MandalMasterList> gemandallistmaintemp = [];
    gemandallistmaintemp = parsedJson.map((i)=>MandalMasterList.fromJson(i)).toList();

    return new GetMandalListMain(
        gemandallistmain: gemandallistmaintemp
    );
  }
  @override
  String toString() {
    // Will print list content using MandalMasterList.toString()
    return 'GetMandalListMain(\n'
        '  gemandallistmain: $gemandallistmain\n'
        ')';
  }

}



class MandalMasterList {
  String? mandalId;
  String? lgdCode;
  String? parentLocName;
  String? mandal;

  MandalMasterList({this.mandalId,
    this.lgdCode,
    this.parentLocName,
    this.mandal});

  MandalMasterList.fromJson(Map<String, dynamic> json) {
    mandalId = json['mandalId'];
    lgdCode = json['lgdCode'];
    parentLocName = json['parentLocName'];
    mandal = json['mandal'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['mandalId'] = this.mandalId;
    data['lgdCode'] = this.lgdCode;
    data['parentLocName'] = this.parentLocName;
    data['mandal'] = this.mandal;
    return data;
  }

  @override
  String toString() {
    return 'MandalMasterList(\n'
        '  mandalId: $mandalId,\n'
        '  lgdCode: $lgdCode,\n'
        '  parentLocName: $parentLocName,\n'
        '  mandal: $mandal\n'
        ')';
  }

}