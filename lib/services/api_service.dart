import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:ysr_mithra/models/Aasara_Ac_Capture_submit_response_list.dart';
import 'package:ysr_mithra/models/Aasara_Ac_Get_Family_Details.dart';
import 'package:ysr_mithra/models/Aasara_Ac_Update_Display_Main_for_Edit.dart';
import 'package:ysr_mithra/models/Aasara_Ac_Update_Get_Bank_Details.dart';
import 'package:ysr_mithra/models/Aasara_Ac_Update_Get_Branch_Details.dart';
import 'package:ysr_mithra/models/Aasara_Ac_Update_Get_IFSC_Details.dart';
import 'package:ysr_mithra/models/Aasara_Ac_Update_details_display_Main.dart';
import 'package:ysr_mithra/models/CeoDistrictListNwh.dart';
import 'package:ysr_mithra/models/ChatBot_Bean.dart';
import 'package:ysr_mithra/models/GetMandalListMain.dart';
import 'package:ysr_mithra/models/MedcoAttachmentsMain.dart';
import 'package:ysr_mithra/models/MedcoPatientsList.dart';
import 'package:ysr_mithra/models/NetworkHospital_MithraContactNumber.dart';
import 'package:ysr_mithra/models/PDischargeFeedBean.dart';
import 'package:ysr_mithra/models/Procedure_categorylist.dart';
import 'package:ysr_mithra/models/Procedure_subcategorylist.dart';
import 'package:ysr_mithra/models/Quality_Assessment_bean.dart';
import 'package:ysr_mithra/models/aasarabankbranchfromifsc.dart';
import 'package:ysr_mithra/models/card_address_hamlet_list_main.dart';
import 'package:ysr_mithra/models/card_address_mandal_list_main.dart';
import 'package:ysr_mithra/models/card_address_village_list_main.dart';
import 'package:ysr_mithra/models/casteofpatientinreferralmain.dart';
import 'package:ysr_mithra/models/communication_address_district_list_main.dart';
import 'package:ysr_mithra/models/communication_address_hamlet_list_main.dart';
import 'package:ysr_mithra/models/communication_address_mandal_list_main.dart';
import 'package:ysr_mithra/models/communication_address_village_main.dart';
import 'package:ysr_mithra/models/dcnwhcountsbyhospital.dart';
import 'package:ysr_mithra/models/dcnwhdrophospitallist.dart';
import 'package:ysr_mithra/models/dcnwhonbedcasesmodelmain.dart';
import 'package:ysr_mithra/models/dcnwhonbedcountbytype.dart';
import 'package:ysr_mithra/models/dcnwhonbedsubmit.dart';
import 'package:ysr_mithra/models/dconbedcaseslist2b.dart';
import 'package:ysr_mithra/models/dconbednewhlist3b.dart';
import 'package:ysr_mithra/models/dconbednwhcasedetails.dart';
import 'package:ysr_mithra/models/dconbednwhlist3a.dart';
import 'package:ysr_mithra/models/dconbewnwhlist2a.dart';
import 'package:ysr_mithra/models/dischargedpatientsdetailsmain.dart';
import 'package:ysr_mithra/models/dischargedpatientslistmain.dart';
import 'package:ysr_mithra/models/dischargedpatientssubmitres.dart';
import 'package:ysr_mithra/models/dischargefeedbackdetails.dart';
import 'package:ysr_mithra/models/disfeedlistnew.dart';
import 'package:ysr_mithra/models/displaycardfinallistmain.dart';
import 'package:ysr_mithra/models/displaycasefinallistmain.dart';
import 'package:ysr_mithra/models/displayfinallistmain.dart';
import 'package:ysr_mithra/models/getdistrictsmain.dart';
import 'package:ysr_mithra/models/getmithradetailsmain.dart';
import 'package:ysr_mithra/models/getspecialitiesmain.dart';
import 'package:ysr_mithra/models/getspecialitiesmainbasedonHId.dart';
import 'package:ysr_mithra/models/getstatesforphcreferralcard.dart';
import 'package:ysr_mithra/models/getuserdetails.dart';
import 'package:ysr_mithra/models/hospital_mithra_contactnumber.dart';
import 'package:ysr_mithra/models/login_model.dart';
import 'package:ysr_mithra/models/loginresponse_model.dart';
import 'package:ysr_mithra/models/logout_response.dart';
import 'package:ysr_mithra/models/maritalstatusmainlist.dart';
import 'package:ysr_mithra/models/monthlyreviewbean.dart';
import 'package:ysr_mithra/models/network_hospital_list_main.dart';
import 'package:ysr_mithra/models/network_hospital_mithra_contact.dart';
import 'package:ysr_mithra/models/occupationofpatientreferralmain.dart';
import 'package:ysr_mithra/models/onbed_patient_submit_response_list.dart';
import 'package:ysr_mithra/models/onbed_patient_visit_details_main.dart';
import 'package:ysr_mithra/models/onbed_patientdetails_list_main.dart';
import 'package:ysr_mithra/models/onbed_patients_detail_list_mainlatest.dart';
import 'package:ysr_mithra/models/onbedpatients_detailsmain.dart';
import 'package:ysr_mithra/models/participantsbean.dart';
import 'package:ysr_mithra/models/patientsdischarge_detailmain.dart';
import 'package:ysr_mithra/models/procedurelist.dart';
import 'package:ysr_mithra/models/referalcarddetailsmain.dart';
import 'package:ysr_mithra/models/referaldistrictslistbasedonState.dart';
import 'package:ysr_mithra/models/referral_complaint_list_main.dart';
import 'package:ysr_mithra/models/referral_investigations_list.dart';
import 'package:ysr_mithra/models/referral_specialities_catagories_list_main.dart';
import 'package:ysr_mithra/models/referral_submit_response_list.dart';
import 'package:ysr_mithra/models/referral_treatments_list.dart';
import 'package:ysr_mithra/models/referralcarddetails.dart';
import 'package:ysr_mithra/models/referredcaselist.dart';
import 'package:ysr_mithra/models/relationshipwithfamilyheadmain.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:ysr_mithra/utils/user_secure_storage.dart';

class APIService {
  // http://api-mob.ysraarogyasri.ap.gov.in/ysraarogyamithra/

  // http://115.124.110.101/ysrmitfeedback/swagger-ui.html#/    ,

  //Pre-Prod

  //A.For Full Ap
  String BaseUrl = "https://uat.drntrvaidyaseva.ap.gov.in/vaidyamithra/";

  // String BaseUrl = "https://uat.ysraarogyasri.ap.gov.in/ysraarogyamithra/";

  //B. For ChatBot

  // var chatboturl = "https://uat.ysraarogyasri.ap.gov.in/chatbot/login";
  var chatboturlformedco =
      "https://uat.ysraarogyasri.ap.gov.in/chatbotmedco/login";

  // var chatboturl = "https://uat.ysraarogyasri.ap.gov.in/chatbot/login";
  //  String BaseUrl = "https://115.124.110.121/ysraarogyamithra/";
  //  String BaseUrl = "http://103.249.98.139/ysrmitfeedback/";
  //  String BaseUrl = "http://103.249.98.139/ysraarogyamithra/";
  //  String BaseUrl = "http://10.10.223.147/ysraarogyamithra/";

  // Prod
  //   String BaseUrl = "http://115.124.110.101/ysrmitfeedback/";
  //   String BaseUrl = "http://115.124.110.171/ysraarogyamithra/";
  //    String BaseUrl = "https://115.124.110.220/ysraarogyamithra/";

  //A.For Full Ap

  // Before ssl config --->
  // String BaseUrl = "http://api-mob.ysraarogyasri.ap.gov.in/ysraarogyamithra/";

  // After ssl config ---->
  // String BaseUrl = "https://api-mob.ysraarogyasri.ap.gov.in/ysraarogyamithra/";

  // After TDP Government -- ssl config done
  // http://10.48.19.62:8080/vaidyamithra/oauth/token

  // String BaseUrl = "https://api-mob.drntrvaidyaseva.ap.gov.in/vaidyamithra/";


  //B. For ChatBot

  var chatboturl = "https://api-app.ysraarogyasri.ap.gov.in/chatbot/login";

  String? accesstokenValue;
  String? useridValue;

  Future<LoginResponseModel> login(LoginRequestModel requestModel) async {
    // var requestUrl = BaseUrl + 'mitLogin';
    var requestUrl = BaseUrl + 'getAccessToken';
    final response = await http.post(Uri.parse(requestUrl),
        /*  headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',},
        encoding: Encoding.getByName('utf-8'),*/
        body: requestModel.toJson());
    // print("response: ${response.body}");
    if (response.statusCode == 200) {
      return LoginResponseModel.fromJson(
        json.decode(response.body),
      );
    } else if (response.statusCode == 406) {
      return LoginResponseModel.fromJson(
        json.decode(response.body),
      );
    } else {
      return LoginResponseModel.fromJson(
        json.decode(response.body),
      );
    }
  }

  Future loginNew(String useridVal, String passwardval) async {
    var requestUrl = BaseUrl + 'getAccessToken';

    var newbody = jsonEncode({"userName": useridVal, "password": passwardval});

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: newbody);

    print("response: $response");
    if (response.statusCode == 200) {
      var newres = LoginResponseModelnew.fromJson(json.decode(response.body));
      return newres;
    } else {
      var newres = LoginResponseModelnew.fromJson(json.decode(response.body));
      return newres;
    }
  }

  Future PerfrormLogOutAction() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    // useridValue = prefs.getString('user_id') ?? '';

    useridValue = await UserSecureStorage.getUsername() ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';

    var requestUrl = BaseUrl + 'mhealth/logout';
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      var newres = LogOutResponseModel.fromJson(json.decode(response1.body));
      return newres;
    } else {
      var newres = LogOutResponseModel.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  /*Future gethomedetails() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/userDetails' + '?' + "userName" + '=' + useridValue;
    var response1 = await http.get(requestUrl, headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',});
    if (response1.statusCode == 200 ) {
      var newres = GetUserDetails.fromJson(json.decode(response1.body ));
      return newres;
    }
    else {
      ExceptionHandle newres = ExceptionHandle.fromJson(json.decode(response1.body ));
      return newres;
    }
  }*/

  Future gethomedetails() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/userDetails';
    var newbody = jsonEncode({"userName": useridValue});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        // body: newbody
    );
    // print("response1.statusCode: ${response1.statusCode}");
    print("response1.message: ${response1.toString()}");
    // print("response1.message: ${response1.message}");
    if (response1.statusCode == 200) {
      var newres = GetUserDetails.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getChatdetails() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final passname = await UserSecureStorage.getPassname() ?? '';
    final userrolevalue = await UserSecureStorage.getUserRole() ?? '';
    print(userrolevalue);

    // Pre-Prod
    //      var requestUrl = "https://uat.ysraarogyasri.ap.gov.in/chatbot/login" ;

    //Prod
    //     var requestUrl = "https://api-app.ysraarogyasri.ap.gov.in/chatbot/login" ;

    var responsechat;
    var newbody = jsonEncode({"loginId": useridValue, "loginPWD": passname});
    var newbodymedco = jsonEncode({
      "loginId": useridValue,
      "loginPWD": passname,
      "role": "CD9",
      "schemeId": "1"
    });

    if (userrolevalue.contains("CD9")) {
      responsechat = await http.post(Uri.parse(chatboturlformedco),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
          body: newbodymedco);
    } else {
      responsechat = await http.post(Uri.parse(chatboturl),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
          body: newbody);
    }

    if (responsechat.statusCode == 200) {
      ChatBotBean newres = ChatBotBean.fromJson(json.decode(responsechat.body));
      return newres;
    } else {
      ChatBotBean newres = ChatBotBean.fromJson(json.decode(responsechat.body));
      return newres;
    }
  }

  Future getChatdetailsforMedco() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // useridValue = prefs.getString('user_id') ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final passname = await UserSecureStorage.getPassname() ?? '';

    // Pre-Prod
    //      var requestUrl = "https://uat.ysraarogyasri.ap.gov.in/chatbot/login" ;

    //Prod
    //     var requestUrl = "https://api-app.ysraarogyasri.ap.gov.in/chatbot/login" ;

    var newbody = jsonEncode({
      "loginId": useridValue,
      "loginPWD": passname,
      "role": "CD9",
      "schemeId": "1"
    });

    final response1 = await http.post(Uri.parse(chatboturlformedco),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      ChatBotBean newres = ChatBotBean.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ChatBotBean newres = ChatBotBean.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getmithradetails(String username) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/mitDetails';
    var newbody = jsonEncode({"userName": useridValue});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        // body: newbody
    );
    if (response1.statusCode == 200) {
      GetMithraDetailsMain newres =
          GetMithraDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  /* Future getmithradetails(String  username) async {
        // SharedPreferences prefs = await SharedPreferences.getInstance();
        final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
        final useridValue = await UserSecureStorage.getUsername() ?? '';

        var requestUrl = BaseUrl + 'nwhReferral/mitDetails' + '?' + "userName" + '=' + useridValue;
        var response1 = await http.get(requestUrl, headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',});
        if (response1.statusCode == 200 ) {
          GetMithraDetailsMain newres = GetMithraDetailsMain.fromJson(json.decode(response1.body ));
          return newres;
        } else {
          ExceptionHandle newres = ExceptionHandle.fromJson(json.decode(response1.body ));
          return newres;
        }
      }
*/

  Future submitform(
      String hospitalidname,
      String _1questionvaluesend,
      String _2questionvaluesend,
      String _3questionvaluesend,
      String _4questionvaluesend,
      String _5questionvaluesend,
      String _6questionvaluesend,
      String _7questionvaluesend,
      String _8questionvaluesend,
      String _9questionvaluesend,
      String _10sub1iquestionvaluesend,
      String _10sub1iiquestionvaluesend,
      String _10sub1iiiquestionvaluesend,
      String _10sub2iquestionvaluesend,
      String _10sub2iiquestionvaluesend,
      String _10sub2iiiquestionvaluesend,
      String _11aquestionvaluesend,
      String _11bquestionvaluesend,
      String _11cquestionvaluesend,
      String _12aquestionvaluesend,
      String _12cquestionvaluesend,
      String _12dquestionvaluesend,
      String _13bquestionvaluesend,
      String _13cquestionvaluesend,
      String _14questionvaluesend,
      String _15questionvaluesend,
      String _16questionvaluesend,
      String _17questionvaluesend,
      String firstEditTextValue,
      String secondEditTextValue) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/submitMitFeedback';
    var newbody = jsonEncode({
      "hospId": hospitalidname,
      "outPatConsCashlessMode": _1questionvaluesend,
      "outPatInvestCashlessMode": _2questionvaluesend,
      "caseLessTrmtForBenf": _3questionvaluesend,
      "wardCleanReq": _4questionvaluesend,
      "seperateToiletMaleFemale": _5questionvaluesend,
      "toiletCleanFreq": _6questionvaluesend,
      "bedLinenChangeFreq": _7questionvaluesend,
      "bioMedWasteMgmnt": _8questionvaluesend,
      "cleanDringingWaterAvailable": _9questionvaluesend,
      "breakfastTime": _10sub1iquestionvaluesend,
      "lunchTime": _10sub1iiquestionvaluesend,
      "dinnerTime": _10sub1iiiquestionvaluesend,
      "breakfastQuantityQuality": _10sub2iquestionvaluesend,
      "lunchQuantityAuality": _10sub2iiquestionvaluesend,
      "dinnerQualityQuantity": _10sub2iiiquestionvaluesend,
      "helpdeshAvailability": _11aquestionvaluesend,
      "computerFacility": _11bquestionvaluesend,
      "telephoneFacility": _11cquestionvaluesend,
      "dailyVisitSplstDctrs": _12aquestionvaluesend,
      "dutyDctrsWrkngDay": firstEditTextValue,
      "timelySurgWithoutDelay": _12cquestionvaluesend,
      "dischCountFollUpAdvByDoc": _12dquestionvaluesend,
      "noOfNursingWorkingOnDay": secondEditTextValue,
      "nurseTimeMedDispPat": _13bquestionvaluesend,
      "nurseTimeDischPat": _13cquestionvaluesend,
      "qualityOfMedDispPat": _14questionvaluesend,
      "dischMedDispArTenDays": _15questionvaluesend,
      "transportAllowPaidPat": _16questionvaluesend,
      "asaraletterAckGivenPat": _17questionvaluesend,
      // "crtUsr": useridValue
    });

    /* // working default values
    var newbody = jsonEncode(
        {
          "hospId":"HS5662",
          "outPatConsCashlessMode":"Y",
          "outPatInvestCashlessMode":"Y",
          "caseLessTrmtForBenf":"Y",
          "wardCleanReq":"1",
          "seperateToiletMaleFemale":"Y",
          "toiletCleanFreq":"1",
          "bedLinenChangeFreq":"Once daily",
          "bioMedWasteMgmnt":"Y",
          "cleanDringingWaterAvailable":"Y",
          "breakfastTime":"Y",
          "lunchTime":"Y",
          "dinnerTime":"Y",
          "breakfastQuantityQuality":"Bad",
          "lunchQuantityAuality":"Good",
          "dinnerQualityQuantity":"Good",
          "helpdeshAvailability":"Y",
          "computerFacility":"Y",
          "telephoneFacility":"Y",
          "dailyVisitSplstDctrs":"Y",
          "dutyDctrsWrkngDay":"12",
          "timelySurgWithoutDelay":"Y",
          "dischCountFollUpAdvByDoc":"Y",
          "nursingCare":"Y",
          "noOfNursingWorkingOnDay":"2",
          "nurseTimeMedDispPat":"Y",
          "nurseTimeDischPat":"Y",
          "qualityOfMedDispPat":"Y",
          "dischMedDispArTenDays":"Y",
          "transportAllowPaidPat":"Y",
          "asaraletterAckGivenPat":"Y"
        });*/
    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    print("submit form response.statusCode: ${response.statusCode}");
    if (response.statusCode == 200) {
      QualityAssessmentBean newres =
          QualityAssessmentBean.fromJson(json.decode(response.body));
      return newres;
    } else {
      QualityAssessmentBean newres =
          QualityAssessmentBean.fromJson(json.decode(response.body));
      return newres;
    }
  }

