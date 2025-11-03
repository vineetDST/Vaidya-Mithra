

class GetReferralCardListFinal {
  String? patientCardNo;
  String? slno;
  String? relationName;
  String? memberName;

  GetReferralCardListFinal(
      {this.patientCardNo, this.slno, this.relationName, this.memberName});

  GetReferralCardListFinal.fromJson(Map<String, dynamic> json) {
    patientCardNo = json['patientCardNo'];
    slno = json['slno'];
    relationName = json['relationName'];
    memberName = json['memberName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['patientCardNo'] = this.patientCardNo;
    data['slno'] = this.slno;
    data['relationName'] = this.relationName;
    data['memberName'] = this.memberName;
    return data;
  }
}