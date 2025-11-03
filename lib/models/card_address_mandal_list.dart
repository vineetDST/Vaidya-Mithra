

class CardAddressMandalList {
  String? locId;
  String? locName;

  CardAddressMandalList({this.locId, this.locName});

  CardAddressMandalList.fromJson(Map<String, dynamic> json) {
    locId = json['locId'];
    locName = json['locName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['locId'] = this.locId;
    data['locName'] = this.locName;
    return data;
  }
}