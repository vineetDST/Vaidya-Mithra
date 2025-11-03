




class MedcoAttachmentsDetailsMain {
  String? hospId;
  String? hospName;
  String? PatientId;

  String? OB_Status;
  String? IOP_Status;
  String? ICUP_Status;
  String? SDW_Status;
  String? WP_Status;
  String? DIP_Status;
  String? DP_Status;
  String? PSP_Status;


  String? OB;
  String? IOP;
  String? ICUP;
  String? SDW;
  String? WP;
  String? DIP;
  String? DP;
  String? PSP;


  String? timestamp;
  String? message;
  String? details;
  int? code;

  MedcoAttachmentsDetailsMain(
      {this.hospId,
        this.hospName,
        this.PatientId,

        this.OB_Status,
        this.IOP_Status,
        this.ICUP_Status,
        this.SDW_Status,
        this.WP_Status,
        this.DIP_Status,
        this.DP_Status,
        this.PSP_Status,

        this.OB,
        this.IOP,
        this.ICUP,
        this.SDW,
        this.WP,
        this.DIP,
        this.DP,
        this.PSP,

        this.timestamp,
        this.message,
        this.details,
        this.code});

  MedcoAttachmentsDetailsMain.fromJson(Map<String, dynamic> json) {
    hospId = json['hospId'];
    hospName = json['hospName'];
    PatientId = json['PatientId'];

    OB_Status = json['OB_Status'];
    IOP_Status = json['IOP_Status'];
    ICUP_Status = json['ICUP_Status'];
    SDW_Status = json['SDW_Status'];
    WP_Status = json['WP_Status'];
    DIP_Status = json['DIP_Status'];
    DP_Status = json['DP_Status'];
    PSP_Status = json['PSP_Status'];

    OB = json['OB'];
    IOP = json['IOP'];
    ICUP = json['ICUP'];
    SDW = json['SDW'];
    WP = json['WP'];
    DIP = json['DIP'];
    DP = json['DP'];
    PSP = json['PSP'];

    timestamp = json['timestamp'];
    message = json['message'];
    details = json['details'];
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['hospId'] = this.hospId;
    data['hospName'] = this.hospName;
    data['PatientId'] = this.PatientId;

    data['OB_Status'] = this.OB_Status;
    data['IOP_Status'] = this.IOP_Status;
    data['ICUP_Status'] = this.ICUP_Status;
    data['SDW_Status'] = this.SDW_Status;
    data['WP_Status'] = this.WP_Status;
    data['DIP_Status'] = this.DIP_Status;
    data['DP_Status'] = this.DP_Status;
    data['PSP_Status'] = this.PSP_Status;

    data['OB'] = this.OB;
    data['IOP'] = this.IOP;
    data['ICUP'] = this.ICUP;
    data['SDW'] = this.SDW;
    data['WP'] = this.WP;
    data['DIP'] = this.DIP;
    data['DP'] = this.DP;
    data['PSP'] = this.PSP;

    data['timestamp'] = this.timestamp;
    data['message'] = this.message;
    data['details'] = this.details;
    data['code'] = this.code;
    return data;
  }
}