//=====================HOSPITAL SEARCH SERVICES=============================================================================

  Future<GetDistrictMain> getdistrictslistbystate(String stateid) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl +
        'miscellaneous/stateDistricts' +
        '?' +
        "stateId" +
        '=' +
        stateid;
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    // print("response1.statusCode: ${response1.statusCode}");
    if (response1.statusCode == 200) {
      GetDistrictMain newdistres =
          GetDistrictMain.fromJson(json.decode(response1.body));
      return newdistres;
    } else {
      throw Exception('Failed to load data!');
    }
  }

  Future getMandallist(String districtId) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // useridValue = prefs.getString('user_id') ?? '';
    useridValue = await UserSecureStorage.getUsername() ?? '';
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';

    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    // var specialitiesurl = BaseUrl + 'miscellaneous/phcMandals/' + districtId;
    // var specialitiesurl = BaseUrl + 'miscellaneous/mandals/' + districtId;
    var specialitiesurl = BaseUrl +
        'miscellaneous/mandal' +
        '?' +
        "distId" +
        '=' +districtId;
    var response1 = await http.get(Uri.parse(specialitiesurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });

    print("response1.statusCode:$specialitiesurl , ${response1.statusCode}");
    if (response1.statusCode == 200) {
      GetMandalListMain newshospitalcountylistres =
          GetMandalListMain.fromJson(json.decode(response1.body));
      return newshospitalcountylistres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getSpecialitylist() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl + 'miscellaneous/specialities';
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetSpecialitiesMain newspecialitiesres =
          GetSpecialitiesMain.fromJson(json.decode(response1.body));
      return newspecialitiesres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getSpecialitylistforBloc() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl + 'miscellaneous/specialities';
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetSpecialitiesMain newspecialitiesres =
          GetSpecialitiesMain.fromJson(json.decode(response1.body));
      return newspecialitiesres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getSpecialitylistbasedonHId(String hospitalid) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl + 'miscellaneous/hospSpeciality/' + hospitalid;
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetSpecialitiesMainBasedonHId newspecialitiesres =
          GetSpecialitiesMainBasedonHId.fromJson(json.decode(response1.body));
      return newspecialitiesres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future<DisplayFinalListMain> getHospitalslistondistrict(
      String myselecteddistrict) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl =
        BaseUrl + 'miscellaneous/getHospitals/' + myselecteddistrict;
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200 || response1.statusCode == 400) {
      DisplayFinalListMain newspecialitiesres =
          DisplayFinalListMain.fromJson(json.decode(response1.body));
      return newspecialitiesres;
    } else {
      throw Exception('Failed to load data!');
    }
  }

  Future getHospitalslistonmandal(String myselectedmandal) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // useridValue = prefs.getString('user_id') ?? '';
    useridValue = await UserSecureStorage.getUsername() ?? '';
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;
    var gethospitalsurl =
        BaseUrl + 'miscellaneous/getHospitalswithMandal/' + myselectedmandal;
    var response1 = await http.get(Uri.parse(gethospitalsurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      DisplayFinalListMain newspecialitiesres =
          DisplayFinalListMain.fromJson(json.decode(response1.body));
      return newspecialitiesres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future<DisplayFinalListMain> getHospitalslistondistrictonspeciality(
      String myselecteddistrict, String myselectedspeciality) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';

    var requestUrl = BaseUrl +
        'miscellaneous/getHospitals/' +
        myselecteddistrict +
        "/" +
        myselectedspeciality;
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200 || response1.statusCode == 400) {
      DisplayFinalListMain newspecialitiesres =
          DisplayFinalListMain.fromJson(json.decode(response1.body));
      return newspecialitiesres;
    } else {
      throw Exception('Failed to load data!');
    }
  }

  Future getHospitalslistonmandalspeciality(
      String myselectedmandal, String myselectedspeciality) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // useridValue = prefs.getString('user_id') ?? '';
    useridValue = await UserSecureStorage.getUsername() ?? '';
    // accesstokenValue = prefs.getString('Access_token') ?? '';
    accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    // lanselectedValue = prefs.getString('selected_locale') ?? 'tel' ;

    var gethospitalsurl = BaseUrl +
        'miscellaneous/hospitalsByMandalSp/' +
        myselectedmandal +
        "/" +
        myselectedspeciality;
    var response1 = await http.get(Uri.parse(gethospitalsurl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json; charset=utf-8',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      DisplayFinalListMain newspecialitiesres =
          DisplayFinalListMain.fromJson(json.decode(response1.body));
      return newspecialitiesres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future<HospitalContactNumber> GetMithracontactNumber(
      String hospitalid) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    var requestUrl =
        BaseUrl + 'miscellaneous/mitraContactDetails' + '/' + hospitalid;
    final response = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response.statusCode == 200) {
      HospitalContactNumber newres =
          HospitalContactNumber.fromJson(json.decode(response.body));
      return newres;
    } else {
      HospitalContactNumber newres =
          HospitalContactNumber.fromJson(json.decode(response.body));
      return newres;
    }
  }

