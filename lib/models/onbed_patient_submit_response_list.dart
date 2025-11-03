




class OnBedPatientSubmitResponseList {
  String? caseId;
  String? status;
  String? flagId;


  String? timestamp;
  String? message;
  String? details;
  int? code;

  String? authErrCode;
  String? authStatus;
  String? reason;

  OnBedPatientSubmitResponseList(
      {this.caseId,
        this.status,
        this.flagId,

        this.timestamp,
        this.message,
        this.details,
        this.code,
        this.authErrCode,
        this.authStatus,
        this.reason,});

  OnBedPatientSubmitResponseList.fromJson(Map<String, dynamic> json) {
    caseId = json['caseId'];
    status = json['status'];
    flagId = json['flagId'];

    timestamp = json['timestamp'];
    message = json['message'];
    details = json['details'];
    code = json['code'];
    authErrCode = json['authErrCode']  ;
    authStatus = json['authStatus'];
    reason = json['reason'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['caseId'] = this.caseId;
    data['status'] = this.status;
    data['flagId'] = this.flagId;

    data['timestamp'] = this.timestamp;
    data['message'] = this.message;
    data['details'] = this.details;
    data['code'] = this.code;
    data['authErrCode'] = authErrCode;
    data['authStatus'] = authStatus;
    data['reason'] = reason;
    return data;
  }
  @override
  String toString() {
    return 'OnBedPatientSubmitResponseList('
        'caseId: $caseId, '
        'status: $status, '
        'flagId: $flagId, '
        'timestamp: $timestamp, '
        'message: $message, '
        'details: $details, '
        'code: $code,'
        'authErrCode: $authErrCode, '
        'authStatus: $authStatus, '
        'reason: $reason'
        ')';
  }
}