//========================CARD SEARCH SERVICES==================================================================================
  Future getamaravathidetails(String cardnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'patient/cardInfo/amaravathi';
    var newbody = jsonEncode({"cardNo": cardnumber});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      DisplayCardFinalListMain newres =
          DisplayCardFinalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getUHIDdetails(String cardnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'patient/cardInfo/ASRI';
    var newbody = jsonEncode({"cardNo": cardnumber, "type": "UHID"});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      DisplayCardFinalListMain newres =
          DisplayCardFinalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getAadhardetails(String cardnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'patient/cardInfo/ASRI';
    var newbody = jsonEncode({"aadhaarNo": cardnumber, "type": "aadhaar"});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      DisplayCardFinalListMain newres =
          DisplayCardFinalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getemployeedetails(String cardnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'patient/cardInfo/EHS';
    var newbody = jsonEncode({"cardNo": cardnumber, "type": "EMP"});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      DisplayCardFinalListMain newres =
          DisplayCardFinalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getpensionerdetails(String cardnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'patient/cardInfo/EHS';
    var newbody = jsonEncode({"cardNo": cardnumber, "type": "PEN"});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      DisplayCardFinalListMain newres =
          DisplayCardFinalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getjournalistdetails(String cardnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'patient/cardInfo/WJHS';
    var newbody = jsonEncode({"cardNo": cardnumber});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      DisplayCardFinalListMain newres =
          DisplayCardFinalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getaarogyarakshadetails(String cardnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'patient/cardInfo/AAROGYA';
    var newbody = jsonEncode({"cardNo": cardnumber});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      DisplayCardFinalListMain newres =
          DisplayCardFinalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

//==================CASE SEARCH SERVICES===================================================================================

  Future getaarogysricasedetails(String caseidnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'patient/caseInfo/ASRI';
    var newbody = jsonEncode({"caseId": caseidnumber});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      DisplayCaseFinalListMain newres =
          DisplayCaseFinalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getemployeehsccasedetails(String caseidnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'patient/caseInfo/EHS';
    var newbody = jsonEncode({"caseId": caseidnumber});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      DisplayCaseFinalListMain newres =
          DisplayCaseFinalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getworkingjournalismcasedetails(String caseidnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'patient/caseInfo/wjhs';
    var newbody = jsonEncode({"caseId": caseidnumber});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      DisplayCaseFinalListMain newres =
          DisplayCaseFinalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getaarogyarakshacasedetails(String caseidnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'patient/caseInfo/aarogya';
    var newbody = jsonEncode({"caseId": caseidnumber});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      DisplayCaseFinalListMain newres =
          DisplayCaseFinalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getamruthacasedetails(String caseidnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'patient/caseInfo/amrutha';
    var newbody = jsonEncode({"caseId": caseidnumber});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      DisplayCaseFinalListMain newres =
          DisplayCaseFinalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  /*Future getamruthacasedetails(String  caseidnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'patient/caseInfo/AMRUTHA' + '?' + "userName" + '=' + useridValue + "&caseId" + '=' + caseidnumber;
    var response1 = await http.get(requestUrl, headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',});
    if (response1.statusCode == 200) {
      DisplayCaseFinalListMain newres = DisplayCaseFinalListMain.fromJson(json.decode(response1.body ));
      return newres;
    } else {
      ExceptionHandle newres = ExceptionHandle.fromJson(json.decode(response1.body ));
      return newres;
    }
  }*/

//==================Referral SERVICES===================================================================================

  Future MaritalStatusReferralList() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl + 'miscellaneous/getMaritalStatus';
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      MaritalStatusListMain maritalres =
          MaritalStatusListMain.fromJson(json.decode(response1.body));
      return maritalres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future RelationshipReferralList() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl + 'miscellaneous/getRelationship';
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      RelationshipWithFamilyHeadListMain relationwithheadres =
          RelationshipWithFamilyHeadListMain.fromJson(
              json.decode(response1.body));
      return relationwithheadres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future CasteReferralList() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl + 'miscellaneous/getCaste';
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      CasteReferralListMain relationwithheadres =
          CasteReferralListMain.fromJson(json.decode(response1.body));
      return relationwithheadres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future OccupationReferralList() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl + 'miscellaneous/getOccupation';
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      OccupationInReferralListMain occupationrefres =
          OccupationInReferralListMain.fromJson(json.decode(response1.body));
      return occupationrefres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future CardAddressMandalList(String DistrictCodeforcardaddressmandal) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl +
        'miscellaneous/phcMandals' +
        '?' +
        "distId" +
        '=' +
        DistrictCodeforcardaddressmandal;
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      CardAddressMandalListMain newdistres =
          CardAddressMandalListMain.fromJson(json.decode(response1.body));
      return newdistres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future CardAddressVillageList(String MandalCodeforcardaddressvillage) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl +
        'miscellaneous/phcVillages' +
        '?' +
        "mandalId" +
        '=' +
        MandalCodeforcardaddressvillage;
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      CardAddressVillageListMain newdistres =
          CardAddressVillageListMain.fromJson(json.decode(response1.body));
      return newdistres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future CardAddressHamletList(String VillageCodeforcardaddressHamlet) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl +
        'miscellaneous/phcHamlets' +
        '?' +
        "villageId" +
        '=' +
        VillageCodeforcardaddressHamlet;
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    print("response1.statusCode: ${response1.statusCode}");
    print("response1.body: ${response1.body}");
    if (response1.statusCode == 200) {
      CardAddressHamletsListMain newdistres =
          CardAddressHamletsListMain.fromJson(json.decode(response1.body));
      return newdistres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future districtslistbasedonState(String statecode) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // : http://103.249.98.139/ysraarogyamithra/miscellaneous/stateDistricts?stateId=6

    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl =
        BaseUrl + 'miscellaneous/stateDistricts?' + "stateId=" + statecode;
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      DistrictListMainbasedonState newdistres =
          DistrictListMainbasedonState.fromJson(json.decode(response1.body));
      return newdistres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getstatesforphcreferralcard() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    //http://103.249.98.139/ysraarogyamithra/miscellaneous/getStates

    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl + 'miscellaneous/getStates';
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      GetStatesPHCReferralCard newdistres =
          GetStatesPHCReferralCard.fromJson(json.decode(response1.body));
      return newdistres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future CommunicationAddressDistrictListapimethod() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl + 'miscellaneous/phcDistricts';
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      CommunicationAddressDistrictListMain newdistres =
          CommunicationAddressDistrictListMain.fromJson(
              json.decode(response1.body));
      return newdistres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future CommunicationAddressMandalList(
      String DistrictCodeforcommaddressmandal) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl +
        'miscellaneous/phcMandals' +
        '?' +
        "distId" +
        '=' +
        DistrictCodeforcommaddressmandal;
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      CommunicationAddressMandalListMain newdistres =
          CommunicationAddressMandalListMain.fromJson(
              json.decode(response1.body));
      return newdistres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future CommunicationAddressVillageList(
      String MandalCodeforcommaddressmandal) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl +
        'miscellaneous/phcVillages' +
        '?' +
        "mandalId" +
        '=' +
        MandalCodeforcommaddressmandal;
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      CommAddressVillageListMain newdistres =
          CommAddressVillageListMain.fromJson(json.decode(response1.body));
      print(newdistres.getcommaddressvillagelist!.length);
      return newdistres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future CommunicationAddressHamletList(
      String VillageCodeforcommaddressmandal) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl +
        'miscellaneous/phcHamlets' +
        '?' +
        "villageId" +
        '=' +
        VillageCodeforcommaddressmandal;
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      CommuAddressHamletsListMain newdistres =
          CommuAddressHamletsListMain.fromJson(json.decode(response1.body));
      return newdistres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future ReferralComplaintList() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl + 'miscellaneous/getComplaints';
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      ReferralComplaintListMain newdistres =
          ReferralComplaintListMain.fromJson(json.decode(response1.body));
      return newdistres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future ReferralSpecialitiesList() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl + 'miscellaneous/getSpecialities';
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      ReferralSpecialitiesListMain newdistres =
          ReferralSpecialitiesListMain.fromJson(json.decode(response1.body));
      return newdistres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getNetworkHospitalList(String Specialityid, String DistrictID,
      String latitudeval, String longitude) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // var requestUrl = BaseUrl + 'nwhReferral/nwh/hospDetails/'+ "16.412900730101864" + "/" + "80.56150530720825" + '?' + "specialityId" + '=' + Specialityid + "&distId" + '=' + DistrictID ;

    var requestUrl = BaseUrl +
        'nwhReferral/nwh/hospDetails/' +
        latitudeval +
        "/" +
        longitude +
        '?' +
        "specialityId" +
        '=' +
        Specialityid +
        "&distId" +
        '=' +
        DistrictID;

    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      NetworkHospitalListMain newres =
          NetworkHospitalListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getNetworkHospitalMithraName(String Hospitalid) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl +
        'nwhReferral/nwh/mitraDetails/' +
        // '?' +
        // "hospId" +
        // '=' +
        Hospitalid;
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      NetworkHospitalMithraContact newres =
          NetworkHospitalMithraContact.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getNetworkHospitalMithraContactNumber(
      String Hospitalid, String MithraName) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl +
        'nwhReferral/nwh/mitraContactDetails/' +
        // '?' +
        // "hospId" +
        // '=' +
        Hospitalid +
        "?mitraName" +
        '=' +
        MithraName
        +
        "&empId" +
        '=' +
        useridValue;
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      NetworkHospitalMithraContactNumberResponseModel newres =
          NetworkHospitalMithraContactNumberResponseModel.fromJson(
              json.decode(response1.body));
      return newres;
    } else {
      NetworkHospitalMithraContactNumberResponseModel newres =
          NetworkHospitalMithraContactNumberResponseModel.fromJson(
              json.decode(response1.body));
      return newres;
    }
  }

  Future getInvestigationsList() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'miscellaneous/getInvestigation';
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      ReferralInvestigationsListMain newres =
          ReferralInvestigationsListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getReferralTreatmentsList() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'miscellaneous/getTreatment';
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      ReferralTreatmentListMain newres =
          ReferralTreatmentListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  // ------------------------Services Main ie... not Masters-------------------------

  Future<ReferralCardDetailModel> getReferralAadharDetails(
      String aadharnum) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl + 'nwhReferral/aadharPatientDetails';
    // var newbody = jsonEncode({"userName": useridValue, "aadhaarNo": aadharnum});
    var newbody = jsonEncode({"aadhaarNo": aadharnum});
    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      ReferralCardDetailModel referralcarddetail =
          ReferralCardDetailModel.fromJson(json.decode(response1.body));
      return referralcarddetail;
    } else if (response1.statusCode == 401) {
      ReferralCardDetailModel referralcarddetail =
          ReferralCardDetailModel.fromJson(json.decode(response1.body));
      // ReferralCardDetailModel referralcarddetailsmainnew = new ReferralCardDetailModel();
      referralcarddetail.setstatuscode(401);
      return referralcarddetail;
    } else {
      ReferralCardDetailModel referralcarddetail =
          ReferralCardDetailModel.fromJson(json.decode(response1.body));
      return referralcarddetail;
    }
  }

  Future<ReferralCardDetailModel> getReferralAadharDetailsforRationcard(
      String rationcardnum) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl +
        'nwhReferral/patientDetails'
    // +
        // '?' +
        // "cardNo" +
        // '=' +
        // rationcardnum
        // '&' +
        // "empId" +
        // '='
        // useridValue
    ;
    var newbody =
        // jsonEncode({"cardNo": rationcardnum, "userName": useridValue});
    jsonEncode({"cardNo": rationcardnum});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    if (response1.statusCode == 200) {
      ReferralCardDetailModel referralcarddetail =
          ReferralCardDetailModel.fromJson(json.decode(response1.body));
      return referralcarddetail;
    } else {
      ReferralCardDetailModel referralcarddetail =
          ReferralCardDetailModel.fromJson(json.decode(response1.body));
      return referralcarddetail;
    }
  }

  /* Future getReferralUHIDDetails(String  cardnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/patientFamily' + '?' + "cardNo" + '=' + cardnumber + "&type" + '=' + "U"  + "&empId" + '=' + useridValue ;
    var response1 = await http.get(requestUrl, headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',});
    if (response1.statusCode == 200 ) {
      ReferralCardDetailsMain newres = ReferralCardDetailsMain.fromJson(json.decode(response1.body ));
      return newres;
    } else {
      ExceptionHandle newres = ExceptionHandle.fromJson(json.decode(response1.body ));
      return newres;
    }
  }*/

  Future getReferralUHIDDetails(String cardnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/patientFamily';
    var newbody = jsonEncode(
        // {"cardNo": cardnumber, "type": "U", "userName": useridValue});
        {"cardNo": cardnumber, "type": "U"});
    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    if (response1.statusCode == 200) {
      ReferralCardDetailsMain newres =
          ReferralCardDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    } else if (response1.statusCode == 401) {
      String newres = "Invali-Token";
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getReferralRationCardDetails(String cardnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/patientFamily';
    var newbody = jsonEncode(
        // {"cardNo": cardnumber, "type": "R", "userName": useridValue});

        {"cardNo": cardnumber, "type": "R"});
    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    if (response1.statusCode == 200) {
      ReferralCardDetailsMain newres =
          ReferralCardDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  //http://103.249.98.139/ysraarogyamithra/nwhReferral/getReferredCases

  Future getReferralCaseList(String increnum) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl =
        BaseUrl + 'nwhReferral/getReferredCases/' + increnum + "/10";

    // working default values
    var newbody = jsonEncode({
      "userName": useridValue,
    });

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        // body: newbody
    );
    if (response.statusCode == 200) {
      ReferredCaseListMain newres =
          ReferredCaseListMain.fromJson(json.decode(response.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response.body));
      return newres;
    }
  }

  Future<ReferralSubmitResponseList> submitformforpchreferral(
      String rationCardNoVal,
      String nameValue,
      String Genderselectedvalue,
      String dateOfBirth,
      String yearsage,
      String monthage,
      String daysage,
      String RelationshipselectedvalueSend,
      String CasteselectedvalueSend,
      String OccupationselectedvalueSend,
      String ContactNumbertextControllertext,
      String FamilyHeadNametextControllertext,
      String HouseNotextControllertext,
      String StreettextControllertext,
      String referralcarddetailsmaindistrictCode,
      String CardMandalselectedvalueSend,
      String CardVillageselectedvalueSend,
      String CardHamletselectedvalueSend,
      String LandMarkControllertext,
      String PINCODEtextControllertext,
      String CommuHouseNotextControllertext,
      String CommStreettextControllertext,
      String CommuDistselectedvalueSend,
      String CommuMandalselectedvalueSend,
      String CommuVillageselectedvalueSend,
      String CommuHamletselectedvalueSend,
      String CommPINCODEtextControllertext,
      String ReferralComplaintselectedvalue,
      String ReferralSeverityselectedvalue,
      String MultipleTreatmentsSelected,
      String MultipleInvestigationsSelectedString,
      String ProvisionalDiagnosisDoctorControlletext,
      String ProvisionalDiagnosisSymptomsControlltext,
      String ReferralCategoryselectedvalue,
      String NetworkHospitalSelected,
      String datereferralcard,
      String ReferalDateStringValue,
      String MaritalselectedvalueSend,
      String transportmodeselectedsend,
      String CallDatevalueSend,
      String CallDurationvaluesend,
      String refferenceid108Controllertext,
      String calltoNwhMitraval,
      String NWHAarogyamithranametext,
      String NWHAarogyamithracontactNotext,
      String _ReferralTypequestionvaluesend) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/nwhPhcSave';

    // working default values
    var newbody = jsonEncode({
      "rationCardNo": rationCardNoVal,
      "name": nameValue,
      "gender": Genderselectedvalue,
      "dateOfBirth": dateOfBirth,
      "age": yearsage,
      "months": monthage,
      "days": daysage,
      "relationship": RelationshipselectedvalueSend,
      "caste": CasteselectedvalueSend,
      "occupation": OccupationselectedvalueSend,
      "contactNo": ContactNumbertextControllertext,
      "familyHeadName": FamilyHeadNametextControllertext,
      "aadhaarNumber": "400827318296",
      "pHouseNumber": HouseNotextControllertext,
      "pStreet": StreettextControllertext,
      "pDistrict": referralcarddetailsmaindistrictCode,
      "pMandal": CardMandalselectedvalueSend,
      "pVillage": CardVillageselectedvalueSend,
      "pHamlet": CardHamletselectedvalueSend,
      "pPincode": PINCODEtextControllertext,
      "plandmark": LandMarkControllertext,
      "cHouseNumber": CommuHouseNotextControllertext,
      "cStreet": CommStreettextControllertext,
      "cDistrict": CommuDistselectedvalueSend,
      "cMandal": CommuMandalselectedvalueSend,
      "cVillage": CommuVillageselectedvalueSend,
      "cHamlet": CommuHamletselectedvalueSend,
      "cPincode": CommPINCODEtextControllertext,
      "patientComplaint": ReferralComplaintselectedvalue,
      "severity": ReferralSeverityselectedvalue,
      "treatmentList": MultipleTreatmentsSelected,
      "investigationsList": MultipleInvestigationsSelectedString,
      "provisionalDiagnosisbyDoctor": ProvisionalDiagnosisDoctorControlletext,
      "ProvisionalDiagnosisSuggested": ProvisionalDiagnosisSymptomsControlltext,
      "categories": ReferralCategoryselectedvalue,
      "referredHospital": NetworkHospitalSelected,
      "dateOfReferral": datereferralcard,
      "dateOfReportingToHospital": ReferalDateStringValue,
      // "userId": useridValue,
      "maritialStatus": MaritalselectedvalueSend,
      "referralType": _ReferralTypequestionvaluesend,
      "callDate": CallDatevalueSend,
      "callDuration": CallDurationvaluesend,
      "transportMode": transportmodeselectedsend,
      "calltoNwhMitra": calltoNwhMitraval,
      "nwhMitraName": NWHAarogyamithranametext,
      "contactNumber": NWHAarogyamithracontactNotext,
      "referenceId": refferenceid108Controllertext
    });

    /*// working default values
    var newbody = jsonEncode(
        {
          "rationCardNo":"WAP114401000262/01",
          "name":"Marothuaoula Ganagaiah",
          "gender":"F",
          "dateOfBirth":"1991-10-01",
          "age":"29",
          "months":"4",
          "days":"5",
          "relationship":"CD16",
          "caste":"CD72",
          "occupation":"CD17011",
          "contactNo":"9885672377",
          "familyHeadName":"samba siva",
          "aadhaarNumber":"400827318296",
          "pHouseNumber":"56",
          "pStreet":"C",
          "pDistrict":"11",
          "pMandal":"CDP/28",
          "pVillage":"CDP/28/12",
          "pHamlet":"CDP/28/12/YSR-Atlur-H",
          "pPincode":"516501",
          "plandmark":"Near SRIT",
          "cHouseNumber":"56",
          "cStreet":"C",
          "cDistrict":"11",
          "cMandal":"CDP/28",
          "cVillage":"CDP/28/12",
          "cHamlet":"CDP/28/12/YSR-Atlur-H",
          "cPincode":"516501",
          "patientComplaint":"ABDOMINAL DISTENSION",
          "severity":"Mild",
          "treatmentList":"CD2200,CD2203,",
          "investigationsList":"CD2218,CD2219,",
          "provisionalDiagnosisbyDoctor":"HeadPain",
          "ProvisionalDiagnosisSuggested":"HeadPain",
          "categories":"S2",
          "referredHospital":"HS92",
          "dateOfReferral":"2021-03-10T12:13:39.106Z",
          "dateOfReportingToHospital":"2021-03-11T12:13:39.106Z",
          "userId":"GNTP84",
          "maritialStatus":"CD26",
          "callDate":"2021-03-10T12:13:39.106Z",
          "callDuration":"5",
          "transportMode":"108",
          "calltoNwhMitra":"Y",
          "nwhMitraName":"Satya Mahesh Raju",
          "contactNumber":"9876543251",
          "referenceId":"Ap23445"

        });
    */
    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response.statusCode == 200) {
      ReferralSubmitResponseList newres =
          ReferralSubmitResponseList.fromJson(json.decode(response.body));
      return newres;
    } else {
      ReferralSubmitResponseList newres =
          ReferralSubmitResponseList.fromJson(json.decode(response.body));
      return newres;
    }
  }

//==================On Bed Patient Services ======================================================================>

  /* Future getOnBedPatientVistLitDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    accesstokenValue = prefs.getString('Access_token') ?? '';
    useridValue = prefs.getString('user_id') ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/onBedDataList' + '?'+ "userId" + '=' + useridValue ;
    var response1 = await http.get(requestUrl, headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',});
    if (response1.statusCode == 200 ) {
      OnBedPatientDetailsListMain newres = OnBedPatientDetailsListMain.fromJson(json.decode(response1.body ));
      return newres;
    } else {
      ExceptionHandle newres = ExceptionHandle.fromJson(json.decode(response1.body ));
      return newres;
    }
  }*/

  /*Future getOnBedPatientVistMainDetails() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/onBedDataStatistics' + '?'+ "userId" + '=' + useridValue ;
    var response1 = await http.get(requestUrl,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',}
    );
    if (response1.statusCode == 200 ) {
      var newres = OnBedPatientDetailsMain.fromJson(json.decode(response1.body ));
      return newres;
    } else {
      var newres = OnBedPatientDetailsMain.fromJson(json.decode(response1.body ));
      return newres;
    }
  }*/

  Future getOnBedPatientVistMainDetails() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    //: http://103.249.98.139/ysraarogyamithra/nwhReferral/onBedDataStatistics

    var requestUrl = BaseUrl + 'nwhReferral/onBedDataStatistics';
    var newbody = jsonEncode({"userName": useridValue});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        // body: newbody
    );

    if (response1.statusCode == 200) {
      var newres =
          OnBedPatientDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      var newres =
          OnBedPatientDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  /*Future getOnBedPatientVistLitDetails() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/onBedDataList' + '?'+ "userId" + '=' + useridValue ;
    var response1 = await http.get(requestUrl, headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',});
    if (response1.statusCode == 200 ) {
      var newres = OnBedPatientDetailsListMainLatest.fromJson(json.decode(response1.body ));
      return newres;
    }
    else {
      ExceptionHandle newres = ExceptionHandle.fromJson(json.decode(response1.body ));
      return newres;
    }
  }*/

  Future getOnBedPatientVistLitDetails(String incrementvalue,
      { bool namebd1 = false}) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    var requestUrl = null;
    if(namebd1){
        requestUrl = BaseUrl + 'nwhReferral/onBedDataList/0/' + incrementvalue;
    }
    else{
        requestUrl = BaseUrl + 'nwhReferral/onBedDataList/' + incrementvalue + "/10";
    }


    var newbody = jsonEncode({"userName": useridValue});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        // body: newbody
    );
    if (response1.statusCode == 200) {
      OnBedPatientDetailsListMain newres =
          OnBedPatientDetailsListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getOnBedPatientVistDetails(String CaseidValue) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/onBedPatientData';
    // var newbody = jsonEncode({"userName": useridValue, "caseId": CaseidValue});
    var newbody = jsonEncode({"caseId": CaseidValue});
    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      OnBedPatientVisitDetailsMain newres =
          OnBedPatientVisitDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future<OnBedPatientSubmitResponseList> submitforOnBedPatient(
      String CaseIdNo,
      String patientName,
      String treatmentProvidedVal,
      String foodProvidedVal,
      String facilitiesVal,
      String moneyBeforeAdmVal,
      String moneyAtAdmVal,
      String moneyAfterAdmVal,
      String CollectedMoneyBeforeAdmission,
      String CollectedMoneyAtTimeAdmission,
      String CollectedMoneyAfterAdmission,
      String currentlat,
      String currentlang,
      String CameraImagefileName,
      String CameraphotoBase64,
      String GalleryImagefileNamewop,
      String GalleryphotoBase64) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/submitOnBedVisit';

    // working default values
    var newbody = jsonEncode({
      "caseId": CaseIdNo,
      "patientName": patientName,
      "treatmentProvided": treatmentProvidedVal,
      "foodProvided": foodProvidedVal,
      "facilities": facilitiesVal,
      "moneyBeforeAdm": moneyBeforeAdmVal,
      "moneyAtAdm": moneyAtAdmVal,
      "moneyAfterAdm": moneyAfterAdmVal,
      "collctAmtBefAdm": CollectedMoneyBeforeAdmission,
      "collctAmtAtAdm": CollectedMoneyAtTimeAdmission,
      "collctAmtAfAdm": CollectedMoneyAfterAdmission,
      // "userId": useridValue,
      "onbedImageLongitude": currentlat,
      "onbedImageLatitude": currentlang,
      // "onBedVisitFileName": CameraImagefileName,
      "onBedVisitFileBase64": CameraphotoBase64,
      // "moneyCollectedFileName": GalleryImagefileNamewop,
      "moneyCollectedFileBase64": GalleryphotoBase64
    });

    /*// working default values
    var newbody = jsonEncode(
       {
    "caseId":"AP2628849",
    "patientName":"CH VIJAYA ",
    "treatmentProvided":"YES",
    "foodProvided":"YES",
    "facilities":"NO",
    "moneyBeforeAdm":"YES",
    "moneyAtAdm":"YES",
    "moneyAfterAdm":"NO",
    "collctAmtBefAdm":"100",
    "collctAmtAtAdm":"200",
    "collctAmtAfAdm":"",
    "userId":"gntp86",
    "onBedVisitFileName":"baby.jpeg",
    "onBedVisitFileBase64":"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",
    "moneyCollectedFileName":"Image.jpeg",
    "moneyCollectedFileBase64":"/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBwgHBgkIBwgKCgkLDRYPDQwMDRsUFRAWIB0iIiAdHx8kKDQsJCYxJx8fLT0tMTU3Ojo6Iys/RD84QzQ5OjcBCgoKDQwNGg8PGjclHyU3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3N//AABEIAIIA0QMBIgACEQEDEQH/xAAbAAABBQEBAAAAAAAAAAAAAAAAAQIDBAUGB//EAEEQAAEEAAQEAwUFBQUJAQAAAAEAAgMRBBIhMQUTQVEiYXEUMkKBkQYjUpPRVKGxweFEU5Lw8RYkMzRDYnKCgwf/xAAZAQADAQEBAAAAAAAAAAAAAAAAAgMBBAX/xAAoEQACAgEDBAAGAwAAAAAAAAAAAQIRAwQSIRMUMUEFFSIyQlFSYWL/2gAMAwEAAhEDEQA/APIC2WIU4Gk6IFjw+rV53JxHuMyeXMtUXeB5ALiOxCqi8oKDtOyVsTTJqQ1p11KmyxxjLmcRvfRVo3Mcay2O2bZTMk3bl02FoaGi0PELJNspPqoJsG9hzNrfa1IwEP8ACKd3U5nkADJooz2JGqKaGqMlz5M8NcTkcp2tqPIW3RsJ0jIy2wNT0B2TADWoPzTEq2k0TYdSXHMPh/qosU3NTr1O47KfDwPfbgDp1SveLDXM8W/qsKV9JnRghw8jotCXDlkbJgba4fQjcJkkQADmkJefIWmP4HalvmtFjFRtMhzmZxsfJWsGMzS12ztB6/5CI8MYmtlePDdHTqVawULJMSyMOAadz5ofgpCD3clJ0fJeDRyhxBpV31zDl93otTFw5MwZsDrrdHss98RDQ/udQhC5YOLoWg+M+SrSC3K1CKJDuySSPw5u6Ym42io0a0FNI0Ck1g+89EshtyYl6GVoVGRopy2hqoyL0QKxIo7GY9E59uO3hVljYmxkvPi6BQUXPodUG0WsK0YeLmdQHHTzFKnO5z3NA27qXMXWy96Ca+NxNNGqSijbkkkRcsdkJeRN2QgWv6GBrmGjonBzgdbI808U5tO1UrWNMZF+Lprug1RvwIxge0kN17VsnRgxG607JYJMhIoWRSmjHNeGgeIrC0UmhY2h4sbKSVngGuqG/dA113SM+8NLC9JKmRuwriAWkEeSmjjaGAPFKaHI0amtVNKxj4w6PU9Qs3MpHCqtELHERgR32cpm8Pa91vd00IRC37ujvuldzcpZZFHMCi7HUFVyKTouTJQFtd3GxU+HwbXOBJHzV3CwxWJJjbLtw6hRzsLZ5C+iC6tNvJF+g6FLcVJJxK8R0Qyq+asvwpwTIi0/eSeKx+FQzMMUoqj6BX8IHYlhjefE3Vt9lrYY4bpOL8+iu+C4Q8OBodlUw7OZIWyCg4Hp9Fquw4jiLXucNdGnqFVkgyt50WYgH3aWJj5MXKdGc/Dlln4O6VzW8ih0VrE04gtGQX7h6d0wxAO8RAzbJkzllCm6MlujnOSNGd4PRW8RG0EtCk9j5eBZMbzOfXyT2kcvRk269FKU2b6JinIs1SSWHluyu690xKSdlcGypYjX1TGsJNUpY2HMARpdlYZESJhDSfdsXr6pXhwizNsNP8VYw7A9j3EimqvNJUXLvwg6KbZ0qKUbZW5j/wAZQmoRRG0ObopQTSY1zfiapGtzHRwpNQISr9VPCXNeKFkeVqNrSNS35q1AWloB8Lwfe6EdkUUguRzySDmFfJQxyFjgRr2V/DFtP5pzVqWE0SNdlDNhQQZMMCWX7p1KVHRKLaUkxYqkcb6aqxHTBqSNdhraoMcd6IrqrEbw97aId3orHEfHlS8ms1kcmHMjOjTYrqo8IGSRPJ1eBsd/knQyCIUzTvrpSqg1K5oBDCdXAbJEjtlkiqZcOElgeCNGHcOPRTRMjlDWuPjy36pntkUcYax5d0spYMLzsmIiflo+KgdCld1yWio3UOSOZjueyMhocQCnTRyMfcBPugkEa/JO4hGc0MpYQQen8VdwvNlJdmjMRFWTraN3FmrHc3EpTOdPhXOIyyCrvckdUzDYmP2ZjZvBrqd9lpzQxPIEbhnLfdvos7AYblYxzXuiAB0a8WiLTQuSEo5Fz5KnEWAPBA1vcKu8tLw0AuFfRafFIHNskU4iz6LNiiOcHJfroni+Dmy45KfBVnGxI6hbXG4mR4SBrRplH8FUxcLXZKY3QfCbV3H5p8HhiRWlUsm7cTcOPbDIn5oxI8O14LnaNbRdr0VbEO5ry43R6dlo42FzY8rW5e6z2Rm6KunfJ5mWLX0jWRkNBSW5pqib7dlZd4QANVE+SgQOvZZuDpVyPnkYyKmhoLhrl0Wa/Uqw4E7qJzaRRPJLcQ0eyFJSEEeR2RKGqz7OUcgprLbGQtLhp0CmY/W/dKdySnCFHBqTQW1zdRr5FJFLJG8UbbexUghKdyCt4H58obK8SOvUjzUbWZXZgVYEBTuQ6keAabI24qUCtKVjmscBRo9lGIK6I5WXXospDKUl5DFMdo6rJ3pWcBjJIjWc+lqB00LQBJKxlDYu3VCTikAdbRI89yALWNxrk1ZXCW6LO1w4Zj2GLEMDJauwfD9VnY3Euw7eWyNrS0+FzViM+0xZGGMwxPc30VeXjgkkJML6vqRa54qKZ2Zdduiq8nRR4+GaBwla2OVgBBANvKdw3Gw88+1RhwIolcyzisQdZjeBeiuYfFYV0rXiRpPRt0q1CuCEdXNyVvwdefZHYV+TLlafiNaKCXh0eJiD8FM3mD/pkgX6LHmxEk9AOyhuwanYGWTCziTVw6hxKl0qVpnoLWKbqS4FdBJFIWvFa6hWWuLMOx0mrWkkBa0Yw+Pa0sBDh8JGqqcZuJkLIti/xdr21/opvJb5OlYKg3B8GTjHtfC11BpBpx7lZUoy0Rp1Wpj6aWxsc37v52VmTgkhtFUUzzs+L6iEEu2Q5vkr0cTIYSXNt52CjEMjhmIACFLkSWDhFLLm0AUbmd1bmytFWFBV6gFPuOaWOmRZQhSZT+EoS2xdqNpuF0ThgwtQQhPEYHRT6h6K05lexDsgYPyWwIgeieIRa3qjdsjHGDropG4O+i1xCCpWYcdljzDLSoxxgT2ThgT2W9HhwdKUwwzRuEncD9ojj+L5eHYQzuZZumg6arlMXjZsSfvXANHwjQLpPtxK+XFx4GOJ4EYzl5do70HksHDRcwt9mbGwtOrpHCr+eyqpto8fUusjjHwUSNNkZb3+i0sO9skeWZjeR1cBZvt/qrjeHxuPMaaGYAHo47m/r5JJSEx4tzox/ZjodUvs5uqNrqcFwppiEjcuWwCA6yb615KTG8LYebJZLA7TMA0nzpQ6yuju7GW2zjTHRINnXZIBWwO63hw5mV0hAysILjejQdNdfNUsU9seZmHA5QPiJrf1G9q8ZWcOTG4sqYXGz4OTmYeSu4IsH5LreB4kcUge54DZGEAgLmC2o+ZLy5WENHgf7t7fNX/slM+Hi4w7I3SNnoHI73fMhM3Q+nm4zSfg6mKB7XAxA6dloRGMtBxAzPs3oPCrZw3hGVun71dHDsPh8Pzpqcas2VzznFrk9zCskJVBnJcXha4ukbFmvXVYseDncwShuRl9d12+JxTCA2GDfXUaLLxUE0r7LaA7mlFZ6dI756Let03yYMbXtJL9T0sJZWPc23uq+5/ktNvDHOdbhXbXZWY+EwWOZJfrSsspxy0/o5gwszW4gjy1SPFCmM09CuwOAwEI96/K/wBFnYz2WMHK0J1mTOaekcUc5T/wH6IWl7RB+EIT7zl6JvCuycAOy889qxNf8zP+a79UoxWI/aZ/zXfqm6Qsdf8A0eihOBAXnQxOI/aZ/wA136pwxE/Web8wrOiP8w/yejsolWY2+S8ybPN/fzfmFSNmn/aZvzHLO2f7GXxD/J6nHHY7JZW5V5i2Sc/2mb8wqxGZif8Ajyn1eUvav9lY61P0ehNha92ZzRmqs1C69VzM32KZzHOOLlex1k5xmN/KtFRhbK7eZ/8AiKtxwv6zO+qOk4+xpRx5vKD/AGMfy5Hc1spbHlYHNIy+em/pRVCPgXEcG+My4UgPNMI1Dv0OnYLYjY4byuIV7CvIcPGSR5pJp/srj0kE7RvfZHhjZJ4Y+JQmJjo8rXD4hat/a3hMcOKbHwZmfK113rWnf/VZWKxskHCsS9j3ZhC47+SZwfGy4jgmFkdI4ufHmLidyuDZIv0pPN93rwchL9muK4yZ4iwjcuwfIcrQP8+quQfYDEAMfLjgyQWC1gvKPXS/VbuIdLfhlcD1pxWfPLiReXFSj0kK7IKdUiWTRY27fJBD/wDm8Ryskxkxb1prRfoei1uGfZXA8GLvZ2kyGgZHuzH+ixHy4zpjZ/zSqs8+OF/75iPzXfqm6WWX5Eo48OJ2onb+z0CL3TXSchhzO09V51LisaP7biPlK79VVkxGLOjsXOf/AKu/Vb2k2vuMethGV7WeiSY1tUMo9CVRknAsF2h7PK4F0+I64mf8wqN08/7RL83lJ2Ml+RR/F4eoM75roCdaN+ZP80omwrLAb60vPTicR+0TfmFMOJn6zzH1kKOzl+zPnMP4HoMmIw1e5frqqOIxMN0I4x8guIdPN/fS/wCM/qm82XrLIf8A2KdaRr2Rn8YT/E7D2iLtH9QlXG8yT+8f/iKE3bP9kfmkf4jQnBMtKCV2HjpkopOBCiCcEDJkzSFI1wVYuDdS4IGIi/EEWhlIvNeOtKxG9oO9fRZPtsTdLcfknN4ixvwv/cjch1ko6CCU9ifRW2TgAakeoI/kuaZxaFo1jcT/AOI/VDuNBoJiicD5mgkdHTDU17OuZL4c16dD3UJ4th8M882Vo16brjJuKYuXQzOaD+HQqrnJNkknuVCSsr37X2o7nHfajCSYOSCMvJe0t201CbwT7TYTCcOiw85IdG2rykriQ5LzEnSXgz5hk37+D0eL7ScNxNgThrv+/RE07X6sdY3sahebF6khxeIhP3cr2jteieMaHfxOUlUkdu+faz/FVJpx0r6rn2cYnA8bGvPUpTxkneGvR39FdNHPPVX7NKR47/vUDnt6Ki7iTTu1/wBUw45h+F31T7kc8sllt7vVROdqq/tcfYhKJ43fHRRaJ7iUkJpKS2nYppQZuAlNKCkJQK2CEloQYAQXgDUqsXFJ66pN4Exnr3QmOleepTEJG2AIQhYAIQhAAE5NRaDU6HISWlQMCEItYaCElotaLYp2TUIQZYIQhBgIQhACtcW+6SPJPEzhvqo0LbYFgStPVLYOxCradkA0m3gWUKvmPdCN4CIQhIAIQhAAhCEACEIQAIQhAChKhCB0CQoQgxiIQhAoIQhAAhCEACEIQAIQhAAhCEACEIQB/9k="

}
);
    */
    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response.statusCode == 200) {
      OnBedPatientSubmitResponseList newres =
          OnBedPatientSubmitResponseList.fromJson(json.decode(response.body));
      return newres;
    } else {
      OnBedPatientSubmitResponseList newres =
          OnBedPatientSubmitResponseList.fromJson(json.decode(response.body));
      return newres;
    }
  }

  //=========================================Aasara Patient A/C Update==============================================================

  /*Future getAasaraACUpdateUHIDDetails(String  UHIDnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/nwhAsaraCases' + '?' + "uhid" + '=' + UHIDnumber + "&empId" + '=' + useridValue ;
    var response1 = await http.get(requestUrl, headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',});
    if (response1.statusCode == 200 ) {
      AasaraAcUpdateDetailsDisplayMain newres = AasaraAcUpdateDetailsDisplayMain.fromJson(json.decode(response1.body ));
      return newres;
    } else {
      ExceptionHandle newres = ExceptionHandle.fromJson(json.decode(response1.body ));
      return newres;
    }
  }*/

  Future getAasaraACUpdateUHIDDetails(String UHIDnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/nwhAsaraCases';
    // var newbody = jsonEncode({"userName": useridValue, "uhid": UHIDnumber});
    var newbody = jsonEncode({"uhid": UHIDnumber});
    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    if (response1.statusCode == 200) {
      AasaraAcUpdateDetailsDisplayMain newres =
          AasaraAcUpdateDetailsDisplayMain.fromJson(
              json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getAasaraACUpdateByCaseIdDetails(String Casenumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/nwhAsaraCases';
    var newbody = jsonEncode({"caseId": Casenumber});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    print("response1.statusCode getAasaraACUpdateByCaseIdDetails: ${response1.statusCode}");
    if (response1.statusCode == 200) {
      AasaraAcUpdateDetailsDisplayMain newres =
          AasaraAcUpdateDetailsDisplayMain.fromJson(
              json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getAasaraACUpdateByCardNoDetails(String Cardnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/nwhAsaraCases';
    var newbody = jsonEncode({ "cardNo": Cardnumber});
    // var newbody = jsonEncode({"userName": useridValue, "cardNo": Cardnumber});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      AasaraAcUpdateDetailsDisplayMain newres =
          AasaraAcUpdateDetailsDisplayMain.fromJson(
              json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  /*Future getAasaraACUpdateByCardNoDetails(String  Cardnumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/nwhAsaraCases' + '?' + "cardNo" + '=' + Cardnumber + "&empId" + '=' + useridValue ;
    var response1 = await http.get(requestUrl, headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',});
    if (response1.statusCode == 200 ) {
      AasaraAcUpdateDetailsDisplayMain newres = AasaraAcUpdateDetailsDisplayMain.fromJson(json.decode(response1.body ));
      return newres;
    } else {
      ExceptionHandle newres = ExceptionHandle.fromJson(json.decode(response1.body ));
      return newres;
    }
  }*/

  Future getAasaraACUpdateByCaseIdDetailsForEdit(String Casenumber) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/nwhAsaraCases';
    // var newbody = jsonEncode({"userName": useridValue, "caseId": Casenumber});
    var newbody = jsonEncode({"caseId": Casenumber});
    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      AasaraAcUpdateDetailsDisplayMainForEdit newres =
          AasaraAcUpdateDetailsDisplayMainForEdit.fromJson(
              json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getAasaraACUpdateGetFamilyDetails(String Caseid) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/nwhAsaraFamilyDetails';
    // var newbody = jsonEncode({"userName": useridValue, "caseId": Caseid});
    var newbody = jsonEncode({"caseId": Caseid});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      AasaraAcUpdateGetFamilyDetailsMain newres =
          AasaraAcUpdateGetFamilyDetailsMain.fromJson(
              json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

// http://103.249.98.139/ysrmitfeedback/miscellaneous/getBankDetails?empId=gntp84

  Future getAasaraACUpdateGetBankDetails() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'miscellaneous/getBankDetails';
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      AasaraAcUpdateGetBankDetailsMain newres =
          AasaraAcUpdateGetBankDetailsMain.fromJson(
              json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  //http://103.249.98.139/ysrmitfeedback/miscellaneous/getBankDetails?empId=gntp84&bankName=CATHOLIC SYRIAN BANK LIMITED
  Future getAasaraACUpdateGetBranchDetails(String BanknameVal) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl +
        'miscellaneous/getBankDetails' +
        '?' +
        "bankName" +
        '=' +
        BanknameVal;
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      AasaraAcUpdateGetBranchDetailsMain newres =
          AasaraAcUpdateGetBranchDetailsMain.fromJson(
              json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  //http://103.249.98.139/ysraarogyamithra/miscellaneous/getBankDetails?ifscCode=ALLA0212475

  Future getbankbranchDetailsfromifsc(String ifsccodeval) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl +
        'miscellaneous/getBankDetails' +
        '?' +
        "ifscCode" +
        '=' +
        ifsccodeval;
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      AasarabankbranchFromIfscMain newres =
          AasarabankbranchFromIfscMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  // http://103.249.98.139/ysrmitfeedback/miscellaneous/getBankDetails?empId=gntp84&bankName=CATHOLIC SYRIAN BANK LIMITED&branchName=HYDERABAD-000201
  Future getAasaraACUpdateGetIFSCDetails(
      String BanknameVal, String BranchnameVal) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl +
        'miscellaneous/getBankDetails' +
        '?' +
        "bankName" +
        '=' +
        BanknameVal +
        "&branchName" +
        '=' +
        BranchnameVal;
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      AasaraAcUpdateGetIFSCDetailsMain newres =
          AasaraAcUpdateGetIFSCDetailsMain.fromJson(
              json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future<AasaraAcCaptureSubmitResponseList> submitforAasaraACUpdate(
      String CaseidNo,
      String AccountHoldersendvalue,
      String AccountHolderNamesendvalue,
      String FatherOrHusbandTextval,
      String AccountNoTextval,
      String Bankselectedval,
      String Branchselectedval,
      String IFSCselectedval,
      String RemarksTextval,
      String CardNoRation,
      String GalleryImagefileNamewop,
      String GalleryphotoBase64) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'nwhReferral/submitNwhAsara';

    // working default values
    var newbody = jsonEncode({
      "caseId": CaseidNo,
      "acHolderType": AccountHoldersendvalue,
      "acHolderName": AccountHolderNamesendvalue,
      "fatherHusbandName": FatherOrHusbandTextval,
      "accountNo": AccountNoTextval,

      "bankName": Bankselectedval,
      "bankBranch": Branchselectedval,
      "iFSCCode": IFSCselectedval,

      "remarks": RemarksTextval,
      "rationCardNo": CardNoRation,
      "userId": useridValue,
      // "asaraFileName": GalleryImagefileNamewop,
      "asaraFileBase64": GalleryphotoBase64
    });

    /* // working default values
    var newbody = jsonEncode(
        {
          "caseId":"AP2583077",
          "acHolderType":"S",
          "acHolderName":"CHADALAWADA RAMYA",
          "fatherHusbandName":"VIRAT KOHLI",
          "accountNo":"541234872111",
          "bankName":"State Bank of India",
          "bankBranch":"Marathahalli",
          "iFSCCode":"SBIN0042560",
          "remarks":"please update",
          "rationCardNo":"YAP0541011A0226/04",
          "userId":"GNTP84",
          "asaraImageName":"baby.jpg",
          "asaraImage":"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"
        }
    );*/

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response.statusCode == 200) {
      AasaraAcCaptureSubmitResponseList newres =
          AasaraAcCaptureSubmitResponseList.fromJson(
              json.decode(response.body));
      return newres;
    } else {
      AasaraAcCaptureSubmitResponseList newres =
          AasaraAcCaptureSubmitResponseList.fromJson(
              json.decode(response.body));
      return newres;
    }
  }

  // ================================================Patient Discharge Feedback=========================================>

//http://103.249.98.139/ysraarogyamithra/nwhReferral/dischargeFeedbackList
//http://103.249.98.139/ysraarogyamithra/nwhReferral/dischargeFeedbackList

  Future getdischargefeedbacklist(String loadmoreval) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // var requestUrl = BaseUrl + 'nwhReferral/getReferredCases' ;
    var requestUrl = BaseUrl +
        'nwhReferral/dischargeFeedbackList' +
        "/" +
        loadmoreval +
        "/10";

    // working default values
    var newbody = ({
      "userName": useridValue,
    });

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        encoding: Encoding.getByName('utf-8'),
        // body: newbody
    );

    print("response.statusCode: ${response.statusCode}");
    if (response.statusCode == 200) {
      DistFeedListMain newres =
          DistFeedListMain.fromJson(json.decode(response.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response.body));
      return newres;
    }
  }

  Future getdischargefeedbackdetails(String Patientid) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // var requestUrl = BaseUrl + 'nwhReferral/getReferredCases' ;
    var requestUrl = BaseUrl + 'nwhReferral/dischargeFeedbackList/0/10';

    // working default values
    // var newbody = ({"userName": useridValue, "patientid": Patientid});
    var newbody = ({"patientid": Patientid});
    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        encoding: Encoding.getByName('utf-8'),
        body: newbody);
    if (response.statusCode == 200) {
      DistFeedDetailsMain newres =
          DistFeedDetailsMain.fromJson(json.decode(response.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response.body));
      return newres;
    }
  }

  Future submitformforpatientdischargefeed(
      String caseId,
      String timeForBedAllocation,
      String isAarogyaMitraHelp,
      String freeServices,
      String totalmoneyCollected,
      String consurgAmtval,
      String medAmtval,
      String invAmtval,
      String referredToOtherHosp,
      String medicationFree,
      String freeLabServices,
      String mithraServicesSatisfaction,
      String doctorServices,
      String nurseServices,
      String timeFoodServices,
      String toiletNeatnessServices,
      String paramedicServices,
      String houseKeepWardboyServices,
      String remarks,
      String geCodeLatitude,
      String geCodeLongitude,
      String feedbackBase64,
      String moneyCollectedFileBase64) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    //  http://103.249.98.139/ysraarogyamithra/nwhReferral/submitPatientFeedBack

    var requestUrl = BaseUrl + 'nwhReferral/submitPatientFeedBack';
    var newbody = jsonEncode({
      "caseId": caseId,
      "timeForBedAllocation": timeForBedAllocation,
      "isAarogyaMitraHelp": isAarogyaMitraHelp,
      "freeServices": freeServices,
      "moneyCollected": totalmoneyCollected,
      "referredToOtherHosp": referredToOtherHosp,
      "medicationFree": medicationFree,
      "freeLabServices": freeLabServices,
      "mithraServicesSatisfaction": mithraServicesSatisfaction,
      "doctorServices": doctorServices,
      "nurseServices": nurseServices,
      "timeFoodServices": timeFoodServices,
      "toiletNeatnessServices": toiletNeatnessServices,
      "paramedicServices": paramedicServices,
      "houseKeepWardboyServices": houseKeepWardboyServices,
      // "userId": useridValue,
      "consurgAmt": consurgAmtval,
      "medAmt": medAmtval,
      "invAmt": invAmtval,
      "remarks": remarks,
      "geCodeLatitude": geCodeLatitude,
      "geCodeLongitude": geCodeLongitude,
      "feedbackBase64": feedbackBase64,
      "moneyCollectedFileBase64": moneyCollectedFileBase64
    });

    /*

     // working default values
    var newbody = jsonEncode(
        {
          "caseId":"AP0672326",
    "timeForBedAllocation":"R01",
    "isAarogyaMitraHelp":"R05",
    "freeServices":"R06",
    "moneyCollected":"",
    "referredToOtherHosp":"R09",
    "medicationFree":"R11",
    "freeLabServices":"R12",
    "mithraServicesSatisfaction":"R14",
    "doctorServices":"R19",
    "nurseServices":"R26",
    "timeFoodServices":"R31",
    "toiletNeatnessServices":"R36",
    "paramedicServices":"R41",
    "houseKeepWardboyServices":"R45",
    "userId":"gntp84",
    "remarks":"test remarks",

    "geCodeLatitude":"30.0",

    "geCodeLongitude":"30.0",
    "feedbackBase64": "" ,
    "moneyCollectedFileBase64": ""

        });*/
  print(feedbackBase64);
    print("newbody: ${jsonDecode(newbody)}");

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    // print(response.);
    if (response.statusCode == 200) {
      PDischargeFeedBean newres =
          PDischargeFeedBean.fromJson(json.decode(response.body));
      return newres;
    } else {
      PDischargeFeedBean newres =
          PDischargeFeedBean.fromJson(json.decode(response.body));
      return newres;
    }
  }

  // ============================================SAM Patient Discharge Feedback=========================================>

//https://uat.ysraarogyasri.ap.gov.in/ysraarogyamithra/nwhReferral/dischargeFeedbackList/0/10

  Future getdischargefeedbacklistSam(String loadmoreval) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // var requestUrl = BaseUrl + 'nwhReferral/getReferredCases' ;
    var requestUrl = BaseUrl +
        'nwhReferral/dischargeFeedbackList' +
        "/" +
        loadmoreval +
        "/10";

    // working default values
    var newbody = ({
      "userName": useridValue,
    });

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        encoding: Encoding.getByName('utf-8'),
        // body: newbody
    );
    if (response.statusCode == 200) {
      DistFeedListMain newres =
          DistFeedListMain.fromJson(json.decode(response.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response.body));
      return newres;
    }
  }

  Future getdischargefeedbackdetailsSAM(String Patientid) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // var requestUrl = BaseUrl + 'nwhReferral/getReferredCases' ;
    var requestUrl = BaseUrl + 'nwhReferral/dischargeFeedbackList/0/10';

    // working default values
    var newbody = ({"patientid": Patientid});

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        encoding: Encoding.getByName('utf-8'),
        body: newbody);
    if (response.statusCode == 200) {
      DistFeedDetailsMain newres =
          DistFeedDetailsMain.fromJson(json.decode(response.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response.body));
      return newres;
    }
  }

  Future submitformforpatientdischargefeedSAM(
    String caseId,
    String freeServicesval,
    String hospitalServiceSatisfactionval,
    String mithraServiceSatisfactionval,
    String communicationAmtCollval,
    String labDiagnosticsAmtCollval,
    String medicineAmtCollval,
    String operationsAmtCollval,
    String aarogyamithraAmtColl,
    String otherHospStaffAmtCollval,
    String totalAmtCollval,
    String doctorServicesval,
    String nurseServicesval,
    String timeFoodServicesval,
    String hospitalSaniNeatnessServicesval,
    String otherHospStaffServicesval,

    /*String geCodeLatitude,
      String geCodeLongitude,*/

    String feedbackBase64,
    // String moneyCollectedFileBase64,
    List<String> moneyCollectedFileBase64,
    String videoFileBase64val,
  ) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    //  http://103.249.98.139/ysraarogyamithra/nwhReferral/submitPatientFeedBack

    //https://uat.ysraarogyasri.ap.gov.in/ysraarogyamithra/nwhReferral/postPatientDisFeedback

    var requestUrl = BaseUrl + 'nwhReferral/postPatientDisFeedback';
    var newbody = jsonEncode({
      "caseId": caseId,
      "freeServices": freeServicesval,
      "hospitalServiceSatisfaction": hospitalServiceSatisfactionval,
      "mithraServiceSatisfaction": mithraServiceSatisfactionval,
      "communicationAmtColl": communicationAmtCollval,
      "labDiagnosticsAmtColl": labDiagnosticsAmtCollval,
      "medicineAmtColl": medicineAmtCollval,
      "operationsAmtColl": operationsAmtCollval,
      "aarogyamithraAmtColl": aarogyamithraAmtColl,
      "otherHospStaffAmtColl": otherHospStaffAmtCollval,
      "totalAmtColl": totalAmtCollval,
      "doctorServices": doctorServicesval,
      "nurseServices": nurseServicesval,
      "timeFoodServices": timeFoodServicesval,
      "hospitalSaniNeatnessServices": hospitalSaniNeatnessServicesval,
      "otherHospStaffServices": otherHospStaffServicesval,
      "crtUsr": useridValue,
      "feedBackFileBase64": feedbackBase64,
      "moneyCollectedFileBase64": moneyCollectedFileBase64,
      "videoFileBase64": videoFileBase64val
    });

// worked without SAM
    /*{
      "caseId": caseId,
    "timeForBedAllocation": timeForBedAllocation,
    "isAarogyaMitraHelp": isAarogyaMitraHelp,
    "freeServices": freeServices,
    "moneyCollected": totalmoneyCollected,
    "referredToOtherHosp": referredToOtherHosp,
    "medicationFree": medicationFree,
    "freeLabServices": freeLabServices,

    "mithraServicesSatisfaction": mithraServicesSatisfaction,
    "doctorServices": doctorServices,
    "nurseServices": nurseServices,
    "timeFoodServices": timeFoodServices,
    "toiletNeatnessServices": toiletNeatnessServices,
    "paramedicServices":paramedicServices,
    "houseKeepWardboyServices": houseKeepWardboyServices,
    "userId": useridValue,
    "consurgAmt": consurgAmtval,
    "medAmt": medAmtval,
    "invAmt": invAmtval,
    "remarks": remarks,
    "geCodeLatitude": geCodeLatitude,
    "geCodeLongitude": geCodeLongitude,
    "feedbackBase64": feedbackBase64 ,
    "moneyCollectedFileBase64": moneyCollectedFileBase64

    });*/

    /*

     // working default values
    var newbody = jsonEncode(
        {
          "caseId":"AP0672326",
    "timeForBedAllocation":"R01",
    "isAarogyaMitraHelp":"R05",
    "freeServices":"R06",
    "moneyCollected":"",
    "referredToOtherHosp":"R09",
    "medicationFree":"R11",
    "freeLabServices":"R12",
    "mithraServicesSatisfaction":"R14",
    "doctorServices":"R19",
    "nurseServices":"R26",
    "timeFoodServices":"R31",
    "toiletNeatnessServices":"R36",
    "paramedicServices":"R41",
    "houseKeepWardboyServices":"R45",
    "userId":"gntp84",
    "remarks":"test remarks",

    "geCodeLatitude":"30.0",

    "geCodeLongitude":"30.0",
    "feedbackBase64": "" ,
    "moneyCollectedFileBase64": ""

        });*/

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response.statusCode == 200) {
      PDischargeFeedBean newres =
          PDischargeFeedBean.fromJson(json.decode(response.body));
      return newres;
    } else {
      PDischargeFeedBean newres =
          PDischargeFeedBean.fromJson(json.decode(response.body));
      return newres;
    }
  }

  //========================= Procedure Search=======================================>

//http://103.249.98.139/ysraarogyamithra/miscellaneous/getProcedure/asri

  Future getProcedurelist(String schemetype) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'miscellaneous/getProcedure/' + schemetype;

    /* // working default values
    var newbody = (
        {
          "category": "",
          "subCategory": "",
          "procedure": "",
          "asaraFlag": "",
          "procedureType": ""
        });*/

    final response = await http.get(
      Uri.parse(requestUrl),
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
        'Accept': 'application/json',
        'Authorization': 'Bearer $accesstokenValue',
      },
      // encoding: Encoding.getByName('utf-8'),
    );
    if (response.statusCode == 200) {
      ProcedureListMain newres =
          ProcedureListMain.fromJson(json.decode(response.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response.body));
      return newres;
    }
  }

  Future ProcedureCategoryList(String schemetype) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl + 'miscellaneous/getCategory/' + schemetype;
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      ProcedurecategoryListMain occupationrefres =
          ProcedurecategoryListMain.fromJson(json.decode(response1.body));
      return occupationrefres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future GetProcedureSubCategoryList(
      String schemetype, String categorycode) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    var requestUrl = BaseUrl +
        'miscellaneous/getSubCategory/' +
        schemetype +
        "/" +
        categorycode;
    // var proccateurl = BaseUrl + 'miscellaneous/getSubCategory/asri/S7'  ;
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });
    if (response1.statusCode == 200) {
      ProceduresubcategoryListMain occupationrefres =
          ProceduresubcategoryListMain.fromJson(json.decode(response1.body));
      return occupationrefres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getProcedurelistwithfilters(
      String schemetype,
      String Loadmoreval,
      String categorytype,
      String subcategorytype,
      String aasaraflag,
      String proceduretype) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // http://103.249.98.139/ysraarogyamithra/miscellaneous/getProcedure/asri?category=&subCategory=&asaraFlag=&procedureType=
    //http://10.10.223.147/ysraarogyamithra/miscellaneous/getProcedure/asri/0/10?category=S7&subCategory=S7.11&procedure=S7.11.18&asaraFlag=Y&procedureType=IP,ST,DC

    var requestUrl = BaseUrl +
        'miscellaneous/getProcedure/' +
        schemetype +
        "/" +
        Loadmoreval +
        "/" +
        "10" +
        "?" +
        "category=" +
        categorytype +
        "&subCategory=" +
        subcategorytype +
        "&asaraFlag=" +
        aasaraflag +
        "&procedureType=" +
        proceduretype;

    /* // working default values
    var newbody = (
        {
          "category": "",
          "subCategory": "",
          "procedure": "",
          "asaraFlag": "",
          "procedureType": ""
        });*/

    final response = await http.get(
      Uri.parse(requestUrl),
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
        'Accept': 'application/json',
        'Authorization': 'Bearer $accesstokenValue',
      },
      // encoding: Encoding.getByName('utf-8'),
    );
    if (response.statusCode == 200) {
      ProcedureListMain newres =
          ProcedureListMain.fromJson(json.decode(response.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response.body));
      return newres;
    }
  }

//================== Discharged Patients======================================================================>

  Future getDischargedPatientsMainDetails() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    //http://103.249.98.139/ysraarogyamithra/nwhReferral/getDischargeListStatistics
    //: http://103.249.98.139/ysraarogyamithra/nwhReferral/onBedDataStatistics

    var requestUrl = BaseUrl + 'nwhReferral/getDischargeListStatistics';
    var newbody = jsonEncode({"userName": useridValue});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        // body: newbody
    );

    // print("response1.statusCode: ${response1.statusCode}");
    if (response1.statusCode == 200) {
      var newres =
          DischargePatientDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      var newres =
          DischargePatientDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getDischargedPatientsMainDetailswithdate(String seldateval) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    //http://103.249.98.139/ysraarogyamithra/nwhReferral/getDischargeListStatistics
    //: http://103.249.98.139/ysraarogyamithra/nwhReferral/onBedDataStatistics
    //http://103.249.98.139/ysraarogyamithra/nwhReferral/getDischargeListStatistics?dischargeDt=21/06/2022

    var requestUrl = BaseUrl +
        'nwhReferral/getDischargeListStatistics?dischargeDt=' +
        seldateval;
    var newbody = jsonEncode({"userName": useridValue});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        // body: newbody
    );

    if (response1.statusCode == 200) {
      var newres =
          DischargePatientDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      var newres =
          DischargePatientDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getDischargedPatientsListDetails(
      String incrementvalue, String Dischargedate) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    //http://103.249.98.139/ ysraarogyamithra/nwhReferral/getDischargeList /0/10
    var requestUrl =
        BaseUrl + 'nwhReferral/getDischargeList/' + incrementvalue + "/10";
    var newbody =
        jsonEncode({"dischargeDt": Dischargedate});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    print("response1.statusCode DischargedPatientsPatientDetailsListMain: ${response1.statusCode}");
    if (response1.statusCode == 200) {
      DischargedPatientsPatientDetailsListMain newres =
          DischargedPatientsPatientDetailsListMain.fromJson(
              json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getDischargedpatientVistDetails1(String PatientIdNo) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    //http://103.249.98.139/ ysraarogyamithra/nwhReferral/getDischargeList /0/10

    var requestUrl = BaseUrl + 'nwhReferral/getDischargeList/0/10';
    var newbody =
        jsonEncode({"patientId": PatientIdNo});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      DischargedPatientVisitDetailsMain newres =
          DischargedPatientVisitDetailsMain.fromJson(
              json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future<DischargedPatientSubmitRes> submitforDischargedPatient(
    String caseidval,
    /*String CameraphotoBase64,
      String acknowlegdeCameraphotoBase64,
      String ConsentCameraphotoBase64,
      String ConfirmationCameraphotoBase64*/
  ) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    //http://103.249.98.139/ysraarogyamithra/nwhReferral/submitDischargeLetter

    var requestUrl = BaseUrl + 'nwhReferral/submitDischargeLetter';

    // working default values
    var newbody = jsonEncode({
      // "userName": useridValue,
      "caseId": caseidval,
      /*"dischargeLetterAttach": CameraphotoBase64,
      "dischargeLetterAckAttach": acknowlegdeCameraphotoBase64,
      "consentLetterAttach": ConsentCameraphotoBase64,
      "confirmationLetterAttach": ConfirmationCameraphotoBase64*/
    });

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response.statusCode == 200) {
      DischargedPatientSubmitRes newres =
          DischargedPatientSubmitRes.fromJson(json.decode(response.body));
      return newres;
    } else {
      DischargedPatientSubmitRes newres =
          DischargedPatientSubmitRes.fromJson(json.decode(response.body));
      return newres;
    }
  }

//  ===========> Medco Attachments ===============>

  Future getMedcoPatientVistMainDetails(String myspecialitytypeval) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    //:https://uat.ysraarogyasri.ap.gov.in/ysraarogyamithra/miscellaneous/medcoNotAttachedCounts

    var requestUrl =
        BaseUrl + 'miscellaneous/medcoNotAttachedCounts/' + myspecialitytypeval;
    var newbody = jsonEncode({"userName": useridValue});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        // body: newbody
    );

    if (response1.statusCode == 200) {
      var newres =
          MedcoAttachmentsDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      var newres =
          MedcoAttachmentsDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getMedcoPatientVistList(String incrementvalue, String hospitalidsend,
      String statuscodeval, String patientidval) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // https://uat.ysraarogyasri.ap.gov.in/ysraarogyamithra/miscellaneous/caseDtlsBasedOnStatus/CD15667/HS80/0/10

    var requestUrl = BaseUrl +
        'miscellaneous/caseDtlsBasedOnStatus/' +
        statuscodeval +
        '/' +
        hospitalidsend +
        '/' +
        incrementvalue +
        "/10";
    var newbody =
        // jsonEncode({"userName": useridValue, "patientId": patientidval});
    jsonEncode({"patientId": patientidval});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      MedcoPatientDetailsListMain newres =
          MedcoPatientDetailsListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future getMedcoPatientVistDetails(
      String ststusidValue, String patientidValue) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // https://uat.ysraarogyasri.ap.gov.in/ysraarogyamithra/miscellaneous/getSingleCaseData

    var requestUrl = BaseUrl + 'miscellaneous/getSingleCaseData';
    var newbody = jsonEncode({
      // "userName": useridValue,
      "status": ststusidValue,
      "patientId": patientidValue
    });

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response1.statusCode == 200) {
      OnBedPatientVisitDetailsMain newres =
          OnBedPatientVisitDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future<OnBedPatientSubmitResponseList> submitforMedcoPatientdata(
      String CaseIdNo,
      String patientName,
      String hospitalidval,
      String ststusflagval,
      String currentlat,
      String currentlang,
      String caseAttch1FileBase64val,
      String caseAttch2FileBase64val,
      String caseAttch3FileBase64val) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // https://uat.ysraarogyasri.ap.gov.in/ysraarogyamithra/nwhReferral/saveCaseAttchs

    var requestUrl = BaseUrl + 'nwhReferral/saveCaseAttchs';

    // working default values
    var newbody = jsonEncode({
      "patientId": CaseIdNo,
      "patientName": patientName,
      // "userId": useridValue,
      "hospId": hospitalidval,
      "imageLongitude": currentlat,
      "imageLatitude": currentlang,
      "caseAttchType": ststusflagval,
      "caseAttch1FileBase64": caseAttch1FileBase64val,
      "caseAttch2FileBase64": caseAttch2FileBase64val,
      "caseAttch3FileBase64": caseAttch3FileBase64val
    });

    /*  working default values
    var newbody = jsonEncode(
       {
       "caseId": "AP2685321",
       "patientName": "SABERUNNISA",
       "userId": "medco1_ggh_gnt",
       "hospId": "HS69",
       "imageLongitude": "76.034460",
       "imageLatitude": "15.121099",
       "caseAttchType": "CD15705",
       "caseAttch1FileBase64":"/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBxMTEhUTExMVFhUWGRsZGBgYGR0aGxkfGBcXGB0aGBgYHSggGholHRgXIjEhJSkrLi4uGCAzODMtNygtLisBCgoKDg0OGxAQGy8mICYyLS8vNS0tLS0tMC0tLS0tLS0tLy0tLS0tLS0tLS0vLS0tLS0tLy0tLS0tLS0tLS0tLf/AABEIAMIBAwMBIgACEQEDEQH/xAAcAAACAwEBAQEAAAAAAAAAAAAEBQADBgIBBwj/xABAEAABAgQEBAMHAgQEBQUAAAABAhEAAwQhBRIxQVFhcYEikaEGEzKxwdHwQuEUI1LxFTNikgckcoLCNENT0uL/xAAaAQACAwEBAAAAAAAAAAAAAAADBAECBQAG/8QAMxEAAQQBAwIDBgUEAwAAAAAAAQACAxEhBBIxE0EiMlEFYXGBkfAUobHB0SMzQlJy4fH/2gAMAwEAAhEDEQA/AAcSq1pd+fq32hNTvNnJSSwJDnrdo0tfPSm1g+xOnQQHmlTMqSL7Hh31EeicLXhIJNrL2/NdT5o2224faM3XTwTzBfkYZ4xVLAUEgWN2/VzcawF7OS0zFLMwPbcW1v8ASKvNnamtOzpxmQoVIzB3Z7trGw9nwTJClJGX9PFTW8neM3XUqUrASfCNuAGzxuwgGUAmzJDcrWiWCilvaMw2NA4J+iTz8Qzcr94a00rJK6iM+aBpqTzvGnqV5UAJF9AIus/UbQGtZ3WPq6IKW6yxcMN9deUOcXqWHu0uwsTx6wIqWpC9HU4c+RLcBzjyrnAAzCbOSOekRwnHeMt71x8UkxPxKCA5yate+/r8orpaT9Ux+Q37wwr6ZWUFyCRmKQGblzI3jijoCsOFg8jYiK1m08JQI+aS+fNc2TaPaVBzAuQrYaecHTZOVgog6Ny+8G0KZWd1HMu51to3nHVlc6YNZgJvQUyTLayVEuDx4P6wvx8kABiwJDer97w4k0pPjdi34dYC9oFj3Sib322I48P3i6yIX3MO6VUdMzzDdQFt2JLADs5eLZCFFQFr8/MnkwgSnqiZSuagPL+8PpUrJLKiwJFz2iBXZNzOLDn4JPVTS/u0B3OnHa52DwsxbKC2Yvudj9Yb4WsJUpS7u6SejG3cv5RncbQFMrTI4tuCokdC5PpFHk1ac0zR1Nv5qmXIz7Bgd73i1C8o0HUfSKMIqpkkuNDe/wBYY4zOSpQUn4iA+50+fOBtqrTjy4P2nhJ6hRWSAWLuH84upMNJbU3u2/WJ7p/Cbf08ekOsHlsWK8o5iIayzZUzTFjPCn+FUikou19Dw8oiJ9ygXJPbzhikhIBJt+bAxncTmqlTCJaEqKiVILGxa41Zt+8ME0vPRXM8q+rzpVa3SPULJFkmYvbh+4HOFcitMwL96piBt14mzQd7Pe8e3hBG1n5BRtEbrTb4ixhJqwuKihqXdghJ1JKR6i8HYDhCZYMzOCdyxtdrD6wzN7oCVEahQdQ6veLKcoLskDZSWYjqNxHVm0nJqnmPbx61+6kkpAd8zen2jmvmDJm23gWvSpJMxNwRcDRQa5HOKqdYUCl/CoW+RHURZBEXD1YkkhwQ3SPYQTJa0kpAVbg7ekSItOfhgeHKutxMLQHHiBY9G1gBFaU3Adw37+mkef4eQlWdTkG3OwI+sA1kjLl4ENmH14PAXOcMrXiii8oRqaogEqNyWA49o6RMHvEpLpCyASNhvFUqn90klTZ0218vM/KC/ZuR71Slrdkiw3JU4H19I4E4C6Ta1rndh9hEYlhC8zJuAbEkDzjR4LOUgBEyxaxJsehj2UEqvldTMHDG3GCQpkssX6vBgFhzzmRgY4fyqa1OVVtCd9jygqTV2aZ2MKjP1SbfL9orM4qd9E66vy1iyGYdwAKKxKVmJALZkgvyGv50hPWzEmaiXskhxrp4mP1gqZiXhSlIJLMBqePp9IGw6iKVla/Eog2Gg6qNurRQpuFpjbbu3Ccz6fNLB3D+t4RTiUOMoGbU66cOEP6RY0d31/aAsSQcxsG47xZBgeWu2nhI6lWYM9+BHyaKKSQtCnEwJ84uqpnu9GfpHkjFkguUhzvv56jtFDV5Wq3ds8Iwm2GYw6ssxXQmwJ8mg+qYuQxSQxHo3OM4rFAotx/L8YspKiYVZUJN+H1GgjtyUfpc7gKRVSEJSEywLAdX31s/OClTFKkjMojW+pOos/LeOlUKEAZlFazruH3DaWj2oluEu7as3CLAIZe018eSgJtMQlKU7JLvrcu7+naOFYfLupSyAQAoDdwx15iPZlYlIJOu37wrm1ZmKA7Afm8VJATUbZDm6XOMSUyrDQsUkl/XeAKaZmJU9hqftxhxjNGoSwJibggg8P0nzhQmST04CBOB3J+FzTHz813LU2Y77ch1jR0SUrQnIMy0nTdTM4PENlP+6EZkgJft6RxIn5ClQJDK1GobcRYHahys6gxyvoyUlSHIyuOkIa6nKEFOq1Wfhu3kYPl4sl7luHA/aPMTdTTJYC+IDP1D6wW1gwh8b6IoH75SrDcGRnSpagSC7C7w8xerSmXY3t1gWgSzHKxuS7PruBAuMoKnN2I8rHf0jhjhFdcsw3nAQP8AjC0qKgoki1+H7QbIxH3pDeGaNOCm2hLKl+BtVEuOjXJ5aRzJUEKYi2ouxB5GIyn3QRm6GVrqes94kjQ8OguCOjxmpNaULQ/wkkHqxHY/aHqJOdOZJ8bAg6ZgPrdvLsmp5KFqUhbgKcpPBT69iCIkpbThg3ei0iagNqnuL94kI11mQ5VjxCx37vwOsSO3BA/Cn0SXEFlJuFcGiukLkEJc81fu0NsdVLCSlkjMfDsepJ1PIQgSlKSk5iyiwN284E40VtQnfHxSOxehmKmFitjqCPJy20NfZOUUCY9lDLY7al76fvCvEK+dZBIewJYv3HFtzDSnw8oQqYFlSVJGuvEdtmiQBusIM5PQDHkC+E5pyVgkrDA/pc/aLqsLIAlgNy9STCbA54KjLFnLl/zrGknTQPDsNewggysecGOSqShVJmPiLAc3duH5tA6lghKWICiwve1gYPxVxLfchvO/7doCWEoHvD+myeDtqI5GjcXC/orqaWAShCdDdZ9esWV1SEIAAcX6nnC/BqpS05G38xueQEH16v0jRmHPj944H0UPYRJTkgn4uoGxb5Q0/js6Ru4AhFX0Dh067jj05wzwHDvdHPOsr9KXfuQNekUBddJ2ZkIjDhyPqgMTpyGO5ik0DpsAVaty5naHuKlBBJFxvdx2+8K6atShBQATmNyTctf6xzgLyrxSvMYoZQ1JhaXdagANkl/X7RpsN934cvZ9gN7RnEOtwkEq2A52JhxheHzA2YMDdRJ9Byjm0OFTV25vidSby1JUczWctzO5PIR64UdLC340cLKQDfM3YQLNri7CwOgGvpBOFmBhccImZSS2KlJASP8AS6j5wBTIQhQKEgXsTc+ZsOwEMKh8gSRtfkTc+sJ0G+X+nXv+epiCjQ2WmyisbplTJZylzYgceXWMkpKgDY66cI2c+aEoGzByYyf8Q6iSLkknuYo8C09oHO2EVhVJplrDkhtg/wBBBkvCSU5gp8ur2HYkdbcorSoPc2i1dQQCEkN1iA0d0097+GoympCoZcpPyHPM8X4dUTJJ93MlqIdwoD5bR5glWW0PXTUQzxCvCUKvc6K4W29fOL13WfK924xltgorEaYzJdiQrY8IWTTNmSShTZ0G7aFOxPEu/lCoY4tIss+cDS8YWFu75vCe8QXBdFo5WisYyE7w/DDKmvmzWY2tta+gHHlCn2glBM0hBBSGA5b/ADJEMK3GUhAbuOJ+0IVrKw25Ovr5u0c4gCgmNMyQv6j/AIJ/gmLJCEg7O/Q7fPyEGzZafekWyq8SSOLB2+cJsLw0pGZmXZhy/wBXKGuIMmUCGzIIKW5G4Hb5CJF1lLzNYJfAecK/3q02KQpt8rv3j2KpVcggEKSOROkSLIG0/wCqXT6AzwohILW6u40OwhXPlpQpiQfdsw2f8EPETPdznBcA+pswhJMcVCRlc/qfiftA3LQ07nZHarH398qqoWSVPdmv94ZYXPdaAPgUkhSCSw3+Zt2i2TRPJK1OcyiUjkNCd4rwKVLCZilHLrfodB3AjgDamSRjo3e7CYYmpFOuWsafCnjoRc8LwXTKK1FT+FLnzYAepPaMtiuK++VlZmc9zr8o09VMSmWlKQwIBbtb5esSDZKUlhcxjA7zG/oisXW8ocf3v8oz+JVfgCSfCPV9+Q/N4a4tMAlpHFIJPAa+ZJjK06vfTVg6BFgeagHPPWIe6sK2ihGzceBlO8Fqke7WpJBVYEcAOHU78osmVNnf6QswSSETS4OVXgcu2x83YbawTjKQ+UF+QYaczpHAmsq7429ah3yiAyE5rZzcO/hGxbidYXz55HiY9Dv5QvXUN4U68dT2gqRhs6Yzgpfj9tYrvvhHEQZ4nn6pyl6iWVsAsMCQWCkqsHfXcP0gCbQSkM7qLcbP04dY0NEkSpeXdKQH4hJ4dzCmsqtxF69UnFK4uLW+XspQVyJUzKQ2zjQbdo9rMR8RD6QmxF1JdOuvX944oAZsxKTooh+gufSK76NJn8M0/wBQ/NP5FOZicylFKTowurn0g6WmXKZQda9n27QLNq35Np8oVYhXKcCX4ju1+waLkgJVsT5TXATOsxZ1AE34D78YGE7gGHz3hXh8tSVKXNSQwsCG1/DBRnDoAPwxUOvJTBgazwtTbCcFn1qskoWF1LNkpGznjrYXtGzw/wD4TSUj+bPmKVvlASPUKMan2FokyqKTlDGYkTFcSVgG/QMO0PiYyptU8u8JoL0Wk0EbYxuFkrCJ/wCFdGNVzv8Acn/6Rkva/wBlZNOsJlZ1JyvdiXc6MByj7DPmMDHzj2tW80dIrDqJN3KJqNJEWYFL5jOxIhkobyc/LWAayrUoXJMajHMOTlVMA5qbW2pA4xkEIS+iwDx3h/qFwWY2FrDxwuRKJLgkfLyjoSyCC7EcoORSJOhPcfaPZ1MoajuIuGLusLpVKTm/V9IdUOGZECYVZSdNyfsIVGgWBpprcRqkp99JRkNwACNNALdi/nBWDOUjqpdoABx3S9VaUgC77k7/AGjxVSlUtQUfEWbsRBP+FEnxJU3z7m0Svw0KSQJeQAavrxeCG0qHxWEt/wAJUbpYg6XiQtRXrT4b2t6x7At7U905uxCdYXKWuY6hq5A9XguoQiUpSljMpbFXK7kDr9Ia0MgS1Ej+hTnYEM1/PyMZDFqtUyZlQCo6sxPc8BFiQ0JGImeU1gUiZ2KkBIGgcAHVjxgKSuZN8CQkXVonYHfiY9qqBUpAmTSHbwpG5i3AZzGVxOZKunxP8/KKZJop0BjYy6PP85QKaUy5yQsA3B4OHjR42tSglSS4u5DcbCE+MLzLHEK9Id4fLEpIUoOSxbZ+nKJaOQgzvsMkPPoi8VocyBmLJAHUsG30/vxhbSISkFYZKXADhnYu/SzecE45XFTSxdR1HMtrwAhRWqSxMxXgHwpGqms//S79YkkBA07HlgDu67rq8GSoiwKiQeNm+0JcOnTZysoL7A8BzPAcYvdM4hJJSACSkbJsLc/l82FJMSgZJUvKhOpP1OpJgRtzvctEARMIAz+iYJkS5IZLZt1M5PFtvKOV4vlsm556+W0BTsQz+EB9+kCe6zG8Fv0SjYd2ZUwk1ynznnvAOcuSxY77f3g6npyRlSLDjFFRRzMoAQpSiSdCeV/tEHhXYWB1YUoZSVkJC7niPlxi1GSWrJL8Sz8RAux2AD5R84KwPBPdgzJjuRpor9oZIlkKDnKGYAW8+zRIaUCXUMDyAbH7pPOpZq/CSEcdz5Ow84Iw+iCSA5AHDfqeMVYlUhKwBGiwnA5tRKSpISHuCSzjSzPwIHHtEPexmXFWayeUBsbbv0CzvtGsZABbKHA6nfyhZRy0gfzdXBCL3Avcg7cN9OUOMYp5SELV70qngsxSyBlIsSq7636W3jG10+YoqJGdStSVFy4I8w1r7DW0Z02p3mmL13sj2bFp4hJqMns3nPv9V+hv+HXtHLqZCZQUn3ktIsN0aJUGtyIGlrBxGrWY/LXsZik2RUy1gFDZmJ0fIbHLsXbuDH3bCvbZBGWoGU//ACoBMtWt32uCL7gixBEIvFLQEMmo3Ssbi+B+38LQ1q7R879o1PMfr8y3o0bSprELSTLWlTszEHV4xePjx35/QfQwSDlIahpAqktABtGOnTdUvYPrvDnHcYEkKQn/ADQ6SP6Du/McIxs6ex7CNCA1ZWXqYiXAEZR6JxScydtRy4xocKqwtGYgW15RkkzSbwZT1BRdBYFnHrDLXZSGo0+9vvWkrSGzBDjRyG9NYT4jXKSAUnKxDhO7g68Y9m1qlC57ftCSZUZjlPeJkdQQ9Npz/l2WswzFySASVPsRfsRDwTCbMRGPwSu91ZgSdemwjRJxlO4127QRhsJDV6ch/gavV1ASSMg8iPSJHJxRHSJF0La7/U/VEomPMShbeIKUpA20bNudCI6NIlKHDBzmWePXtGeq6SZSzPf3XmPiPrfgLW6RpMMq0TpZSCL3uOejfmsDab5XTxljQ9htvelhsWxEzVuxyiyekc0E0ISpb3+Ed7n0+cEY3TpExYFmVb86wNR0uZJlpvmIL6BLPdz1gRvcttmzpCsDH0UoK15oKrhJzHt+7RqaKfnT7wpsLITzF3PAB/WM/Ip5UsEMVEd3PbaKZmJrJYA8ABZvO0SDtGUKaETHwBN5/BJdR+I7ZjcvyFz2imdJ96tIQnMwAA/0jfl+8d4Vhk6YnMoBCG+JW/MDceh4wwo6pKXCElW2YsB3OnaLDKXc7ZYZkheU+FoSVLIzEgByPCGLsN4FxIhsosOwHo/rBtdWJSPEp1cXsOjxnp1QgnRRixoBVga953ORVJShRyhev9I+ZtYQ6osPlS7rVm+Xp94zAr8oyp8IOvE9YOVOeUFKJ4DnFQQiTxSO70CtMnEUA5ZKBzLB44nVS84vvC3AdM3eGU9g6uMECzHxtY8tq0TPmEpc94RVlSVJKtW/aGa5mZCgOEZv3xBKRztEEouki59ys/jAtJJSLWPHl5Q+wPFZppZ0pBU7oyq/pGVQIBexsgcg8Z+hkBKiP0LH+07dtvKGHvFy0gAZR+ecCdGJG09aHXdC64TR7JHiVPN/9xBAezXa+p1L7vCtIbgAHfQJHE2vsodhG7ppwmJc679ecK8bwVL5klvkHAuOFwD1DwtLpayxaOg9sAOMc/Pqs9TJ/mIfQnpowcDqm2/pG0w9ZSpkpCvhCkXALlKQGJBUkkpJKbpUzsRGNXKUH1BY/wBVnB3B2IV56XhqK9C2TMBCk7gJIOUAkMpncZfDbU7eGEXi17DR6kxXtog/RNJ+JqC5KUFGdE5b5CVZ1jMkLvrYhI2YHjA1chOQpZYWWCGPgJHxKKluUg3Oqtotw2hSAtZKSuUP02OUfEsi2a4uyQwJ6xncfr1LeaFi6WOUgpOZgEkpZ1DU9gXvAmttas2oEMO52Hfn8Sg1V2dRKgApRc5fhBOwe421eO1p06QHh0gqaxO/ODZySDexEakQpq8FqXh8pKreDpaPD1B9IokozHg2sWzJrbiDN9Uo/OAuVzoFSACTtHk2oAv8oGl5pig9k8OPIwNzs0EZkdC+yJoFlZdILQ5M9k38oqkyyzAsBwiEhYykudj9IOwFoSsjg93uXomcyIkD5iLW7iJHbl2wLZ4yCZZa4fu/A9IzknEPdTEGWdeVr7EdvWNFiFQEScu7k9QYyqZGZRIHwue0WfaztE0GMh3CIxspWnOmzj15wZgtATKBLoDOs/qUSxZL/CkOL8+kZgVDqKDpmJaNahIqJTEkIQLpFhd7ADnZzcuTFGu3Gwm52GKMNvHr7kNWLlaILJ3y6nqo69vOCvZXJMW7AAXA1duJOvTlHFdQy5UshvFlHbMQPl9Yp9lJ4SydHGvQ/nnFh5speQ7tO4staP2iqzLlqIuMoH+4kP5tGJkiZNUz6xu6iR71DHQgpPf7GMhSTUp8Ilqc7l/SzekS4ZQPZ7g2IgDxI6qpkIlhNlHc8f2hPNBawAHIQ7rZqQkZkkEbuLnkCIWzcQRoc/mPtHOpMwF9XVoClosxzLJy/PkIYqTnN9ALAbCB/eA6K/POLJMyWlrqUd9hz0uYqAAjPLnZTGjmBDvZ9BqwgiqqwQCPlCGoqjoG4W+5vBWH1KyQkBzud4nd2S79P/mU9p1lm0/t+ekUmkSTmyns2/GCp1MsSwXZWr/d4ApsRAdKzqNdtdrWi6SbbrcxA4jYkeYj2gqveShLWfECQkncXt1Hy6RxVIdXyfVuu8Az0/6Ta7/23gbiQbWixgcwN7prT5pSt2P0MfQsOXTqp0TciQEeGY7O7ByXuRezHiGtGDpFmcgAtmSdeL/WwjRUNMClEslswN2dntpvA54RKyrIVYNYdNOHbQ5xxn9bWVXKQVnwhQchJI1GYN9Px4Qqq5gUpSQkAElKSksoJDA6MxY6nY7RovalZlgJGUgeF0tdntm0OUlQZQ1L7CMlNnb/AC12uOwDPfwtGeIi0kFex02r/ph7TX7eq794tSbkB2KklIKRq4Lkvt68IpmJCyJYHhDDkW0DfjxUupYHUPyL2iyhWMyVNYXA4wZrW8JbV6qSTJJKc0w93cDUMLdIIXMSSCoP0tBHuApKfFc8A7dYX1UggtciH6oLzocHuzyvJ1agWSi3Ia97QsnzATYH85CCjJHAR0JPSBkFyaYWM4SaeFcGHGGVHLcBQ4RxWS2GkaT2bwtK0JJ0Zz3DxWNniU6nUNZFuKXS5KzZIJPKO1Ua0/ElP19I0FNOykoIAPSF+LVHi1382hgtFLOZqHuftAwu04Soh1SS/VvSJC/+JWeJ6xI7cF22X1/X+U29o3FhoIX4NMShEycvYZUjifwiDMSqkzElQIe9n2G8JDSrUm1kAueZswHO484h5zYXadlxbHYShaf5maNBhNWUBg1yD5adoGw3BlTVkDYuT0BP0A7iGNFQJ98b+FBzLPIbd79GgUYINpvUyxuG09gjMVWShyGWpmHPR/mrtHU+jTJkyQU5VKWADuHBZ+OgeC8NHv5hnqHhBPux6P6MIs9opngSdSlbp7JIDf8Ac0GruskSEPbF9fjXHyQ+IY+JScgLqAN+JZh2DvGfm1+hzOWveEmJTiqY2rb8Tv8AKCaSUHGYwHqFzqC1I9FHEwHuUwM0KO55besWfwy9kEcz+8HUE9KdEDqItmLDF0udnvBdvql3SkGgEoNIolmBJ4kfeOpWFKUqxJbZLkDqdBDKnkTJq2HgS1yBp9zDtYQhIlpDADTc9eJjtgKpJq3MwOUqpfZqWLzFnok36WENaeVIkg+7l+IDflANZiBTZLBtheKEYrM3QerH7RYBoSr2zyi3HHpdJ5/HlaT4dt9O0Z2ukF81vtHFTjamZIv94AlV6yfEPRmiC8cI2n0r47IwjE0qjwMFU0zKWI8o5kTvC4LtqOHaLZa98oiVz3E2CmdNICrpLH82i6bNItrzhbNqyAxISPzbeBlV/hyi/M/aJSgge42UD7R1APgBuoglWuj6Po5JP2hEmgCS5U/b7QyXRBSnJUSdeMXpwhbOApudvnC5jt10txk4jYGbkrXKGh3iSaBlAHQ6cILqkHN4uWl2gSdUlJyAuDcW/PwxxoZKI1znCgnkhBQGP7wdS4WpQzaP8ucTCUpm+K5YPeHlGzCGBSxNRqHMsDnuszVYQQXcX4fSAamgUN0+Yf0jT+0SfD0f5RiVVBe8VdQTeje+Vm615PBSWIcRqvY0eFQd0H4X1Daj1EZUyCvTaH3stKMsgqWwBIy6u/PsIoy9yLrQDAReU9xXDysW+Iac+R+kZee3vA/G4+kbGvq0hOukY/FAZi1LQkgcO2pbezwRyQ0DnEU7hM0T5bagcrRIzXjjyK9T3J38GP8AZFYTRTFLytqLngHB36Q9k0//ACyQHJJWoeafPxD1gurnhCPBbiwZ/vFhrErlWNxoBZzqx+rRwaAlZdS+SnVi0qp/5EllWWsl+IS/7RKaWVJWgDKLEkaAc+JuDAE+kmLmZpjj80SI0WG0x9yx1mEnsNO0cFeZzWN3Xk/f5IjCEpYBLhKSw6AN8hAXtDSqm2TYNc8By7fKL66f7kBCdQ5PlpBs1JCEg6keL9/zaL1eFnteWSCUd+P5XzXEKT3SgdUrDjkbZhyv847pZn9I7mHOO0w90h/0qI62/PKEqQToLcoW27XL0ccvVjBKZJQojwqB6RxJkLUoJClOTziiRmS9jGk9l6deZS1pIJFieF3I9BBRlKzv6TS7CcUdAEICdSAHPE8YTYpMXmZofL56asPzhETISq5FoLWFiRzbXF7srP0tAtTFw24f7axKmSoAAEE8AflBlcDLLJ0MFYdh5KxMXtdKemj92iKTJnob3cdln8co/dBOZXiIdQcBuQO+8LMPle9WEpULaqOg+8aT2qpkzReyhv8AcbiMnIJljKCATZyWt16wF4p3uWjpH9SC78S0EjD5SVgqUstuCA+3lB6sozZSSHOhv24iEi5LhIzk22tF3u/dbF+IMEAQHs3cusqqrQFLuSOt4YYJRJU5KnALcH77QurJwUHDPw0/aKZOJKlpygNqSesRYBRHRvfHtbytpKTLQWDdB9YB9ophEsN+o2PSAMEZYzFV9xvDHHJSDIObkRxJ5DnF7ws0R9OdocbyspNrFE6BoCrJiQsEhlC1ubGGMqiYAqOuw184W4xXpT/LQlyNTwPDrAHmm2Vvw05+1gTjCcdVL1Yp0Yn5RpsKqEzVPLdP+k3B6biPneH1ASl1h1PsHJeNr7NYmlIYobmwBPVotG+1n+0dMGtLmDKM9oicrEKzAHQPmtsRwjFSZGZTbk2jd1GNSlEpzZSNjZ+hGhhR7QzAhSVBs97pAfQC5H5eLuAKBoZHxjpltEqinorZUiyTc8TuekdfwZ8SX19NwYVy8QmH9WsWyqhSiEIcAnb16mO3BNGKSySUypKJTtMW/S7jqYazlS5aToN+frETJypzFsxslPDn5QhxeY5LlzF+Akmgzvq8e5Xf4kkaP2aJCwzE/wBI7xIrad6DPRMKCq95JyH4mcedhCL/ABJSCSkef2jQ1VEJSQlJuSxPLlCGsleNTcTA33SJpjG4k1gpp7M1Cp83+ZfUk8ANu5aNkhYBfskceQ8o+d4NWmTMcX1fm7faN/PT8KxcZSCOZFiPUd4tGcLP9px1KPQjCUVUrPPl3fxh/Nz53hrVFweZ+UASEr98lRBY3drMEnQi2vygxRZn4/X9ouEtKctHoEnx+XYptrmHUBozMmbfnGhxac67baeZhQunGZwNduDwN4zYWrpDtjpybYUhKlAHf5w/mESwTslOnX+8JMIl5TmI00hlVTfDl4jX87QQLP1A3SV2XdJMz8gbd4YBIlg6neAsERfMfhR6mK8cqHDJLZrPwvE2lXM3y7BwupMsKOddwDYfeBzUrmLICgGOg5aR7Wky0hKRYWH5z1hVTzCpTC13P3iEzHFuBd9PcnGKy0rCVK1ZiRsYytXJKVlP5pD9E7MCk7n56fnOF9dTOUkbFjzBuPqI5wtM6UmPwkqUVMBctBk+mSq5DDfnFTBNnsNIpm11mfrE8Ljvc6whMRoUJ0J+cLv4Qn9Vuhg4zUqWMytu0dCUx4QMtBTrHuYKKvw+p9wlrF/zQ2844lzJk6ZnWWTsHdug48+cczAk7/naCKealAswPE3PYRNIRoW4DxFW1oIsANPIc+AjIYxVBU1IAcXd93I06fWNBX1Gbwje6idT1jO1ssLmpSNR6PAZ8ignNAzabd6FHSqXQjT81hzJlqKRqOcL5a/dgB3/ADWHns+gqJKh4dRz/aCMACBqpCG7uwXFJg597nVoGZ97O/Mb+UX1qEFW6j5NflDOqKiW0AGsDIkBOkFDQszrucdzigxhgLeEX7t5waEplMzOd7ekXCoAB/NYz1fVus5bnjsNrcY40FaMSTGncI6rxFyEC6iQPM/a0FVOEO3JyepOnpCfBafLUpfgS54s/nGxqfgcXiG2eVXUu6Lmtj+7WXVSJ5fneJFkyaoExIsjhzvVMESAtIUqxSW9X+8IMQk5VKFi5PzeHeKr92hewSxHkoH7wilTlTQoGy2zEDYC1+Ci5tAyRwu0odRf2SiYg7RqsDxcFGRZ5Am7/wCkxnQCosDfQNxh1glBd1lhzYvbTkdPWKM5wm9WGOj8aZUtSozigEkMpxrfKTrBa1kqSDYs57X+kBUvhqJbOxB000NvSD1L/mKUeIHY/wBoIFkSjIodksxOhILncPbmYpoqXLfU7n+n/wDXyh3XqFidBZxtCqgfMU/p2ie6LHK4x5UUrMwBZz5xemQqYS/hQzeo06x3U0mWYlW1g0FVU4fCNQPSOQzJxt/8XU+oTLl5RoASfJ4z+FzDO94hWp8aTwL6dCI9qat819bRT7PzADmH6dfk/SKk5CYjh6cTj3XkiqXJVkWCpHA7dOHyg0pfxy2KCfwHmIPxajSsCYkOd4zkicuSSEByVNlZwoAPp0a8de1XjInbubh3dOlSPCSnceo2hXiCil1A2IBtBVFiSczeJCjqhVh2Oh6RfiFGlWljsfuInkYUNJjfT1n5lecv1gBU5RNoMNAoOk6cYtlJCdEvzP2ECpx5WkHMaPCLVFPQLXdj5Qf/AA3u+u5gvD5ileFm/aFeILKlFtBpz5xag0Wg73SP2nAXRmAngOP5pHdFRCYrwuxs50frAtPTsyphYcOMaamkFUsLYJH6RwAjmgnlVnkEQx8EhxGRk03LbaP/AHhNLlgqMwcWPMPrDH2jrbkIN2YcuJ+naFWH1AZncvo2kCkcC6k9p2v6W5O8Nwxc6ZdvdgAvvfblvG1w+lCbJGgZ9u0KMFfMlH9KXPMnU/Ido06RlDawwxtLz3tHUOLtvZLKks4N/wA3gKbNfWDqxJJ6whxdDrCQbAeupi5Krpmh5oqmapUxWVPwjXnZ9eEEUuHOpBFxd+0FSKYIlgDU3Pr94YSke7ljiR+8RSPJqKFM+H/aU1CgmchtjfuCIe0anBSdozyqcqW52IhzSuCXtq3OJQdS0FozlUTqAFRiQdTTQpIPH7xIlB6sgwg8eYhR4ZVdoxns/OZcxyxJZzxBBv3EbSqTmSpPVPY/jxhaSkP8RlNnsrqnfyHpC8uHArV9n0YXtKvxGmImkgFNweYNj+dI1lCkfw6To6nLbXu3KFi5Kps0ZRbQk6ABm/tzhjPqggZUWH5x3izW0Sq6mQyNazug0V6glSwNFjKOoOZuDiGqZiZiQsOHBcb+sZepxAoUoEZgS5Bt3BTB9PjEmagBYUjTxAXfi4uY4OF0ol0xIDgPoi5lQLp+L8EEYCnxM3MmM7PKwcyCFpfUWNuX7RpPZ7E0LSUNlmN5jlziQ6yhamIsiJbn9kTi00AHl9xGfXUEX3vfeCa1alZjoAR5Dh6QtXLWouEnKPWOJVtNCGtooOumkAtqfQfhhj7Fpf3w3KQB5wi9+82+9vt6w69nJglz72Cw3dwRAWm3WtDUsIgLRzVrY0tOEpyuT+fKB5VKlJKinKofCX26baCOlzVpW2ieJiupTm/Ub7hoZXnRuvJ5WaxxSVFThy/1hVT4lNlkDMVJ/pVfyOohnXS8mZz5wjmzxp9DC8mDa9HpmhzNtWFoJVUid8Byq3QfoeMDTQpJYiFEskEEd4dyKlU4MCFEcfiH1I6vFmvvBVZIunkcforErAQWLEhug3hTOqACyb8zpB1VRzCLqYHYffWK6fD+hMS6zwojMbRZKLpqVKUhczxKN+naL6zEFZBsDYDjtFtLQqICSzDfpx6QsxeelyXfZPHmf2ixwEBgEslHKQzvEoqi/C6Y8NTbuY8pkgqAO5c8gIboWlC0ttcdg7n0gDG2bWlLKWt2hanAqbxTF8DlHa30MN1gtAXs7/kIfUjMf+4kuYvxCuCE21Nhx6w0F5Gfc+YgfBD4lOShOY67DjCbCaUzVFR0APmYuXRKmDMskk+kOMKlBIyjY/nyjkwXiGIhpsoWYhj0YQVUyvCl9g/rHqpNyVaP/YCPZoLuf9v0iUuX2Ql5OUgWckeUdzp134wNXl1Hl+PC7/EAElJN45OMhLwCENMWtJICyA+gMSKV4ipywDcw/rHsUwtIMd6BPyfGv82jNYh/6lZ5f+IiRIrJ2QdF5nfD+FpcLPhSNrfOF9RqqPYkWHCAz+4UixIX7j6RcoWEexICOStX/Bq5kHwq/wCtMW0f+YOsSJEhVfwU1mG6vzaOjZFuKf8AyiRIJ2WeO3yWQqf809ftDY6J6CPIkAZyVrTcNWsnl5KSdWH0j2l+ERIkMrzh8p+KT4yke87/AEMIq9IfQRIkCkWxpOG/BEYmGlWt0hbhxaYgixzJuLbiJEgb/ME3D/bPzWwrB9YV0v8AmefyjyJDJWXD5CnyvgV0T6qEYDED44kSBTcJn2X5nL3D/j84Onn+YO8exIGzyp+Xz/JbHDT/AMkDu59IKlJBS5AJbXfziRIZC8xL5nf8ir0jw/nER7R/EYkSLpU+Uq6s+QgKm17GJEjlMfkQE74ZnSM/UC6u3yEexIqVsaXv9+iDiRIkUT6//9k=",
       "caseAttch2FileBase64":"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",
       "caseAttch3FileBase64":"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",

}
);*/

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response.statusCode == 200) {
      OnBedPatientSubmitResponseList newres =
          OnBedPatientSubmitResponseList.fromJson(json.decode(response.body));
      return newres;
    } else {
      OnBedPatientSubmitResponseList newres =
          OnBedPatientSubmitResponseList.fromJson(json.decode(response.body));
      return newres;
    }
  }

  Future getMedcoPatientVistMainDetailsSearch(String Casetypeval,
      String casetextval, String myspecialitytypeval) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    //https://uat.ysraarogyasri.ap.gov.in/ysraarogyamithra/miscellaneous/caseNotAttachedCount/CI/AP3531748/surgical

    var requestUrl = BaseUrl +
        'miscellaneous/caseNotAttachedCount/' +
        Casetypeval +
        '/' +
        casetextval +
        '/' +
        myspecialitytypeval;
    print(requestUrl);
    var newbody = jsonEncode({"userName": useridValue});

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        // body: newbody
    );

    if (response1.statusCode == 200) {
      var newres =
          MedcoAttachmentsDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      var newres =
          MedcoAttachmentsDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future submitmonthlyreviewmeeting(
      String typeOfMeetingval,
      String fromDateval,
      String toDateval,
      String venueval,
      String remarksval,
      List<Map<String, String>> participantListval,
      List<Map<String, String>> minuteOfPhotosval,
      String pdfNamevalue,
      String pdfbase64String) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    //http://103.249.98.139/ysraarogyamithra/nwhReferral/submitDischargeLetter

    var requestUrl = BaseUrl + 'phcReferral/MomDetailsSave';

    // https://uat.ysraarogyasri.ap.gov.in/ysraarogyamithra/phcReferral/MomDetailsSave

    // working default values
    var newbody = jsonEncode({
      "typeOfMeeting": typeOfMeetingval,
      "fromDate": fromDateval,
      "toDate": toDateval,
      "venue": venueval,
      "remarks": remarksval,
      // "crtUsr": useridValue,
      "conveyedBy": "Sai",
      "participants": participantListval,
      "minuteOfPhotos": minuteOfPhotosval,
      "minuteOfMeeting": [
        {"filename": pdfNamevalue, "filebase64": pdfbase64String}
      ]
    });

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    if (response.statusCode == 200) {
      MonthlyReviewSubmitRes newres =
          MonthlyReviewSubmitRes.fromJson(json.decode(response.body));
      return newres;
    } else {
      MonthlyReviewSubmitRes newres =
          MonthlyReviewSubmitRes.fromJson(json.decode(response.body));
      return newres;
    }
  }

  // DC ON Bed ----------------------------------->>>>>>>>>

  // 1
  Future getDCOnbedDetails() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // var requestUrl = BaseUrl + 'miscellaneous/getOnbedCount/' + useridValue;
    var requestUrl = BaseUrl + 'miscellaneous/getOnbedCount/';
    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });

    if (response1.statusCode == 200) {
      DCNWHonbedCasesListMain newres =
          DCNWHonbedCasesListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  // 2
  Future getNWHhospListDrop(
      String districtidval, String hospitaltypeval) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'miscellaneous/getOnBedHospitalDetails';

    var newbody = jsonEncode({
      "hospId": "",
      "districtId": districtidval,
      "hospType": hospitaltypeval,
      // "userName": useridValue
    });

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    if (response1.statusCode == 200) {
      DCNWHdrophospitallistListMain newres =
          DCNWHdrophospitallistListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  // 3
  Future getcountsbyNWH(String nwhselhospid) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl +
        'miscellaneous/getNwhList/' +
        // useridValue +
        // "/" +
        nwhselhospid;

    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });

    print("response1.statusCode: ${response1.body}");
    if (response1.statusCode == 200) {
      var newres =
          DCNWHcountsbyHospitalsMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  // 4
  Future getOnBedNWHList2A(
      String districtid, String hospitaltype, String nwhselhospid) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'miscellaneous/getOnBedDetailswithHospital';

    var newbody = jsonEncode({
      "hospId": nwhselhospid,
      "districtId": districtid,
      "hospType": hospitaltype,
      // "userName": useridValue
    });

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    if (response1.statusCode == 200) {
      var newres = DCNWHlist2AMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  // 5
  Future getOnBedCasesList2B(
      String districtid, String hospitaltype, String nwhselhospid) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'miscellaneous/getStatusListCountWithHospital';

    var newbody = jsonEncode({
      "hospId": nwhselhospid,
      "districtId": districtid,
      "hospType": hospitaltype,
      // "userName": useridValue
    });

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    if (response1.statusCode == 200) {
      var newres = DCNWHCaseslist2BMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  // 6
  Future getOnBedNWHList3A(String districtid, String hospitaltype,
      String nwhselhospid, String specialityCodeval) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'miscellaneous/getCasesListWithUser';

    var newbody = jsonEncode({
      "hospId": nwhselhospid,
      "districtId": districtid,
      "hospType": hospitaltype,
      // "userName": useridValue,
      "specialityCode": specialityCodeval
    });

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    if (response1.statusCode == 200) {
      var newres = DCNWHlist3AMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  // 7
  Future getOnBedCasesList3B(String districtid, String hospitaltype,
      String nwhselhospid, String casestatusval) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'miscellaneous/getCasesListCountWithCaseStatus';

    var newbody = jsonEncode({
      "hospId": nwhselhospid,
      "districtId": districtid,
      "hospType": hospitaltype,
      // "userName": useridValue,
      "caseStatus": casestatusval
    });

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    if (response1.statusCode == 200) {
      var newres = DCNWHlist3BMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  // 8
  Future getOnBedCasedetails(String caseidval) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // https://uat.ysraarogyasri.ap.gov.in/ysraarogyamithra/miscellaneous/getCaseDetails
    var requestUrl = BaseUrl + 'miscellaneous/getCaseDetails';

    var newbody = jsonEncode({
      // "userName": useridValue,
      "caseId": caseidval
    });

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    if (response1.statusCode == 200) {
      var newres =
          DCNWHonbedCaseDetailsMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  // 9
  Future getOnBedcountsonHtype(String hosptypeval, String districtIdval) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'miscellaneous/getNwhDetails';

    var newbody = jsonEncode({
      // "userName": useridValue,
      "hospType": hosptypeval,
      "districtId": districtIdval
    });

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    if (response1.statusCode == 200) {
      var newres =
          DCNWHonbedcountbytypeMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  // 10
  Future SubmitDcOnBetNwhData(
      String caseIdval,
      String hospIdval,
      String hospNameval,
      String hospDistval,
      String underTreatmentval,
      String userUidval,
      String patientAdmitted,
      String remarksval) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // https://uat.ysraarogyasri.ap.gov.in/ysraarogyamithra/miscellaneous/questionarySave
    var requestUrl = BaseUrl + 'miscellaneous/questionarySave';

    var newbody = jsonEncode({
      "caseId": caseIdval,
      "hospId": hospIdval,
      "hospName": hospNameval,
      "hospDist": hospDistval,
      "underTreatment": underTreatmentval,
      "submitUsr": userUidval,
      "patientAdmitted": patientAdmitted,
      "remarks": remarksval,
      

    });

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    if (response1.statusCode == 200) {
      DcNwhonbedSubmit newres =
          DcNwhonbedSubmit.fromJson(json.decode(response1.body));
      return newres;
    } else {
      DcNwhonbedSubmit newres =
          DcNwhonbedSubmit.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  // 11 CEO Districts List
  Future getDistrictListDrop() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'miscellaneous/getDistricts';

    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });

    if (response1.statusCode == 200) {
      var newres = CEONWHDistrictListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  // 12
  Future getOnBedCasesList3C(
      String districtid, String hospitaltype, String nwhselhospid) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = BaseUrl + 'miscellaneous/getSubmittedCaseDetails';

    var newbody = jsonEncode({
      "hospId": nwhselhospid,
      "districtId": districtid,
      "hospType": hospitaltype,
      "userName": useridValue,
    });

    final response1 = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);

    if (response1.statusCode == 200) {
      var newres = DCNWHlist3AMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  // 13 CEO inital data with Guntur Dist
  Future getCeoDCOnbedDetails(String districtidval) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl =
        BaseUrl + 'miscellaneous/getOnbedCeoCount/' + districtidval;

    var response1 = await http.get(Uri.parse(requestUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $accesstokenValue',
    });

    if (response1.statusCode == 200) {
      DCNWHonbedCasesListMain newres =
          DCNWHonbedCasesListMain.fromJson(json.decode(response1.body));
      return newres;
    } else {
      ExceptionHandle newres =
          ExceptionHandle.fromJson(json.decode(response1.body));
      return newres;
    }
  }

  Future<OnBedPatientSubmitResponseList> submitforOnBedPatientBioCapture(
      String CaseIdNo,
      String patientName,
      String treatmentProvidedVal,
      String foodProvidedVal,
      String facilitiesVal,
      String moneyBeforeAdmVal,
      String moneyAtAdmVal,
      String moneyAfterAdmVal,
      String CollectedMoneyBeforeAdmission,
      String CollectedMoneyAtTimeAdmission,
      String CollectedMoneyAfterAdmission,
      String currentlat,
      String currentlang,
      String CameraImagefileName,
      String CameraphotoBase64,
      String GalleryImagefileNamewop,
      String GalleryphotoBase64,
      String encryptedPID,
      String biometricType) async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // var requestUrl = BaseUrl + 'nwhReferral/submitOnBedVisit';
    var requestUrl = BaseUrl + 'nwhReferral/submitOnBedVisitforBioCapture';


    // working default values
    var newbody = jsonEncode({
      "caseId": CaseIdNo,
      "patientName": patientName,
      "treatmentProvided": treatmentProvidedVal,
      "foodProvided": foodProvidedVal,
      "facilities": facilitiesVal,
      "moneyBeforeAdm": moneyBeforeAdmVal,
      "moneyAtAdm": moneyAtAdmVal,
      "moneyAfterAdm": moneyAfterAdmVal,
      "collctAmtBefAdm": CollectedMoneyBeforeAdmission,
      "collctAmtAtAdm": CollectedMoneyAtTimeAdmission,
      "collctAmtAfAdm": CollectedMoneyAfterAdmission,
      "userId": useridValue,
      "onbedImageLongitude": currentlat,
      "onbedImageLatitude": currentlang,
      // "onBedVisitFileName": CameraImagefileName,
      "onBedVisitFileBase64": CameraphotoBase64,
      // "moneyCollectedFileName": GalleryImagefileNamewop,
      "moneyCollectedFileBase64": GalleryphotoBase64,
      "xmlData": encryptedPID,
      "type": biometricType
    });


    // await logJsonToFile(newbody,"request_without_service_log");

    final response = await http.post(Uri.parse(requestUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accesstokenValue',
        },
        body: newbody);
    print("////////");
    print(response.body);
    // await logJsonToFile(response.body,"response_log");
    print(response.statusCode);
    if (response.statusCode == 200) {
      OnBedPatientSubmitResponseList newres =
      OnBedPatientSubmitResponseList.fromJson(json.decode(response.body));
      return newres;
    } else {
      OnBedPatientSubmitResponseList newres =
      OnBedPatientSubmitResponseList.fromJson(json.decode(response.body));
      return newres;
    }
  }

  Future<void> logJsonToFile(String jsonString,String fileName) async {
    try {
      final downloadsDir = Directory('/storage/emulated/0/Download');
      if (!await downloadsDir.exists()) {
        print('❌ Downloads folder not found');
        return;
      }

      final filePath = '${downloadsDir.path}/${fileName}.json';
      final file = File(filePath);
      await file.writeAsString(jsonString);

      print('✅ JSON saved to Downloads: $filePath');
    } catch (e) {
      print('❌ Error writing log file: $e');
    }
  }
}
