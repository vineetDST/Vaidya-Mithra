import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:location/location.dart';
import 'package:provider/provider.dart';
import 'package:ysr_mithra/PHCtoNWHreferral/referredcases_list.dart';
import 'package:ysr_mithra/Providers/notifiers.dart';
import 'package:ysr_mithra/models/NetworkHospital_MithraContactNumber.dart';
import 'package:ysr_mithra/models/card_address_hamlet_list_main.dart';
import 'package:ysr_mithra/models/card_address_mandal_list.dart';
import 'package:ysr_mithra/models/card_address_village_list_main.dart';
import 'package:ysr_mithra/models/casteofpatientinreferralmain.dart';
import 'package:ysr_mithra/models/communication_address_district_list_main.dart';
import 'package:ysr_mithra/models/communication_address_hamlet_list_main.dart';
import 'package:ysr_mithra/models/communication_address_mandal_list_main.dart';
import 'package:ysr_mithra/models/communication_address_village_main.dart';
import 'package:ysr_mithra/models/gerreferralcarddetailfinalliat.dart';
import 'package:ysr_mithra/models/getstatesforphcreferralcard.dart';
import 'package:ysr_mithra/models/maritalstatusmainlist.dart';
import 'package:ysr_mithra/models/network_hospital_list_main.dart';
import 'package:ysr_mithra/models/network_hospital_mithra_contact.dart';
import 'package:ysr_mithra/models/occupationofpatientreferralmain.dart';
import 'package:ysr_mithra/models/referaldistrictslistbasedonState.dart';
import 'package:ysr_mithra/models/referral_complaint_list_main.dart';
import 'package:ysr_mithra/models/referral_investigations_list.dart';
import 'package:ysr_mithra/models/referral_specialities_catagories_list_main.dart';
import 'package:ysr_mithra/models/referral_submit_response_list.dart';
import 'package:ysr_mithra/models/referral_treatments_list.dart';
import 'package:ysr_mithra/models/referralcarddetails.dart';
import 'package:ysr_mithra/models/relationshipwithfamilyheadmain.dart';
import 'package:ysr_mithra/screens/Navigation/navigation_home_screen.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
// import 'package:age/age.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';

class PHCtoNWHreferralScreen extends StatefulWidget {
  @override
  _PHCtoNWHreferralScreenState createState() => _PHCtoNWHreferralScreenState();
}

class _PHCtoNWHreferralScreenState extends State<PHCtoNWHreferralScreen> {
  ConnectivityService connectivityservice = new ConnectivityService();
  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  APIService apiService = new APIService();
  ReferralCardDetailModel referralcarddetailsmain =
      new ReferralCardDetailModel();
  CustomAlert customalert = new CustomAlert();

  List<GetReferralCardListFinal> displayreferalcardfinallistmain = [];

  GetReferralCardListFinal getreferralcardlistfinal =
      new GetReferralCardListFinal();

  List<GetReferralCardListFinal> getreferralcarddetaillist = [];

  List<MaritalStatusListList> maritalreferrallistmain = [];

  MaritalStatusListList maritalreferrallist = new MaritalStatusListList();

  List<RelationshipWithFamilyHeadList> relationwithheadreferrallistmain = [];

  RelationshipWithFamilyHeadList relationwithheadreferrallist =
      new RelationshipWithFamilyHeadList();

  List<CasteReferralList> castereferrallistmain = [];
  CasteReferralList castereferrallist = new CasteReferralList();

  List<OccupationInReferralList> occupationreferrallistmain = [];

  OccupationInReferralList occupationreferrallist =
      new OccupationInReferralList();

  List<CardAddressMandalList> cardaddressmandallistmain = [];
  CardAddressMandalList cardaddressmandallist = new CardAddressMandalList();

  Map<String, String> hash_map_for_mandal = new Map();

  List<CardAddressVillageList> cardaddressvillagelistmain = [];
  CardAddressVillageList cardaddressvillagelist = new CardAddressVillageList();

  Map<String, String> hash_map_for_village = new Map();

  List<CardAddressHamletsList> cardaddresshamletlistmain = [];
  CardAddressHamletsList cardaddresshamletlist = new CardAddressHamletsList();

  Map<String, String> hash_map_for_hamlet = new Map();

  List<CommunicationAddressDistrictList> commuaddressdistrictlistmain = [];

  List<DistrictLisbasedonState> districtlistmainbasedonstate = [];

  List<GetStatesPHCReferral> stateslistmainforPHC = [];

  CommunicationAddressDistrictList commuaddressdistrictlist =
      new CommunicationAddressDistrictList();

  DistrictLisbasedonState districtlistbasedonstate =
      new DistrictLisbasedonState();

  GetStatesPHCReferral statelistforPHC = new GetStatesPHCReferral();

  List<CommunicationAddressMandalLis> commuaddressmandallistmain = [];
  CommunicationAddressMandalLis commuaddressmandallist =
      new CommunicationAddressMandalLis();

  List<CommAddressVillageList> commuaddressvillageistmain = [];
  CommAddressVillageList commuaddressvillageist = new CommAddressVillageList();

  List<CommuAddressHamletsList> commuaddresshamletlistmain = [];
  CommuAddressHamletsList commuaddresshamletlist =
      new CommuAddressHamletsList();

  List<ReferralComplaintList> referralcomplaintlistmain = [];
  ReferralComplaintList referralcomplaintlist = new ReferralComplaintList();

  List<ReferralSpecialitiesList> referralspecialitieslistmain = [];
  ReferralSpecialitiesList referralspecialitieslist =
      new ReferralSpecialitiesList();

  List<NetworkHospitalList> networkhospitallistmain = [];
  NetworkHospitalList networkhospitallist = new NetworkHospitalList();

  List<NHospitalMithraContact> networkhospitalmithraname = [];
  NHospitalMithraContact Nhospitalmithraname = new NHospitalMithraContact();

  List<ReferralInvestigationsList> referralinvestigationlistmain = [];
  ReferralInvestigationsList referralinvestigationlist =
      new ReferralInvestigationsList();

  List<ReferralTreatmentList> referraltreatmentslistmain = [];
  ReferralTreatmentList referraltreatmentslist = new ReferralTreatmentList();

  ReferralSubmitResponseList referralsubmitresponselist =
      new ReferralSubmitResponseList();

  List SeverityTypeList = ["Mild", "Moderate", "Severe"];
  List GenderTypeList = ["FEMALE", "MALE"];

  List TransportModeListfinal = [
    "108 Ambulance",
    "Self Vehicle",
    "Public Transport",
    "Others"
  ];

  List stateList = [
    "Andhra Pradesh",
    "Other State",
  ];

  String? transportmodeselectedsend;
  ExceptionHandle? excep = new ExceptionHandle();
  ProgressDialog? progressDialog;

  int _selectcardtypevalue = -1;
  String _selectcardtypevaluesend = "UHID";

  String? secretariattype;
  bool checkedValue = false;
  bool alreadytriggered = false;
  bool maritalstatusalreadytriggered = false;
  bool relationwithfamilyheadytriggered = false;
  bool castealreadytriggered = false;
  bool occupationallreadytriggered = false;
  bool commudistrictsalreadytriggered = false;
  bool commumandalsalreadytriggeredforautosel = false;
  bool referralcomplainttriggered = false;
  bool referralcategoriestriggered = false;

  bool referralgetstatestriggered = false;

  bool referralinvestigationstriggered = false;
  bool referraltreatmentstriggered = false;

  DateTime selectedDate = DateTime.now();
  DateTime selectedreferrralDate = DateTime.now();

  DateTime referrralCallDate = DateTime.now();

  String? DateofBirthText;
  String? CardDistrict;

  String? datereferralcard;
  String? datereferralcardsend;

  String? DistrictCodeforcardaddressmandal;

  String? ServiceSentmarritalStatus;
  String? ServiceSentmarritalStatusCode;
  String? ServiceSentRelationwithFamilyhead;
  String? ServiceSentcaste;
  String? ServiceSentoccupation;
  String? ServiceSentCardAddressMandal;
  String? ServiceSentCardAddressMandalCode;
  String? ServiceSentCardAddressVillage;
  String? ServiceSentCardAddressVillageCode;
  String? ServiceSentCardAddressHamlet;
  String? ServiceSentCardAddressHamletCode;

  String? ServiceSentCommuAddresstdistrict;
  String? ServiceSentCommunAddressMandal;
  String? ServiceSentCommuAddressVillage;
  String? ServiceSentCommuAddressHamlet;

  String? MaritalDropDownSelectedvalue;
  String? RelationdropdownSelectedValue;
  String? casteDropDownSelectedvalue;
  String? occupationdropdownSelectedValue;
  String? CardMandalSelected;
  String? CardVillageSelected;
  String? CardHamletSelected;

  String? CommuDistrictSelected;
  String? CommuMandalSelected;
  String? CommuVillageSelected;
  String? CommuHamletSelected;

  String? ReferralCardDistrictSelected;
  String? ReferralCardStateSelected;
  String? ReferralCardDistrictdropdownSelected;

  String? NetworkHospitalSelected;
  String? NetworkMithraNameSelected;
  String? NetworkHospitalMithranamesel;
  String? transportmodeselected;
  String? ReferralComplaintselectedvalue;
  String? ReferralSeverityselectedvalue;
  String? ReferralCategoryselectedvalue;
  String ReferalDateStringValue = "Select Reporting Date";

  String ReferalCallDateStringValue = "Select Call Date";

  String? NoTreatmentsSelVal;
  String? NoInvestigationSelVal;
  String? Genderselectedvalue;
  String? GenderTextControllertext;
  String? GenderselectedvalueSend;
  String? RelationshipselectedvalueSend;
  String? CasteselectedvalueSend;
  String? OccupationselectedvalueSend;
  String? CardMandalselectedvalueSend;
  String? CardVillageselectedvalueSend;
  String? CardHamletselectedvalueSend;
  String? CommuDistselectedvalueSend;
  String? ServiceSentCommuAddresstdistrictcode;
  String? ServiceSentCommunAddressMandalCode;
  String? CommuMandalselectedvalueSend;
  String? ServiceSentCommuAddressVillageCode;
  String? CommuVillageselectedvalueSend;
  String? ServiceSentCommuAddressHamletCode;
  String? CommuHamletselectedvalueSend;
  String? MaritalselectedvalueSend;

  // AgeDuration? age;
  String? DateTimeinStr;
  String? yearsub;
  String? monthsub;
  String? daysub;

  String? yearsubforreport;
  String? monthsubforreport;
  String? daysubforreport;

  String? yearsubfor;
  String? monthsubfor;
  String? daysubfor;

  int? yearint;
  int? monthint;
  int? dayint;

  int? yearintforreport;
  int? monthintforreport;
  int? dayintforreport;

  int? yearintfor;
  int? monthintfor;
  int? dayintfor;

  DateTime? birthday;
  DateTime? today;
  String? yearsage;
  String? monthage;
  String? daysage;

  String? nametextofAarogyaMithraname;
  String? contactNoofAArogyaMithraContact;

  List<String>? MultipleInvestigationsSelected;
  List<String>? MultipleTreatmentsSelected;
  String? MultipleInvestigationsSelectedString;
  String? MultipleTreatmentsSelectedString;

  TextEditingController CardNumberEditTextController = TextEditingController();
  TextEditingController NameTextController = TextEditingController();
  TextEditingController GenderTextController = TextEditingController();
  TextEditingController MaritalStatusTextController = TextEditingController();
  TextEditingController AgeTextController = TextEditingController();
  TextEditingController CastetextController = TextEditingController();
  TextEditingController OccupationtextController = TextEditingController();
  TextEditingController ContactNumbertextController = TextEditingController();
  TextEditingController FamilyHeadNametextController = TextEditingController();
  TextEditingController RationCardNumbertextController =
      TextEditingController();

  TextEditingController HouseNotextController = TextEditingController();
  TextEditingController StreettextController = TextEditingController();
  TextEditingController MandaltextController = TextEditingController();
  TextEditingController VillagetextController = TextEditingController();
  TextEditingController HamlettextController = TextEditingController();
  TextEditingController LandMarkController = TextEditingController();
  var PINCODEtextController = TextEditingController();

  TextEditingController CommuHouseNotextController = TextEditingController();
  TextEditingController CommStreettextController = TextEditingController();
  TextEditingController CommMandaltextController = TextEditingController();
  TextEditingController CommVillagetextController = TextEditingController();
  TextEditingController CommHamlettextController = TextEditingController();
  TextEditingController CommLandMarkController = TextEditingController();
  TextEditingController CommPINCODEtextController = TextEditingController();
  TextEditingController NameofAarogyamithranameController =
      TextEditingController();

  TextEditingController ClinicalFindingController = TextEditingController();
  TextEditingController ProvisionalDiagnosisDoctorController =
      TextEditingController();
  TextEditingController ProvisionalDiagnosisSymptomsController =
      TextEditingController();

  TextEditingController refferenceid108Controller = TextEditingController();

  TextEditingController refferenceCallDurationController =
      TextEditingController();

  TextEditingController NWHAarogyamithraname = TextEditingController();
  TextEditingController NWHAarogyamithracontactNo = TextEditingController();

  int _1questionvalue = -1;
  String? _1questionvaluesend;

  int _ReferralTypequestionvalue = -1;
  String? _ReferralTypequestionvaluesend;

  String? mandalvalsel;
  String? villagevalsel;
  String? hamletvalsel;

  double? Latitide;
  double? Longitude;

  String? latitudesend;
  String? longitudesend;

  // final TextEditingController cardNumberController = TextEditingController();
  final FocusNode cardNumberFocusNode = FocusNode();

  @override
  void dispose() {
    cardNumberFocusNode.dispose();
    super.dispose();
  }

  void _handle10sub2iiiquestionchanges(int value) {
    setState(() {
      displayreferalcardfinallistmain.clear();
      CardNumberEditTextController.clear();
      referralcarddetailsmain.setname("null");

      _selectcardtypevalue = value;
      switch (_selectcardtypevalue) {
        case 0:
          _selectcardtypevaluesend = "Aadhaar";
          break;
        case 1:
          _selectcardtypevaluesend = "UHID";
          break;
        case 2:
          _selectcardtypevaluesend = "Ration Card";
          break;
      }
    });
  }

  _selecttypeoption(String s) {
    setState(() {
      displayreferalcardfinallistmain.clear();
      CardNumberEditTextController.clear();
      referralcarddetailsmain.setname("null");
      _selectcardtypevaluesend = s;
    });
  }

  Future<void> _selectDate(BuildContext context) async {
    DateTime selectedDateforreport = DateTime.now();
    String formattedDateforreport =
        DateFormat('dd-MM-yyyy').format(selectedDateforreport);
    yearsubfor = formattedDateforreport.substring(6, 10);
    monthsubfor = formattedDateforreport.substring(3, 5);
    daysubfor = formattedDateforreport.substring(0, 2);
    yearintfor = int.parse(yearsubfor!);
    monthintfor = int.parse(monthsubfor!);
    dayintfor = int.parse(daysubfor!);
    // print(yearsubfor);
    // print(monthsubfor);
    // print(daysubfor);

    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(1900, 8, 5),
        lastDate: DateTime(yearintfor!, monthintfor!, dayintfor!));
    if (picked != null && picked != selectedDate)
      setState(() {
        selectedDate = picked;
        // String formattedDate = DateFormat('yyyy-MM-dd').format(picked);

        String formattedDate = DateFormat('dd-MM-yyyy').format(picked);
        referralcarddetailsmain.dateOfBirth = formattedDate;
      });
  }

  Future<void> _selectreportingDate(BuildContext context) async {
    DateTime selectedDateforreport = DateTime.now();
    String formattedDateforreport =
        DateFormat('dd-MM-yyyy').format(selectedDateforreport);
    yearsubforreport = formattedDateforreport.substring(6, 10);
    monthsubforreport = formattedDateforreport.substring(3, 5);
    daysubforreport = formattedDateforreport.substring(0, 2);
    yearintforreport = int.parse(yearsubforreport!);
    monthintforreport = int.parse(monthsubforreport!);
    dayintforreport = int.parse(daysubforreport!);
    // print(yearsubforreport);
    // print(monthsubforreport);
    // print(daysubforreport);

    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedreferrralDate,
        firstDate:
            DateTime(yearintforreport!, monthintforreport!, dayintforreport!),
        // firstDate: DateTime(2021, 4, 12),
        lastDate: DateTime(2101));
    if (picked != null && picked != selectedreferrralDate)
      setState(() {
        selectedreferrralDate = picked;
        // String formattedDate = DateFormat('yyyy-MM-dd').format(picked);
        String formattedDate = DateFormat('dd-MM-yyyy').format(picked);
        ReferalDateStringValue = formattedDate;
      });
  }

  Future<void> _selectCallDate(BuildContext context) async {
    DateTime selectedDateforreport = DateTime.now();
    String formattedDateforreport =
        DateFormat('dd-MM-yyyy').format(selectedDateforreport);
    yearsubforreport = formattedDateforreport.substring(6, 10);
    monthsubforreport = formattedDateforreport.substring(3, 5);
    daysubforreport = formattedDateforreport.substring(0, 2);
    yearintforreport = int.parse(yearsubforreport!);
    monthintforreport = int.parse(monthsubforreport!);
    dayintforreport = int.parse(daysubforreport!);
    // print(yearsubforreport);
    // print(monthsubforreport);
    // print(daysubforreport);

    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: referrralCallDate,
        // firstDate: DateTime(yearintforreport, monthintforreport, dayintforreport),
        firstDate: DateTime(2021, 4, 12),
        lastDate: DateTime(2101));
    if (picked != null && picked != referrralCallDate)
      setState(() {
        referrralCallDate = picked;
        // String formattedDate = DateFormat('yyyy-MM-dd').format(picked);
        String formattedDate = DateFormat('dd-MM-yyyy').format(picked);
        ReferalCallDateStringValue = formattedDate;
      });
  }

  void _handle1questionchanges(int? value) {
    setState(() {
      _1questionvalue = value ?? -1;

      switch (_1questionvalue) {
        case 5:
          _1questionvaluesend = "Y";
/*          Fluttertoast.showToast(
              msg: 'Correct !', toastLength: Toast.LENGTH_SHORT);*/
          break;
        case 0:
          _1questionvaluesend = "N";
/*         Fluttertoast.showToast(
              msg: 'Try again !', toastLength: Toast.LENGTH_SHORT);*/
          break;
      }
    });
  }

  void _handleReferralTypequestionchanges(int? value) {
    setState(() {
      transportmodeselected = null;

      _ReferralTypequestionvalue = value ?? -1;

      switch (_ReferralTypequestionvalue) {
        case 5:
          _ReferralTypequestionvaluesend = "P";
/*          Fluttertoast.showToast(
              msg: 'Correct !', toastLength: Toast.LENGTH_SHORT);*/
          break;
        case 0:
          _ReferralTypequestionvaluesend = "E";
/*         Fluttertoast.showToast(
              msg: 'Try again !', toastLength: Toast.LENGTH_SHORT);*/
          break;
      }
    });
  }

  _showMultipleInvestigationDialog(BuildContext context) => showDialog(
      context: context,
      builder: (context) {
        final _multipleNotifier = Provider.of<MultipleNotifier>(context);
        return AlertDialog(
          insetPadding: EdgeInsets.zero,
          contentPadding: EdgeInsets.only(
              bottom: 0,
              top: MediaQuery.of(context).size.height * 0.012,
              right: 0,
              left: 0),
          clipBehavior: Clip.antiAliasWithSaveLayer,
          backgroundColor: Colors.black12,
          title: Container(
            margin: const EdgeInsets.all(0.0),
            padding: EdgeInsets.all(MediaQuery.of(context).size.height * 0.012),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                  MediaQuery.of(context).size.height * 0.007),
              color: Colors.blue,
            ),
            child: Text('Select Investigations.',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: MediaQuery.of(context).size.height * 0.026,
                    fontWeight: FontWeight.normal)),
          ),
          content: SingleChildScrollView(
            child: Container(
                width: double.infinity,
                margin: EdgeInsets.all(0.0),
                padding:
                    EdgeInsets.all(MediaQuery.of(context).size.height * 0.026),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                      MediaQuery.of(context).size.height * 0.026),
                  color: Colors.black54,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: referralinvestigationlistmain
                      .map((referralinvestigationlist) => CheckboxListTile(
                            title: Text(referralinvestigationlist.name ?? '',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.024,
                                    fontWeight: FontWeight.normal)),
                            onChanged: (value) {
                              // value
                              //     ? _multipleNotifier
                              //         .addItem(referralinvestigationlist.id ?? '')
                              //     : _multipleNotifier
                              //         .removeItem(referralinvestigationlist.id ?? '');
                              if (value == true) {
                                _multipleNotifier.addItem(
                                    referralinvestigationlist.id ?? '');
                              } else {
                                _multipleNotifier.removeItem(
                                    referralinvestigationlist.id ?? '');
                              }
                              // print(_multipleNotifier.selectedItems);
                            },
                            value: _multipleNotifier
                                .isHaveItem(referralinvestigationlist.id ?? ''),
                          ))
                      .toList(),
                )),
          ),
          actions: [
            // FlatButton(
            //     color: Colors.green,
            //     child: Text('OK'),
            //     onPressed: () {
            //       setState(() {
            //         NoInvestigationSelVal =
            //             _multipleNotifier.selectedItems.length.toString();
            //         MultipleInvestigationsSelected =
            //             _multipleNotifier.selectedItems;
            //         MultipleInvestigationsSelectedString =
            //             MultipleInvestigationsSelected.join(',');
            //       });
            //       Navigator.of(context).pop();
            //       // print(_multipleNotifier.selectedItems);
            //       // print(_multipleNotifier.selectedItems.length);
            //     })
            TextButton(
              onPressed: () {
                setState(() {
                  NoInvestigationSelVal =
                      _multipleNotifier.selectedItems.length.toString();
                  MultipleInvestigationsSelected =
                      _multipleNotifier.selectedItems;
                  MultipleInvestigationsSelectedString =
                      MultipleInvestigationsSelected?.join(',');
                });
                Navigator.of(context).pop();
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.green,
              ),
              child: const Text('OK'),
            )
          ],
        );
      });

  _showMultipleTreatmentDialog(BuildContext context) => showDialog(
      context: context,
      builder: (context) {
        final _multipleNotifier =
            Provider.of<MultipleNotifierForTreatment>(context);
        return AlertDialog(
          insetPadding: EdgeInsets.zero,
          contentPadding: EdgeInsets.only(
              bottom: 0,
              top: MediaQuery.of(context).size.height * 0.012,
              right: 0,
              left: 0),
          clipBehavior: Clip.antiAliasWithSaveLayer,
          backgroundColor: Colors.black12,
          title: Container(
            margin: const EdgeInsets.all(0.0),
            padding: EdgeInsets.all(MediaQuery.of(context).size.height * 0.012),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                  MediaQuery.of(context).size.height * 0.007),
              color: Colors.blue,
            ),
            child: Text('Select Treatments.',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: MediaQuery.of(context).size.height * 0.026,
                    fontWeight: FontWeight.normal)),
          ),
          content: SingleChildScrollView(
            child: Container(
                width: double.infinity,
                margin: EdgeInsets.all(0.0),
                padding:
                    EdgeInsets.all(MediaQuery.of(context).size.height * 0.026),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                      MediaQuery.of(context).size.height * 0.026),
                  color: Colors.black54,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: referraltreatmentslistmain
                      .map((referralinvestigationlist) => CheckboxListTile(
                            title: Text(referralinvestigationlist.name ?? '',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.024,
                                    fontWeight: FontWeight.normal)),
                            onChanged: (value) {
                              // value
                              //     ? _multipleNotifier
                              //         .addItem(referralinvestigationlist.id ?? '')
                              //     : _multipleNotifier
                              //         .removeItem(referralinvestigationlist.id ?? '');

                              if (value == true) {
                                _multipleNotifier.addItem(
                                    referralinvestigationlist.id ?? '');
                              } else {
                                _multipleNotifier.removeItem(
                                    referralinvestigationlist.id ?? '');
                              }
                              // print(_multipleNotifier.selectedItems);
                            },
                            value: _multipleNotifier
                                .isHaveItem(referralinvestigationlist.id ?? ''),
                          ))
                      .toList(),
                )),
          ),
          actions: [
            // FlatButton(
            //     color: Colors.green,
            //     child: Text('OK'),
            //     onPressed: () {
            //       Navigator.of(context).pop();
            //       // print(_multipleNotifier.selectedItems);
            //       // print(_multipleNotifier.selectedItems.length);
            //       setState(() {
            //         MultipleTreatmentsSelected =
            //             _multipleNotifier.selectedItems;
            //         MultipleTreatmentsSelectedString =
            //             MultipleTreatmentsSelected.join(',');
            //         NoTreatmentsSelVal =
            //             _multipleNotifier.selectedItems.length.toString();
            //       });
            //     })
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  MultipleTreatmentsSelected = _multipleNotifier.selectedItems;
                  MultipleTreatmentsSelectedString =
                      MultipleTreatmentsSelected?.join(',');
                  NoTreatmentsSelVal =
                      _multipleNotifier.selectedItems.length.toString();
                });
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.green,
              ),
              child: const Text('OK'),
            )
          ],
        );
      });

  @override
  void initState() {
    getLocation();
    super.initState();
  }

  getLocation() async {
    var location = new Location();
    location.onLocationChanged.listen((currentLocation) {
      Latitide = currentLocation.latitude;
      Longitude = currentLocation.longitude;

      latitudesend = Latitide.toString();
      longitudesend = Longitude.toString();

      print("currentLocation");
      print(currentLocation.latitude);
      print(currentLocation.longitude);
    });
  }

  Map<String, int> getAgeBreakdown(DateTime birthDate) {
    final now = DateTime.now();
    int years = now.year - birthDate.year;
    int months = now.month - birthDate.month;
    int days = now.day - birthDate.day;

    if (days < 0) {
      final prevMonth = DateTime(now.year, now.month, 0); // days in last month
      days += prevMonth.day;
      months -= 1;
    }

    if (months < 0) {
      months += 12;
      years -= 1;
    }

    return {'years': years, 'months': months, 'days': days};
  }

  @override
  Widget build(BuildContext context) {
    TextStyle style20titlename = new TextStyle(
        inherit: true,
        fontSize: MediaQuery.of(context).size.height * 0.027,
        color: Colors.black87);
    TextStyle style16titlevalue = new TextStyle(
        inherit: true,
        fontSize: MediaQuery.of(context).size.height * 0.024,
        color: Colors.black54);
    TextStyle style16hinttitlevalue = new TextStyle(
        inherit: true,
        fontSize: MediaQuery.of(context).size.height * 0.024,
        color: Colors.black26);

    // FocusScope.of(context).requestFocus(new FocusNode());
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);

    /* setState(() {
      DateTime selectedDateforreport = DateTime.now();
      String formattedDateforreport = DateFormat('dd-MM-yyyy').format(selectedDateforreport);
      yearsubforreport = formattedDateforreport.substring(6, 10);
      monthsubforreport = formattedDateforreport.substring(3, 5);
      daysubforreport = formattedDateforreport.substring(0, 2);
      yearintforreport = int.parse(yearsub);
      monthintforreport = int.parse(monthsub);
      dayintforreport = int.parse(daysub);
      // print(yearsubforreport);
      // print(monthsubforreport);
      // print(daysubforreport);
    });
*/
    setState(() {
      NameTextController.text = referralcarddetailsmain.name != null
          ? referralcarddetailsmain.name!
          : "Patient Name";

      if (referralcarddetailsmain.gender != null &&
          referralcarddetailsmain.gender == "F") {
        GenderTextControllertext = "FEMALE";
      } else if (referralcarddetailsmain.gender != null &&
          referralcarddetailsmain.gender == "M") {
        GenderTextControllertext = "MALE";
      } else {
        GenderTextControllertext = "Gender";
      }

      if (Genderselectedvalue == null) {
        GenderselectedvalueSend = referralcarddetailsmain.gender;
      } else if (Genderselectedvalue == "FEMALE") {
        GenderselectedvalueSend = "F";
      } else {
        GenderselectedvalueSend = "M";
      }

      DateofBirthText = referralcarddetailsmain.dateOfBirth != null
          ? referralcarddetailsmain.dateOfBirth
          : "Patient DOB";

      DateTimeinStr = referralcarddetailsmain.dateOfBirth != null
          ? referralcarddetailsmain.dateOfBirth
          : "000000000000";
      /* yearsub = DateTimeinStr.substring(0,4);
       monthsub = DateTimeinStr.substring(5,7);
       daysub = DateTimeinStr.substring(8,10);*/

      yearsub = DateTimeinStr!.substring(6, 10);
      monthsub = DateTimeinStr!.substring(3, 5);
      daysub = DateTimeinStr!.substring(0, 2);

      yearint = int.parse(yearsub!);
      monthint = int.parse(monthsub!);
      dayint = int.parse(daysub!);

      birthday = DateTime(yearint!, monthint!, dayint!);
      today = DateTime.now();

      // age = Age.dateDifference(
      //     fromDate: birthday, toDate: today, includeToDate: false);
      //
      // yearsage = age.years.toString();
      // monthage = age.months.toString();
      // daysage = age.days.toString();

      final age = getAgeBreakdown(birthday!);
      yearsage = age['years'].toString();
      monthage = age['months'].toString();
      daysage = age['days'].toString();

      if (referralcarddetailsmain.age != null) {
        AgeTextController.text =
            "${yearsage} Years ${monthage} Months ${daysage} Days";
      } else if (referralcarddetailsmain.dateOfBirth != null) {
        AgeTextController.text =
            "${yearsage} Years ${monthage} Months ${daysage} Days";
      } else {
        AgeTextController.text = "Age Not Found";
      }

      if (RelationdropdownSelectedValue == null) {
        RelationshipselectedvalueSend = referralcarddetailsmain.relationCode;
      } else {
        RelationshipselectedvalueSend = RelationdropdownSelectedValue;
      }

      if (casteDropDownSelectedvalue == null) {
        CasteselectedvalueSend = referralcarddetailsmain.caste;
      } else {
        CasteselectedvalueSend = casteDropDownSelectedvalue;
      }

      if (occupationdropdownSelectedValue == null) {
        OccupationselectedvalueSend = referralcarddetailsmain.occupationCode;
      } else {
        OccupationselectedvalueSend = occupationdropdownSelectedValue;
      }

      CardDistrict = referralcarddetailsmain.districtName != null
          ? referralcarddetailsmain.districtName
          : "District Name1";
      DistrictCodeforcardaddressmandal =
          referralcarddetailsmain.districtCode != null
              ? referralcarddetailsmain.districtCode
              : "";
      ServiceSentCardAddressMandal = referralcarddetailsmain.mandalName != null
          ? referralcarddetailsmain.mandalName
          : "Mandal Name";
      ServiceSentCardAddressMandalCode =
          referralcarddetailsmain.mandalCode != null
              ? referralcarddetailsmain.mandalCode
              : "";

      if (CardMandalSelected == null) {
        CardMandalselectedvalueSend = ServiceSentCardAddressMandalCode;
      } else {
        CardMandalselectedvalueSend = CardMandalSelected;
      }

      ServiceSentCardAddressVillage =
          referralcarddetailsmain.villageName != null
              ? referralcarddetailsmain.villageName
              : "Village Name";
      ServiceSentCardAddressVillageCode =
          referralcarddetailsmain.villageCode != null
              ? referralcarddetailsmain.villageCode
              : "";

      if (CardVillageSelected == null) {
        CardVillageselectedvalueSend = ServiceSentCardAddressVillageCode;
      } else {
        CardVillageselectedvalueSend = CardVillageSelected;
      }

      ServiceSentCardAddressHamlet = referralcarddetailsmain.hamletName != null
          ? referralcarddetailsmain.hamletName
          : "Hamlet Name";
      ServiceSentCardAddressHamletCode =
          referralcarddetailsmain.hamletCode != null
              ? referralcarddetailsmain.hamletCode
              : "";

      if (CardHamletSelected == null) {
        CardHamletselectedvalueSend = ServiceSentCardAddressHamletCode;
      } else {
        CardHamletselectedvalueSend = CardHamletSelected;
      }

      ServiceSentmarritalStatus =
          referralcarddetailsmain.maritialStatusName != null
              ? referralcarddetailsmain.maritialStatusName
              : "Marital Status";
      ServiceSentmarritalStatusCode =
          referralcarddetailsmain.maritialStatus != null
              ? referralcarddetailsmain.maritialStatus
              : "";

      if (MaritalDropDownSelectedvalue == null) {
        MaritalselectedvalueSend = ServiceSentmarritalStatusCode;
      } else {
        MaritalselectedvalueSend = MaritalDropDownSelectedvalue;
      }

      DateTime myselectedreferrralDate = DateTime.now();
      datereferralcardsend =
          DateFormat('dd-MM-yyyy').format(myselectedreferrralDate);

      // datereferralcardsend= DateFormat('yyyy-MM-dd').format(myselectedreferrralDate);
      /*  datereferralcard = referralcarddetailsmain.refDate != null ? referralcarddetailsmain.refDate : "Referral Date";
      datereferralcardsend = datereferralcard.substring(0,10);*/

      if (transportmodeselected == "108 Ambulance") {
        transportmodeselectedsend = "108";
      } else if (transportmodeselected == "Self Vehicle") {
        transportmodeselectedsend = "self";
      } else if (transportmodeselected == "Public Transport") {
        transportmodeselectedsend = "public";
      } else {
        transportmodeselectedsend = "others";
      }

      if (transportmodeselectedsend == "108" &&
          refferenceid108Controller.text == "") {
        refferenceid108Controller.text == "";
      }

      if (_1questionvaluesend == "Y" && NWHAarogyamithraname.text == "") {
        NWHAarogyamithraname.text == "";
      }

      if (_1questionvaluesend == "Y" && NWHAarogyamithracontactNo.text == "") {
        NWHAarogyamithracontactNo.text == "";
      }

      RationCardNumbertextController.text =
          referralcarddetailsmain.householdcardno != null
              ? referralcarddetailsmain.householdcardno!
              : "Patient Ration CardNumber";

      // PINCODEtextController.text = referralcarddetailsmain.pinCode != null ? referralcarddetailsmain.pinCode : PINCODEtextController.text;
      // PINCODEtextController.value = TextEditingValue(text:referralcarddetailsmain.pinCode != null ? referralcarddetailsmain.pinCode : PINCODEtextController.text);
      // PINCODEtextController.text = referralcarddetailsmain.pinCode;

      ServiceSentRelationwithFamilyhead =
          referralcarddetailsmain.relationName != null
              ? referralcarddetailsmain.relationName
              : "RelationShip With FamilyHead ";
      ServiceSentcaste = referralcarddetailsmain.casteName != null
          ? referralcarddetailsmain.casteName
          : "Caste ";
      ServiceSentoccupation = referralcarddetailsmain.occupation != null
          ? referralcarddetailsmain.occupation
          : "Occupation ";

      if (checkedValue == false) {
        setState(() {
          /*  CommuHouseNotextController.text = "";
          CommStreettextController.text = "";
          CommPINCODEtextController.text = "";*/

          ServiceSentCommuAddresstdistrict = "District";
          ServiceSentCommunAddressMandal = "Mandal";
          ServiceSentCommuAddressVillage = "Village";
          ServiceSentCommuAddressHamlet = "Hamlet";

          ServiceSentCommuAddresstdistrictcode = "";
          ServiceSentCommunAddressMandalCode = "";
          ServiceSentCommuAddressVillageCode = "";
          ServiceSentCommuAddressHamletCode = "";
        });
      } else {
        setState(() {
          /*CommuHouseNotextController.text = HouseNotextController.text;
          CommStreettextController.text = StreettextController.text;
*/

          if (referralcarddetailsmain.districtCode != null) {
            ServiceSentCommuAddresstdistrict = CardDistrict;
          } else {
            ServiceSentCommuAddresstdistrict =
                referralcarddetailsmain.districtName != null
                    ? referralcarddetailsmain.districtName
                    : "District Name";
          }

          ServiceSentCommunAddressMandal =
              referralcarddetailsmain.mandalName != null
                  ? referralcarddetailsmain.mandalName
                  : mandalvalsel;

          ServiceSentCommuAddressVillage =
              referralcarddetailsmain.villageName != null
                  ? referralcarddetailsmain.villageName
                  : villagevalsel;

          ServiceSentCommuAddressHamlet =
              referralcarddetailsmain.hamletName != null
                  ? referralcarddetailsmain.hamletName
                  : hamletvalsel;

          ServiceSentCommuAddresstdistrictcode =
              referralcarddetailsmain.districtCode != null
                  ? referralcarddetailsmain.districtCode
                  : "";

          ServiceSentCommunAddressMandalCode =
              referralcarddetailsmain.mandalCode != null
                  ? referralcarddetailsmain.mandalCode
                  : "";

          ServiceSentCommuAddressVillageCode =
              referralcarddetailsmain.villageCode != null
                  ? referralcarddetailsmain.villageCode
                  : "";

          ServiceSentCommuAddressHamletCode =
              referralcarddetailsmain.hamletCode != null
                  ? referralcarddetailsmain.hamletCode
                  : "";

          if (referralcarddetailsmain.districtCode != null) {
            if (!commumandalsalreadytriggeredforautosel) {
              DoAPICallForCommuAddressMandalListAutoSelect(
                  referralcarddetailsmain.districtCode ?? '');
              commumandalsalreadytriggeredforautosel = true;
            }
          }
        });
      }

      if (CommuDistrictSelected == null && checkedValue == true) {
        CommuDistselectedvalueSend = ServiceSentCommuAddresstdistrictcode;
      } else {
        CommuDistselectedvalueSend = CommuDistrictSelected;
      }

      if (CommuMandalSelected == null && checkedValue == true) {
        CommuMandalselectedvalueSend = ServiceSentCommunAddressMandalCode;
      } else {
        CommuMandalselectedvalueSend = CommuMandalSelected;
      }

      if (CommuVillageSelected == null && checkedValue == true) {
        CommuVillageselectedvalueSend = ServiceSentCommuAddressVillageCode;
      } else {
        CommuVillageselectedvalueSend = CommuVillageSelected;
      }

      if (CommuHamletSelected == null && checkedValue == true) {
        CommuHamletselectedvalueSend = ServiceSentCommuAddressHamletCode;
      } else {
        CommuHamletselectedvalueSend = CommuHamletSelected;
      }

      /*     if(networkhospitalmithraname!= null)
        {
          for(int i = 0; i < networkhospitalmithraname.length; i++ ) {
            Nhospitalmithraname = networkhospitalmithraname[i];
          }
        }*/

/*
      if(networkhospitalmithraname== null)
      {
        nametextofAarogyaMithraname = "Not Found";
        contactNoofAArogyaMithraContact = "Not Found";
      }
      else{
        for(int i = 0; i < networkhospitalmithraname.length; i++ )
        {

          Nhospitalmithraname = networkhospitalmithraname[0];
          nametextofAarogyaMithraname = networkhospitalmithraname[0].name;
          nametextofAarogyaMithraname = networkhospitalmithraname[0].mobileNo;
        }

      }*/

      /*  CommuHouseNotextController.text = "House No";
      CommStreettextController.text = "Street";
      CommMandaltextController.text = "Mandal";
      CommVillagetextController.text = "Village";
      CommHamlettextController.text = "Hamlet";
      CommPINCODEtextController.text = "PIN CODE";*/
    });

    return Theme(
      data: ThemeData().copyWith(
        dividerColor: Colors.transparent,
      ),
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Colors.grey.shade300,
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
            title: Text("PHC to NWH Referral"),
            centerTitle: true,
            // leading: Icon(Icons.menu),
            // backgroundColor: Colors.redAccent,

            actions: <Widget>[
              IconButton(
                  icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
            ]),
        body: Material(
          child: Scrollbar(
            child: Form(
              key: globalFormKey,
              child: ListView(children: <Widget>[
                Container(
                  margin: EdgeInsets.all(0),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(0),
                        topRight: Radius.circular(0),
                        bottomLeft: Radius.circular(
                            MediaQuery.of(context).size.height * 0.013),
                        bottomRight: Radius.circular(
                            MediaQuery.of(context).size.height * 0.013),
                      ),
                    ),
                    margin: const EdgeInsets.all(0),
                    color: Colors.blueGrey[100],
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                            margin: EdgeInsets.all(5),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: <Widget>[
                                Container(
                                    padding: EdgeInsets.only(
                                        top: 0, bottom: 0, left: 0),
                                    child: Text("Select any one Option.",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.029,
                                          // fontWeight: FontWeight.bold
                                        ))),
                                SizedBox(
                                    height: MediaQuery.of(context).size.height *
                                        0.013),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
/*


                                  Row(
                                      mainAxisAlignment:MainAxisAlignment.spaceEvenly,
                                      mainAxisSize: MainAxisSize.min,
                                      children: <Widget>[
                                        new Radio(
                                          value: 0,
                                          groupValue: _selectcardtypevalue,
                                          onChanged:
                                              _handle10sub2iiiquestionchanges,
                                        ),
                                        new Container(
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Colors.black,
                                              //                   <--- border color
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(MediaQuery.of(context).size.height * 0.013),
                                            color: _selectcardtypevalue == -1 ||
                                                    _selectcardtypevalue == 1 ||
                                                    _selectcardtypevalue == 2
                                                ? Colors.white
                                                : Colors.green,
                                          ),
                                          //     width: MediaQuery.of(context).size.height * 0.070,
                                          padding: EdgeInsets.all(MediaQuery.of(context).size.height * 0.003),

                                          child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: MediaQuery.of(context).size.height * 0.003,
                                                      horizontal: 0),
                                                  child: Text(
                                                    "Aadhaar",
                                                    style: _selectcardtypevalue ==
                                                                -1 ||
                                                            _selectcardtypevalue ==
                                                                1 ||
                                                            _selectcardtypevalue ==
                                                                2
                                                        ? new TextStyle(
                                                            fontSize: MediaQuery.of(context).size.height * 0.022,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            color: Colors.black)
                                                        : new TextStyle(
                                                            fontSize: MediaQuery.of(context).size.height * 0.022,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color:
                                                                Colors.white),
                                                  ),
                                                ),
                                              ]),
                                        ),
                                      ]),
                                  Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: <Widget>[
                                        new Radio(
                                          value: 1,
                                          groupValue: _selectcardtypevalue,
                                          onChanged:
                                              _handle10sub2iiiquestionchanges,
                                        ),
                                        new Container(
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Colors.black,
                                              //                   <--- border color
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(MediaQuery.of(context).size.height * 0.013),
                                            color: _selectcardtypevalue == -1 ||
                                                    _selectcardtypevalue == 0 ||
                                                    _selectcardtypevalue == 2
                                                ? Colors.white
                                                : Colors.green,
                                          ),
                                          //     width: MediaQuery.of(context).size.height * 0.070,
                                          padding: EdgeInsets.all(MediaQuery.of(context).size.height * 0.003),

                                          child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: MediaQuery.of(context).size.height * 0.003,
                                                      horizontal: 0),
                                                  child: Text(
                                                    "UHID",
                                                    style: _selectcardtypevalue ==
                                                                -1 ||
                                                            _selectcardtypevalue ==
                                                                0 ||
                                                            _selectcardtypevalue ==
                                                                2
                                                        ? new TextStyle(
                                                            fontSize: MediaQuery.of(context).size.height * 0.022,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            color: Colors.black)
                                                        : new TextStyle(
                                                            fontSize: MediaQuery.of(context).size.height * 0.022,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color:
                                                                Colors.white),
                                                  ),
                                                ),
                                              ]),
                                        ),
                                      ]),
                                  Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: <Widget>[
                                        new Radio(
                                          value: 2,
                                          groupValue: _selectcardtypevalue,
                                          onChanged:
                                              _handle10sub2iiiquestionchanges,
                                        ),
                                        new Container(
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Colors.black,
                                              //                   <--- border color
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(MediaQuery.of(context).size.height * 0.013),
                                            color: _selectcardtypevalue == -1 ||
                                                    _selectcardtypevalue == 0 ||
                                                    _selectcardtypevalue == 1
                                                ? Colors.white
                                                : Colors.green,
                                          ),
                                          //     width: MediaQuery.of(context).size.height * 0.070,
                                          padding: EdgeInsets.all(MediaQuery.of(context).size.height * 0.003),

                                          child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 2,
                                                      horizontal: 0),
                                                  child: Text(
                                                    "Ration Card",
                                                    style: _selectcardtypevalue ==
                                                                -1 ||
                                                            _selectcardtypevalue ==
                                                                0 ||
                                                            _selectcardtypevalue ==
                                                                1
                                                        ? new TextStyle(
                                                            fontSize: MediaQuery.of(context).size.height * 0.022,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            color: Colors.black)
                                                        : new TextStyle(
                                                            fontSize: MediaQuery.of(context).size.height * 0.022,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color:
                                                                Colors.white),
                                                  ),
                                                ),
                                              ]),
                                        ),
                                      ]),



*/

                                    ActionChip(
                                      label: Text("Aadhaar"),
                                      labelStyle: TextStyle(
                                          color: Colors.white,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.023),
                                      backgroundColor:
                                          _selectcardtypevaluesend == "Aadhaar"
                                              ? Colors.green
                                              : Colors.grey.shade600,
                                      onPressed: () =>
                                          _selecttypeoption("Aadhaar"),
                                    ),
                                    ActionChip(
                                      label: Text("UHID"),
                                      labelStyle: TextStyle(
                                          color: Colors.white,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.023),
                                      backgroundColor:
                                          _selectcardtypevaluesend == "UHID"
                                              ? Colors.green
                                              : Colors.grey.shade600,
                                      onPressed: () =>
                                          _selecttypeoption("UHID"),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Container(
                            height: MediaQuery.of(context).size.height * 0.160,
                            child:

                                /* Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            Expanded(
                              flex: 2,
                              child: */

                                Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Container(
                                    padding: EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.065,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.065,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.005,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.010),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.013),
                                        color: Colors.white,
                                        border: Border.all(
                                          color: Colors.blue,
                                          //                   <--- border color
                                          width: 2.0,
                                        ),
                                      ),
                                      padding: EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.015,
                                          right: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.015,
                                          top: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.005),
                                      // color: Colors.white,
                                      child: new TextFormField(
                                        // maxLengthEnforced: true,

                                        enabled:
                                            _selectcardtypevaluesend == null
                                                ? false
                                                : true,

                                        inputFormatters: [
                                          // MaskTextInputFormatter(mask: "###.###.###-##", filter: {"#": RegExp(r'[0-9]')}),
                                          LengthLimitingTextInputFormatter(15),
                                          FilteringTextInputFormatter.allow(
                                              RegExp('[a-zA-Z0-9/]'))
                                        ],

                                        obscureText: _selectcardtypevaluesend ==
                                                "Aadhaar"
                                            ? true
                                            : false,

                                        // obscureText: PasswordEditTextController.text.length < 8 ? hidePassword : ,

                                        obscuringCharacter: "#",

                                        autofocus: false,
                                        textCapitalization:
                                            TextCapitalization.characters,
                                        focusNode: cardNumberFocusNode,
                                        controller:
                                            CardNumberEditTextController,
                                        style: TextStyle(color: Colors.black54),
                                        keyboardType: TextInputType.text,
                                        /* onSaved: (input) => loginRequestModel.password =
                                base64.encode(utf8.encode(input)),*/
                                        validator: (input) => (input?.length ??
                                                    0) <
                                                3 // input.length < 3
                                            ? "Card Number should be more than 3 characters"
                                            : null,
                                        // obscureText: hidePassword,
                                        decoration: new InputDecoration(
                                          filled: true,
                                          fillColor: Colors.white,
                                          hintText: _selectcardtypevaluesend ==
                                                  "Aadhaar"
                                              ? "Enter Aadhaar Number"
                                              : "Enter UHID Number",
                                          hintStyle:
                                              TextStyle(color: Colors.black45),
                                          /*focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5.0),
                              ),*/
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Container(
                                    padding: EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.150,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.150,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.010,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.010),
                                    child: Container(
                                        alignment: Alignment.center,
                                        // color: Colors.blue[300],
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                                MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.013),
                                            gradient: LinearGradient(
                                                begin: Alignment.centerLeft,
                                                end: Alignment.centerRight,
                                                stops: [
                                                  0.5,
                                                  0.9
                                                ],
                                                colors: [
                                                  Colors.blue[900]!,
                                                  Colors.blue[900]!
                                                ])),
                                        // child: FlatButton(
                                        //   onPressed: () {
                                        //     setState(() {
                                        //       displayreferalcardfinallistmain
                                        //           .clear();
                                        //       // referralcarddetailsmain;
                                        //     });
                                        //
                                        //     setState(() {
                                        //       LandMarkController.clear();
                                        //       CommLandMarkController.clear();
                                        //       ReferralComplaintselectedvalue =
                                        //           null;
                                        //       ReferralSeverityselectedvalue =
                                        //           null;
                                        //       ReferralCategoryselectedvalue =
                                        //           null;
                                        //       NetworkHospitalSelected = null;
                                        //       NetworkHospitalMithranamesel = null;
                                        //       transportmodeselected = null;
                                        //       ReferralCardDistrictSelected = null;
                                        //       ReferralCardDistrictdropdownSelected =
                                        //           null;
                                        //       CardMandalSelected = null;
                                        //       cardaddressmandallistmain.clear();
                                        //       CardVillageSelected = null;
                                        //       cardaddressvillagelistmain.clear();
                                        //       CardHamletSelected = null;
                                        //       cardaddresshamletlistmain.clear();
                                        //       CommuDistrictSelected = null;
                                        //       CommuMandalSelected = null;
                                        //       commuaddressmandallistmain.clear();
                                        //       CommuVillageSelected = null;
                                        //       commuaddressvillageistmain.clear();
                                        //       CommuHamletSelected = null;
                                        //       commuaddresshamletlistmain.clear();
                                        //       PINCODEtextController.clear();
                                        //       CommuHouseNotextController.clear();
                                        //       CommStreettextController.clear();
                                        //       CommPINCODEtextController.clear();
                                        //       bool alreadytriggered = false;
                                        //       Genderselectedvalue = null;
                                        //       MaritalDropDownSelectedvalue = null;
                                        //       RelationdropdownSelectedValue =
                                        //           null;
                                        //       casteDropDownSelectedvalue = null;
                                        //       occupationdropdownSelectedValue =
                                        //           null;
                                        //       _1questionvalue = -1;
                                        //       _ReferralTypequestionvalue = -1;
                                        //       MultipleTreatmentsSelected = null;
                                        //       MultipleTreatmentsSelectedString =
                                        //           "";
                                        //       NoTreatmentsSelVal = null;
                                        //       MultipleInvestigationsSelected =
                                        //           null;
                                        //       ReferralCardStateSelected = null;
                                        //       MultipleInvestigationsSelectedString =
                                        //           "";
                                        //       NoInvestigationSelVal = null;
                                        //       ReferalDateStringValue =
                                        //           "Select Reporting Date";
                                        //       ReferalCallDateStringValue =
                                        //           "Select Call Date";
                                        //       checkedValue = false;
                                        //       ClinicalFindingController.clear();
                                        //       ProvisionalDiagnosisDoctorController
                                        //           .clear();
                                        //       ProvisionalDiagnosisSymptomsController
                                        //           .clear();
                                        //       refferenceid108Controller.clear();
                                        //       refferenceCallDurationController
                                        //           .clear();
                                        //       NWHAarogyamithraname.clear();
                                        //       NWHAarogyamithracontactNo.clear();
                                        //       networkhospitallistmain.clear();
                                        //       networkhospitalmithraname.clear();
                                        //       commuaddressmandallistmain.clear();
                                        //       _1questionvaluesend = "";
                                        //       _ReferralTypequestionvaluesend = "";
                                        //       selectedreferrralDate =
                                        //           DateTime.now();
                                        //       NameofAarogyamithranameController
                                        //           .clear();
                                        //     });
                                        //
                                        //     DoAPICall();
                                        //   },
                                        //   child: Text(
                                        //     "GET DETAILS",
                                        //     style: TextStyle(color: Colors.white),
                                        //   ),
                                        //   shape: StadiumBorder(),
                                        // ),
                                        child: TextButton(
                                          onPressed: () {
                                            // FocusScope.of(context).requestFocus(
                                            //     cardNumberFocusNode); // keeps focus
                                            setState(() {
                                              displayreferalcardfinallistmain
                                                  .clear();
                                            });

                                            setState(() {
                                              LandMarkController.clear();
                                              CommLandMarkController.clear();
                                              ReferralComplaintselectedvalue =
                                                  null;
                                              ReferralSeverityselectedvalue =
                                                  null;
                                              ReferralCategoryselectedvalue =
                                                  null;
                                              NetworkHospitalSelected = null;
                                              NetworkHospitalMithranamesel =
                                                  null;
                                              transportmodeselected = null;
                                              ReferralCardDistrictSelected =
                                                  null;
                                              ReferralCardDistrictdropdownSelected =
                                                  null;
                                              CardMandalSelected = null;
                                              cardaddressmandallistmain.clear();
                                              CardVillageSelected = null;
                                              cardaddressvillagelistmain
                                                  .clear();
                                              CardHamletSelected = null;
                                              cardaddresshamletlistmain.clear();
                                              CommuDistrictSelected = null;
                                              CommuMandalSelected = null;
                                              commuaddressmandallistmain
                                                  .clear();
                                              CommuVillageSelected = null;
                                              commuaddressvillageistmain
                                                  .clear();
                                              CommuHamletSelected = null;
                                              commuaddresshamletlistmain
                                                  .clear();
                                              PINCODEtextController.clear();
                                              CommuHouseNotextController
                                                  .clear();
                                              CommStreettextController.clear();
                                              CommPINCODEtextController.clear();
                                              bool alreadytriggered = false;
                                              Genderselectedvalue = null;
                                              MaritalDropDownSelectedvalue =
                                                  null;
                                              RelationdropdownSelectedValue =
                                                  null;
                                              casteDropDownSelectedvalue = null;
                                              occupationdropdownSelectedValue =
                                                  null;
                                              _1questionvalue = -1;
                                              _ReferralTypequestionvalue = -1;
                                              MultipleTreatmentsSelected = null;
                                              MultipleTreatmentsSelectedString =
                                                  "";
                                              NoTreatmentsSelVal = null;
                                              MultipleInvestigationsSelected =
                                                  null;
                                              ReferralCardStateSelected = null;
                                              MultipleInvestigationsSelectedString =
                                                  "";
                                              NoInvestigationSelVal = null;
                                              ReferalDateStringValue =
                                                  "Select Reporting Date";
                                              ReferalCallDateStringValue =
                                                  "Select Call Date";
                                              checkedValue = false;
                                              ClinicalFindingController.clear();
                                              ProvisionalDiagnosisDoctorController
                                                  .clear();
                                              ProvisionalDiagnosisSymptomsController
                                                  .clear();
                                              refferenceid108Controller.clear();
                                              refferenceCallDurationController
                                                  .clear();
                                              NWHAarogyamithraname.clear();
                                              NWHAarogyamithracontactNo.clear();
                                              networkhospitallistmain.clear();
                                              networkhospitalmithraname.clear();
                                              commuaddressmandallistmain
                                                  .clear();
                                              _1questionvaluesend = "";
                                              _ReferralTypequestionvaluesend =
                                                  "";
                                              selectedreferrralDate =
                                                  DateTime.now();
                                              NameofAarogyamithranameController
                                                  .clear();
                                            });

                                            DoAPICall();
                                          },
                                          style: TextButton.styleFrom(
                                            backgroundColor: Colors
                                                .blue, // Replace with original color if needed
                                            shape: const StadiumBorder(),
                                          ),
                                          child: const Text(
                                            "GET DETAILS",
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                        )),
                                  ),
                                ),
                              ],
                            ),

                            /*   ),
                          ],
                        ),*/
                          ),
                        ]),
                  ),
                ),
                Visibility(
                  visible: referralcarddetailsmain.name != null &&
                          referralcarddetailsmain.name != "null"
                      ? false
                      : true,
                  child: Container(
                    child: ListView.builder(
                      physics: ScrollPhysics(),
                      // physics: const AlwaysScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: displayreferalcardfinallistmain.length,
                      itemBuilder: (BuildContext context, int index) {
                        getreferralcardlistfinal =
                            displayreferalcardfinallistmain[index];

                        return Container(
                          height: MediaQuery.of(context).size.height * 0.150,
                          padding: EdgeInsets.symmetric(
                              horizontal:
                                  MediaQuery.of(context).size.height * 0.016,
                              vertical:
                                  MediaQuery.of(context).size.height * 0.004),
                          color: Colors.white,
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                LandMarkController.clear();
                                CommLandMarkController.clear();
                                ReferralComplaintselectedvalue = null;
                                ReferralSeverityselectedvalue = null;
                                ReferralCategoryselectedvalue = null;
                                NetworkHospitalSelected = null;
                                NetworkHospitalMithranamesel = null;
                                transportmodeselected = null;
                                ReferralCardDistrictSelected = null;
                                ReferralCardDistrictdropdownSelected = null;
                                CardMandalSelected = null;
                                cardaddressmandallistmain.clear();
                                CardVillageSelected = null;
                                cardaddressvillagelistmain.clear();
                                CardHamletSelected = null;
                                cardaddresshamletlistmain.clear();
                                CommuDistrictSelected = null;
                                CommuMandalSelected = null;
                                commuaddressmandallistmain.clear();
                                CommuVillageSelected = null;
                                commuaddressvillageistmain.clear();
                                CommuHamletSelected = null;
                                commuaddresshamletlistmain.clear();
                                PINCODEtextController.clear();
                                CommuHouseNotextController.clear();
                                CommStreettextController.clear();
                                CommPINCODEtextController.clear();
                                bool alreadytriggered = false;
                                Genderselectedvalue = null;
                                MaritalDropDownSelectedvalue = null;
                                RelationdropdownSelectedValue = null;
                                casteDropDownSelectedvalue = null;
                                occupationdropdownSelectedValue = null;
                                _1questionvalue = -1;
                                _ReferralTypequestionvalue = -1;
                                MultipleTreatmentsSelected = null;
                                MultipleTreatmentsSelectedString = "";
                                NoTreatmentsSelVal = null;
                                MultipleInvestigationsSelected = null;
                                ReferralCardStateSelected = null;
                                MultipleInvestigationsSelectedString = "";
                                NoInvestigationSelVal = null;
                                ReferalDateStringValue =
                                    "Select Reporting Date";
                                ReferalCallDateStringValue = "Select Call Date";
                                checkedValue = false;
                                ClinicalFindingController.clear();
                                ProvisionalDiagnosisDoctorController.clear();
                                ProvisionalDiagnosisSymptomsController.clear();
                                refferenceid108Controller.clear();
                                refferenceCallDurationController.clear();
                                NWHAarogyamithraname.clear();
                                NWHAarogyamithracontactNo.clear();
                                networkhospitallistmain.clear();
                                networkhospitalmithraname.clear();
                                commuaddressmandallistmain.clear();
                                _1questionvaluesend = "";
                                _ReferralTypequestionvaluesend = "";
                                selectedreferrralDate = DateTime.now();
                                NameofAarogyamithranameController.clear();
                              });
                              DoAPICallforRationCard(
                                  displayreferalcardfinallistmain[index]
                                          .patientCardNo ??
                                      '');
                              progressDialog?.showMaterial(
                                  title: "Loading Data",
                                  message: "Please wait");
                              // Fluttertoast.showToast(msg: "Selected ${index}", toastLength: Toast.LENGTH_SHORT);
                            },
                            child: Card(
                              color: Colors.blueGrey[50],
                              child: Column(
                                children: <Widget>[
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      color: Colors.blue[100],
                                      padding: EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.025),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Align(
                                              alignment: Alignment.centerLeft,
                                              child: Icon(Icons.person)),
                                          Container(
                                              margin: EdgeInsets.only(
                                                  left: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.012),
                                              child: Text(
                                                getreferralcardlistfinal
                                                            .memberName !=
                                                        null
                                                    ? getreferralcardlistfinal
                                                        .memberName!
                                                    : "Name",
                                                style: TextStyle(
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.024),
                                              ))
                                        ],
                                      ),
                                    ),
                                  ),

                                  Expanded(
                                    flex: 3,
                                    child: Container(
                                      alignment: Alignment.topLeft,
                                      padding: EdgeInsets.all(
                                          MediaQuery.of(context).size.height *
                                              0.007),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.max,
                                        children: <Widget>[
                                          Text(
                                            "Relation With Family Head : ",
                                            style: TextStyle(
                                                // fontWeight: FontWeight.bold,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.024,
                                                color: Colors.black87),
                                          ),
                                          SizedBox(
                                              height: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.007),
                                          Text(
                                              getreferralcardlistfinal
                                                          .relationName !=
                                                      null
                                                  ? getreferralcardlistfinal
                                                      .relationName!
                                                  : "Relation with family head",
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                  color: Colors.blue,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.022)),

                                          /* Expanded(
                                        flex: 1,
                                        child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: <Widget>[
                                              Text(
                                                "Card Number : ",
                                                style: TextStyle(
                                                    // fontWeight: FontWeight.bold,
                                                    fontSize: 18.0,
                                                    color: Colors.black87),
                                              ),
                                              Text(
                                                  getreferralcardlistfinal
                                                              .rationCardNumber !=
                                                          null
                                                      ? getreferralcardlistfinal
                                                          .rationCardNumber
                                                      : "Card Number",
                                                  overflow:
                                                  TextOverflow
                                                      .ellipsis,
                                                  style: TextStyle(
                                                      color: Colors.black54,
                                                      fontSize: 16)),
                                            ]),
                                      ),
                                      const SizedBox(height: 5.0),*/
                                          /*Expanded(
                                        flex: 1,
                                        child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: <Widget>[
                                              Text(
                                                "Relation With Family Head : ",
                                                style: TextStyle(
                                                    // fontWeight: FontWeight.bold,
                                                    fontSize: 18.0,
                                                    color: Colors.black87),
                                              ),
                                              Text(
                                                  getreferralcardlistfinal
                                                              .relation !=
                                                          null
                                                      ? getreferralcardlistfinal
                                                          .relation
                                                      : "Relation with family head",
                                                  overflow:
                                                  TextOverflow
                                                      .ellipsis,
                                                  style: TextStyle(
                                                      color: Colors.blue,
                                                      fontSize: 16)),
                                            ]),
                                      ),*/
                                        ],
                                      ),
                                    ),
                                  ),

                                  // ),
                                ],

                                // ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Visibility(
                  visible: referralcarddetailsmain.name != null &&
                          referralcarddetailsmain.name != "null"
                      ? true
                      : false,
                  child: Container(
                    child: Padding(
                        padding: EdgeInsets.symmetric(
                            vertical:
                                MediaQuery.of(context).size.height * 0.013,
                            horizontal:
                                MediaQuery.of(context).size.height * 0.027),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text("Patient Details : ",
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                      color: Colors.blue[900],
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.030,
                                      fontWeight: FontWeight.bold)),
                              SizedBox(
                                  height: MediaQuery.of(context).size.height *
                                      0.013),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Name",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: TextFormField(
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[a-zA-Z0-9 ]'))
                                          ],
                                          autofocus: false,
                                          controller: NameTextController,
                                          decoration: new InputDecoration(
                                            border: InputBorder.none,
                                            hintText: "Patient name",
                                            hintStyle: style16hinttitlevalue,
                                          ),
                                          style: style16titlevalue,
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Gender",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value: Genderselectedvalue,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: style16titlevalue,
                                                    hint: Text(
                                                        GenderTextControllertext ??
                                                            '',
                                                        style:
                                                            style16titlevalue),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        Genderselectedvalue =
                                                            newValue;
                                                      });
                                                      setState(() async {
                                                        // DoAPICall();

                                                        // print(Genderselectedvalue);
                                                      });
                                                    },
                                                    items: GenderTypeList?.map(
                                                            (item) {
                                                          String slocname =
                                                              referralcomplaintlist
                                                                      .name ??
                                                                  '';
                                                          // print(slocname);
                                                          return new DropdownMenuItem(
                                                            child: new Text(
                                                              item != null
                                                                  ? "${item}"
                                                                  : "Select Gender",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                            value:
                                                                item.toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Marital Status",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value:
                                                        MaritalDropDownSelectedvalue,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: style16titlevalue,
                                                    hint: Text(
                                                        ServiceSentmarritalStatus ??
                                                            '',
                                                        style:
                                                            style16titlevalue),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        MaritalDropDownSelectedvalue =
                                                            newValue;
                                                      });
                                                      setState(() async {
                                                        // DoAPICall();

                                                        // print(MaritalDropDownSelectedvalue);
                                                      });
                                                    },
                                                    items: maritalreferrallistmain
                                                            ?.map(
                                                                (maritalreferrallist) {
                                                          String slocname =
                                                              maritalreferrallist
                                                                      .name ??
                                                                  '';
                                                          // print(slocname);
                                                          return new DropdownMenuItem(
                                                            child: new Text(
                                                              maritalreferrallist
                                                                          .name !=
                                                                      null
                                                                  ? "${maritalreferrallist.name}"
                                                                  : "Marital Status",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                            value:
                                                                maritalreferrallist
                                                                    .id
                                                                    .toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Date of Birth",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          // color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding:
                                            const EdgeInsets.only(left: 0.0),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: SizedBox(
                                          width: double.infinity,
                                          height: double.infinity,
                                          // child: FlatButton(
                                          //   color: Colors.grey[200],
                                          //   onPressed: () =>
                                          //       _selectDate(context),
                                          //   child: Text(DateofBirthText,
                                          //       style: TextStyle(
                                          //           color: Colors.black54,
                                          //           fontSize:
                                          //               MediaQuery.of(context)
                                          //                       .size
                                          //                       .height *
                                          //                   0.025)),
                                          // ),
                                          child: TextButton(
                                            style: TextButton.styleFrom(
                                              backgroundColor: Colors.grey[200],
                                            ),
                                            onPressed: () =>
                                                _selectDate(context),
                                            child: Text(
                                              DateofBirthText ?? '',
                                              style: TextStyle(
                                                color: Colors.black54,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.025,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Age",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: TextFormField(
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[a-zA-Z0-9 ]'))
                                          ],
                                          autofocus: false,
                                          controller: AgeTextController,
                                          decoration: new InputDecoration(
                                            border: InputBorder.none,
                                            hintText: "Age",
                                            hintStyle: TextStyle(
                                                color: Colors.black26,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.025),
                                          ),
                                          style: style16titlevalue,
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Relationship with family head",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value:
                                                        RelationdropdownSelectedValue,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                    ),
                                                    hint: Text(
                                                        ServiceSentRelationwithFamilyhead ??
                                                            '',
                                                        style:
                                                            style16titlevalue),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        RelationdropdownSelectedValue =
                                                            newValue;
                                                      });
                                                      setState(() async {
                                                        // DoAPICall();

                                                        // print(RelationdropdownSelectedValue);
                                                      });
                                                    },
                                                    items: relationwithheadreferrallistmain
                                                            ?.map(
                                                                (relationwithheadreferrallist) {
                                                          String slocname =
                                                              relationwithheadreferrallist
                                                                      .name ??
                                                                  '';
                                                          // print(slocname);
                                                          return new DropdownMenuItem(
                                                            child: new Text(
                                                              relationwithheadreferrallist
                                                                          .name !=
                                                                      null
                                                                  ? "${relationwithheadreferrallist.name}"
                                                                  : "District Name",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                            value:
                                                                relationwithheadreferrallist
                                                                    .id
                                                                    .toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Caste",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value:
                                                        casteDropDownSelectedvalue,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                    ),
                                                    hint: Text(
                                                        ServiceSentcaste ?? '',
                                                        style:
                                                            style16titlevalue),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        casteDropDownSelectedvalue =
                                                            newValue;
                                                      });
                                                      setState(() async {
                                                        // DoAPICall();

                                                        // print(casteDropDownSelectedvalue);
                                                      });
                                                    },
                                                    items: castereferrallistmain
                                                            ?.map(
                                                                (relationwithheadreferrallist) {
                                                          String slocname =
                                                              relationwithheadreferrallist
                                                                      .name ??
                                                                  '';
                                                          // print(slocname);
                                                          return new DropdownMenuItem(
                                                            child: new Text(
                                                              relationwithheadreferrallist
                                                                          .name !=
                                                                      null
                                                                  ? "${relationwithheadreferrallist.name}"
                                                                  : "Caste Name",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                            value:
                                                                relationwithheadreferrallist
                                                                    .id
                                                                    .toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Occupation",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value:
                                                        occupationdropdownSelectedValue,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                    ),
                                                    hint: Text(
                                                        ServiceSentoccupation ??
                                                            '',
                                                        style:
                                                            style16titlevalue),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        occupationdropdownSelectedValue =
                                                            newValue;
                                                      });
                                                      setState(() async {
                                                        // DoAPICall();

                                                        // print(occupationdropdownSelectedValue);
                                                      });
                                                    },
                                                    items: occupationreferrallistmain
                                                            ?.map(
                                                                (relationwithheadreferrallist) {
                                                          String slocname =
                                                              relationwithheadreferrallist
                                                                      .name ??
                                                                  '';
                                                          // print(slocname);
                                                          return new DropdownMenuItem(
                                                            child: new Text(
                                                              relationwithheadreferrallist
                                                                          .name !=
                                                                      null
                                                                  ? "${relationwithheadreferrallist.name}"
                                                                  : "Occupation Name",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                            value:
                                                                relationwithheadreferrallist
                                                                    .id
                                                                    .toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Contact Number",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: TextFormField(
                                            autofocus: false,
                                            controller:
                                                ContactNumbertextController,
                                            keyboardType: TextInputType.number,
                                            decoration: new InputDecoration(
                                              border: InputBorder.none,
                                              hintText: "Contact Number",
                                              hintStyle: TextStyle(
                                                  color: Colors.black26,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.025),
                                            ),
                                            style: style16titlevalue,
                                            inputFormatters: [
                                              LengthLimitingTextInputFormatter(
                                                  10),
                                            ]),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Family Head Name",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: TextFormField(
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[a-zA-Z0-9 ]'))
                                          ],
                                          autofocus: false,
                                          controller:
                                              FamilyHeadNametextController,
                                          decoration: new InputDecoration(
                                            border: InputBorder.none,
                                            hintText: "Family Head Name",
                                            hintStyle: TextStyle(
                                                color: Colors.black26,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.025),
                                          ),
                                          style: style16titlevalue,
                                        ),
                                      ),
                                    ]),
                              ),

                              /* Container(
                              child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text("Ration Card Number",
                                        textAlign: TextAlign.start,
                                        style: style20titlename),
                                    Container(
                                      margin: EdgeInsets.only(bottom: MediaQuery.of(context).size.height * 0.013),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.013),
                                        color: Colors.grey[200],
                                      ),
                                      alignment: Alignment.centerLeft,
                                      padding:
                                           EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.022),
                                      height:
                                          MediaQuery.of(context).size.height *
                                              0.070,
                                      child: TextFormField(
                                        readOnly: true,
                                        inputFormatters: [
                                          FilteringTextInputFormatter.allow(
                                              RegExp('[a-zA-Z0-9/ ]'))
                                        ],
                                        autofocus: false,
                                        controller:
                                            RationCardNumbertextController,
                                        decoration: new InputDecoration(
                                          border: InputBorder.none,
                                          hintText: "Ration Card Number",
                                          hintStyle: TextStyle(
                                              color: Colors.black26,
                                              fontSize: MediaQuery.of(context).size.height * 0.025),
                                        ),
                                        style: style16titlevalue,
                                      ),
                                    ),
                                  ]),

                            ),*/

                              Text("Card Address : ",
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                      color: Colors.blue[900],
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.027,
                                      fontWeight: FontWeight.bold)),
                              SizedBox(
                                  height: MediaQuery.of(context).size.height *
                                      0.013),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("House No",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: TextFormField(
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[a-zA-Z0-9-/ ]'))
                                          ],
                                          autofocus: false,
                                          controller: HouseNotextController,
                                          decoration: new InputDecoration(
                                            border: InputBorder.none,
                                            hintText: "House No",
                                            hintStyle: TextStyle(
                                                color: Colors.black26,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.025),
                                          ),
                                          style: style16titlevalue,
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Street",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: TextFormField(
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[a-zA-Z0-9-/ ]'))
                                          ],
                                          autofocus: false,
                                          controller: StreettextController,
                                          decoration: new InputDecoration(
                                            border: InputBorder.none,
                                            hintText: "Street",
                                            hintStyle: TextStyle(
                                                color: Colors.black26,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.025),
                                          ),
                                          style: style16titlevalue,
                                        ),
                                      ),
                                    ]),
                              ),
                              Visibility(
                                visible:
                                    referralcarddetailsmain.districtCode != null
                                        ? true
                                        : false,
                                child: Container(
                                  child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text("District",
                                            textAlign: TextAlign.start,
                                            style: style20titlename),
                                        Container(
                                          margin: EdgeInsets.only(
                                              bottom: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                                MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.013),
                                            color: Colors.grey[200],
                                          ),
                                          alignment: Alignment.centerLeft,
                                          padding: EdgeInsets.only(
                                              left: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.022),
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.070,
                                          // color: Colors.grey[200],
                                          child: Text(CardDistrict ?? '',
                                              style: style16titlevalue),
                                        ),
                                      ]),
                                ),
                              ),

                              /*  Visibility(
                          visible: referralcarddetailsmain.districtCode == null
                              ? true
                              : false,
                          child:
                            Container(
                              child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text("District",
                                        textAlign: TextAlign.start,
                                        style: style20titlename),
                                    Container(
                                      margin: EdgeInsets.only(bottom: MediaQuery.of(context).size.height * 0.013),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.013),
                                        color: Colors.grey[200],
                                      ),
                                      alignment: Alignment.centerLeft,
                                      padding:
                                      EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.022),
                                      height:
                                      MediaQuery.of(context).size.height *
                                          0.070,
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: <Widget>[
                                          Expanded(
                                            child: DropdownButtonHideUnderline(
                                              child: ButtonTheme(
                                                alignedDropdown: true,
                                                child: DropdownButton<String>(
                                                  isExpanded: true,
                                                  value:
                                                  ReferralCardDistrictdropdownSelected,
                                                  iconSize: MediaQuery.of(context).size.height * 0.040,
                                                  // icon: (null),
                                                  style: style16titlevalue,
                                                  hint: Text("Select District",
                                                      style: TextStyle(
                                                        color: Colors.black26,
                                                        fontSize: MediaQuery.of(context).size.height * 0.025,
                                                      )),
                                                  onChanged: (String newValue) {
                                                    setState(() {
                                                      ReferralCardDistrictdropdownSelected =
                                                          newValue;
                                                    });
                                                    setState(() async {
                                                      CardMandalSelected = null;
                                                      CardVillageSelected = null;
                                                      CardHamletSelected = null;
                                                      GetCaseMandalListWithProgress(newValue);
                                                      progressDialog.showMaterial(
                                                          title: "Loading Data",
                                                          message:
                                                          "Please wait");
                                                      // print(ReferralCardDistrictdropdownSelected);
                                                    });
                                                  },

                                                  items: commuaddressdistrictlistmain
                                                      ?.map(
                                                          (commuaddressdistrictlist) {
                                                        String slocname =
                                                            commuaddressdistrictlist
                                                                .locName;
                                                        // print(slocname);
                                                        return new DropdownMenuItem(
                                                          child: new Text(
                                                            commuaddressdistrictlist
                                                                .locName !=
                                                                null
                                                                ? "${commuaddressdistrictlist.locName}"
                                                                : "District Name",
                                                            overflow:
                                                            TextOverflow
                                                                .ellipsis,
                                                            style: style16titlevalue,
                                                          ),
                                                          value:
                                                          commuaddressdistrictlist
                                                              .locId
                                                              .toString(),
                                                        );
                                                      })?.toList() ??
                                                      [],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ]),
                            ),
                      ),*/

                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Mandal",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value: CardMandalSelected,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                    ),
                                                    hint: Text(
                                                        ServiceSentCardAddressMandal ??
                                                            '',
                                                        style:
                                                            style16titlevalue),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        CardMandalSelected =
                                                            newValue;
                                                        mandalvalsel =
                                                            hash_map_for_mandal[
                                                                newValue];
                                                        // Fluttertoast.showToast(msg: mandalvalsel, toastLength: Toast.LENGTH_SHORT);
                                                      });

                                                      setState(() {
                                                        CardVillageSelected =
                                                        null;
                                                        CardHamletSelected =
                                                        null;
                                                      });
                                                      progressDialog?.showMaterial(
                                                          title:
                                                          "Loading Data",
                                                          message:
                                                          "Please wait");

                                                        DoAPICallForCardAddressVillageList(
                                                            newValue ?? '');

                                                        // print(CardMandalSelected);

                                                    },
                                                    items: cardaddressmandallistmain
                                                            ?.map(
                                                                (cardaddressmandallist) {
                                                          String slocname =
                                                              cardaddressmandallist
                                                                      .locName ??
                                                                  '';
                                                          // print(slocname);
                                                          return new DropdownMenuItem(
                                                            child: new Text(
                                                              cardaddressmandallist
                                                                          .locName !=
                                                                      null
                                                                  ? "${cardaddressmandallist.locName}"
                                                                  : "Mandal Name",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                            value:
                                                                cardaddressmandallist
                                                                    .locId
                                                                    .toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Village",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value: CardVillageSelected,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                    ),
                                                    hint: Text(
                                                        ServiceSentCardAddressVillage ??
                                                            '',
                                                        style:
                                                            style16titlevalue),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        CardVillageSelected =
                                                            newValue;

                                                        villagevalsel =
                                                            hash_map_for_village[
                                                                newValue];
                                                        // Fluttertoast.showToast(msg: villagevalsel, toastLength: Toast.LENGTH_SHORT);
                                                      });
                                                      setState(() {
                                                        CardHamletSelected = null;
                                                      });
                                                      progressDialog?.showMaterial(
                                                        title: "Loading Data",
                                                        message: "Please wait",
                                                      );
                                                      DoAPICallForCardAddressHamletsList(newValue ?? '');

                                                      // setState(() async {
                                                      //   CardHamletSelected =
                                                      //       null;
                                                      //   DoAPICallForCardAddressHamletsList(
                                                      //       newValue ?? '');
                                                      //   progressDialog?.showMaterial(
                                                      //       title:
                                                      //           "Loading Data",
                                                      //       message:
                                                      //           "Please wait");
                                                      //   // print(CardVillageSelected);
                                                      // });
                                                    },
                                                    items: cardaddressvillagelistmain
                                                            ?.map(
                                                                (cardaddressvillagelist) {
                                                          String slocname =
                                                              cardaddressvillagelist
                                                                      .locName ??
                                                                  '';
                                                          // print(slocname);
                                                          return new DropdownMenuItem(
                                                            child: new Text(
                                                              cardaddressvillagelist
                                                                          .locName !=
                                                                      null
                                                                  ? "${cardaddressvillagelist.locName}"
                                                                  : "Village Name",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                            value:
                                                                cardaddressvillagelist
                                                                    .locId
                                                                    .toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Hamlet",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value: CardHamletSelected,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                    ),
                                                    hint: Text(
                                                        ServiceSentCardAddressHamlet ??
                                                            '',
                                                        style:
                                                            style16titlevalue),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        CardHamletSelected =
                                                            newValue;

                                                        hamletvalsel =
                                                            hash_map_for_hamlet[
                                                                newValue];
                                                        // Fluttertoast.showToast(msg: hamletvalsel, toastLength: Toast.LENGTH_SHORT);
                                                      });
                                                      // setState(() async {
                                                        /* DoAPICallForCardAddressVillageList(newValue);
                                                  progressDialog.showMaterial(title: "Loading Data", message: "Please wait");*/
                                                        // print(CardHamletSelected);
                                                      // });
                                                    },
                                                    items: cardaddresshamletlistmain
                                                            ?.map(
                                                                (cardaddresshamletlist) {
                                                          String slocname =
                                                              cardaddresshamletlist
                                                                      .locName ??
                                                                  '';
                                                          // print(slocname);
                                                          return new DropdownMenuItem(
                                                            child: new Text(
                                                              cardaddresshamletlist
                                                                          .locName !=
                                                                      null
                                                                  ? "${cardaddresshamletlist.locName}"
                                                                  : "Hamlet Name",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                            value:
                                                                cardaddresshamletlist
                                                                    .locId
                                                                    .toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Land Mark",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: TextFormField(
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[a-zA-Z0-9 ]'))
                                          ],
                                          autofocus: false,
                                          controller: LandMarkController,
                                          decoration: new InputDecoration(
                                            border: InputBorder.none,
                                            hintText: "Enter Land Mark",
                                            hintStyle: TextStyle(
                                                color: Colors.black26,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.025),
                                          ),
                                          style: style16titlevalue,
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("PIN CODE",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: TextFormField(
                                          inputFormatters: [
                                            LengthLimitingTextInputFormatter(6),
                                          ],
                                          enableSuggestions: true,
                                          // initialValue: "I am smart",
                                          /*  onSaved: (val) {
                                            setState(() {
                                              // PINCODEtextController.text = referralcarddetailsmain.pinCode != null ? val : val;
                                              PINCODEtextController.text = val;
                                            });

                                        },*/
                                          autofocus: false,
                                          keyboardType: TextInputType.number,
                                          controller: PINCODEtextController,
                                          decoration: new InputDecoration(
                                            border: InputBorder.none,
                                            hintText: "PIN CODE",
                                            hintStyle: TextStyle(
                                                color: Colors.black26,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.025),
                                          ),
                                          style: style16titlevalue,
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      CheckboxListTile(
                                        title: Text(
                                            "If the Card and Communication address are same check here. "),
                                        value: checkedValue,
                                        onChanged: (newValue) {
                                          setState(() {
                                            checkedValue = newValue ?? false;

                                            if (checkedValue == false) {
                                              setState(() {
                                                CommuHouseNotextController
                                                    .text = "";
                                                CommStreettextController.text =
                                                    "";
                                                ServiceSentCommuAddresstdistrict =
                                                    "District";
                                                ServiceSentCommunAddressMandal =
                                                    "Mandal";
                                                ServiceSentCommuAddressVillage =
                                                    "Village";
                                                ServiceSentCommuAddressHamlet =
                                                    "Hamlet";
                                                CommPINCODEtextController.text =
                                                    "";
                                              });
                                            } else {
                                              setState(() {
                                                CommuHouseNotextController
                                                        .text =
                                                    HouseNotextController.text;
                                                CommStreettextController.text =
                                                    StreettextController.text;
                                                CommPINCODEtextController.text =
                                                    PINCODEtextController.text;
                                              });
                                            }
                                          });
                                        },
                                        controlAffinity: ListTileControlAffinity
                                            .leading, //  <-- leading Checkbox
                                      ),
                                    ]),
                              ),
                              Text("Communication Address : ",
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                      color: Colors.blue[900],
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.027,
                                      fontWeight: FontWeight.bold)),
                              SizedBox(
                                  height: MediaQuery.of(context).size.height *
                                      0.013),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("House No",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: TextFormField(
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[a-zA-Z0-9-/ ]'))
                                          ],
                                          autofocus: false,
                                          controller:
                                              CommuHouseNotextController,
                                          decoration: new InputDecoration(
                                            border: InputBorder.none,
                                            hintText: "House No",
                                            hintStyle: TextStyle(
                                                color: Colors.black26,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.025),
                                          ),
                                          style: style16titlevalue,
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Street",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: TextFormField(
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[a-zA-Z0-9-/ ]'))
                                          ],
                                          autofocus: false,
                                          controller: CommStreettextController,
                                          decoration: new InputDecoration(
                                            border: InputBorder.none,
                                            hintText: "Street",
                                            hintStyle: TextStyle(
                                                color: Colors.black26,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.025),
                                          ),
                                          style: style16titlevalue,
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("District",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value:
                                                        CommuDistrictSelected,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                    ),
                                                    hint: Text(
                                                        ServiceSentCommuAddresstdistrict ??
                                                            '',
                                                        style:
                                                            style16titlevalue),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        CommuDistrictSelected =
                                                            newValue;
                                                      });
                                                      setState(() async {
                                                        CommuMandalSelected =
                                                            null;
                                                        CommuVillageSelected =
                                                            null;
                                                        CommuHamletSelected =
                                                            null;
                                                        DoAPICallForCommuAddressMandalList(
                                                            newValue ?? '');
                                                        progressDialog?.showMaterial(
                                                            title:
                                                                "Loading Data",
                                                            message:
                                                                "Please wait");
                                                        // print(CommuDistrictSelected);
                                                      });
                                                    },

                                                    items: commuaddressdistrictlistmain
                                                            ?.map(
                                                                (commuaddressdistrictlist) {
                                                          String slocname =
                                                              commuaddressdistrictlist
                                                                      .locName ??
                                                                  '';
                                                          // print(slocname);
                                                          return new DropdownMenuItem(
                                                            child: new Text(
                                                              commuaddressdistrictlist
                                                                          .locName !=
                                                                      null
                                                                  ? "${commuaddressdistrictlist.locName}"
                                                                  : "District Name",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                            value:
                                                                commuaddressdistrictlist
                                                                    .locId
                                                                    .toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Mandal",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value: CommuMandalSelected,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                    ),
                                                    hint: Text(
                                                        ServiceSentCommunAddressMandal ??
                                                            '',
                                                        style:
                                                            style16titlevalue),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        CommuMandalSelected =
                                                            newValue;
                                                      });
                                                      setState(() async {
                                                        CommuVillageSelected =
                                                            null;
                                                        DoAPICallForCommuAddressVillageList(
                                                            newValue ?? '');
                                                        progressDialog?.showMaterial(
                                                            title:
                                                                "Loading Data",
                                                            message:
                                                                "Please wait");
                                                        // print(CommuMandalSelected);
                                                      });
                                                    },

                                                    items: commuaddressmandallistmain
                                                            ?.map(
                                                                (commuaddressmandallist) {
                                                          String slocname =
                                                              commuaddressmandallist
                                                                      .locName ??
                                                                  '';
                                                          // print(slocname);
                                                          return new DropdownMenuItem(
                                                            child: new Text(
                                                              commuaddressmandallist
                                                                          .locName !=
                                                                      null
                                                                  ? "${commuaddressmandallist.locName}"
                                                                  : "Mandal Name",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                            value:
                                                                commuaddressmandallist
                                                                    .locId
                                                                    .toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Village",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,

                                                    value: CommuVillageSelected,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                    ),
                                                    hint: Text(
                                                        ServiceSentCommuAddressVillage ??
                                                            '',
                                                        style:
                                                            style16titlevalue),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        CommuVillageSelected =
                                                            newValue;
                                                      });
                                                      setState(() async {
                                                        CommuHamletSelected =
                                                            null;
                                                        DoAPICallForCommuAddressHamletsList(
                                                            newValue ?? '');
                                                        progressDialog?.showMaterial(
                                                            title:
                                                                "Loading Data",
                                                            message:
                                                                "Please wait");
                                                        // print(CommuVillageSelected);
                                                      });
                                                    },
                                                    items: commuaddressvillageistmain
                                                            ?.map(
                                                                (commuaddressvillageist) {
                                                          String slocname =
                                                              commuaddressvillageist
                                                                      .locName ??
                                                                  '';
                                                          // print(slocname);
                                                          return new DropdownMenuItem(
                                                            child: new Text(
                                                              commuaddressvillageist
                                                                          .locName !=
                                                                      null
                                                                  ? "${commuaddressvillageist.locName}"
                                                                  : "Village Name",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                            value:
                                                                commuaddressvillageist
                                                                    .locId
                                                                    .toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Hamlet",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value: CommuHamletSelected,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                    ),
                                                    hint: Text(
                                                        ServiceSentCommuAddressHamlet ??
                                                            '',
                                                        style:
                                                            style16titlevalue),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        CommuHamletSelected =
                                                            newValue;
                                                      });
                                                      /* setState(() async {
                                                    DoAPICallForCardAddressVillageList(
                                                        newValue);
                                                    progressDialog.showMaterial(
                                                        title: "Loading Data",
                                                        message: "Please wait");
                                                    // print(CommuHamletSelected);
                                                  });*/
                                                    },
                                                    items: commuaddresshamletlistmain
                                                            ?.map(
                                                                (commuaddresshamletlist) {
                                                          String slocname =
                                                              commuaddresshamletlist
                                                                      .locName ??
                                                                  '';
                                                          // print(slocname);
                                                          return new DropdownMenuItem(
                                                            child: new Text(
                                                              commuaddresshamletlist
                                                                          .locName !=
                                                                      null
                                                                  ? "${commuaddresshamletlist.locName}"
                                                                  : "Hamlet Name",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                            value:
                                                                commuaddresshamletlist
                                                                    .locId
                                                                    .toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Land Mark",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: TextFormField(
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[a-zA-Z0-9 ]'))
                                          ],
                                          autofocus: false,
                                          controller: CommLandMarkController,
                                          decoration: new InputDecoration(
                                            border: InputBorder.none,
                                            hintText: "Enter Land Mark",
                                            hintStyle: TextStyle(
                                                color: Colors.black26,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.025),
                                          ),
                                          style: style16titlevalue,
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("PIN CODE",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: TextFormField(
                                          inputFormatters: [
                                            LengthLimitingTextInputFormatter(6),
                                          ],
                                          autofocus: false,
                                          keyboardType: TextInputType.number,
                                          controller: CommPINCODEtextController,
                                          decoration: new InputDecoration(
                                            border: InputBorder.none,
                                            hintText: "PIN CODE",
                                            hintStyle: TextStyle(
                                                color: Colors.black26,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.025),
                                          ),
                                          style: style16titlevalue,
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Select Complaints",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value:
                                                        ReferralComplaintselectedvalue,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: style16titlevalue,
                                                    hint: Text(
                                                        "Select Complaints",
                                                        style: TextStyle(
                                                          color: Colors.black45,
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.025,
                                                        )),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        ReferralComplaintselectedvalue =
                                                            newValue;
                                                      });
                                                      setState(() async {
                                                        // DoAPICall();

                                                        // print(ReferralComplaintselectedvalue);
                                                      });
                                                    },
                                                    items: referralcomplaintlistmain
                                                            ?.map(
                                                                (referralcomplaintlist) {
                                                          String slocname =
                                                              referralcomplaintlist
                                                                      .name ??
                                                                  '';
                                                          // print(slocname);
                                                          return new DropdownMenuItem(
                                                            child: new Text(
                                                              referralcomplaintlist
                                                                          .name !=
                                                                      null
                                                                  ? "${referralcomplaintlist.name}"
                                                                  : "Select Complaints",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                            value:
                                                                referralcomplaintlist
                                                                    .name
                                                                    .toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Select Severity",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value:
                                                        ReferralSeverityselectedvalue,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: style16titlevalue,
                                                    hint: Text(
                                                        "Select Severity",
                                                        style: TextStyle(
                                                          color: Colors.black45,
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.025,
                                                        )),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        ReferralSeverityselectedvalue =
                                                            newValue;
                                                      });
                                                      setState(() async {
                                                        // DoAPICall();

                                                        // print(ReferralSeverityselectedvalue);
                                                      });
                                                    },
                                                    items:
                                                        SeverityTypeList?.map(
                                                                (item) {
                                                              String slocname =
                                                                  referralcomplaintlist
                                                                          .name ??
                                                                      '';
                                                              // print(slocname);
                                                              return new DropdownMenuItem(
                                                                child: new Text(
                                                                  item != null
                                                                      ? "${item}"
                                                                      : "Select Severity",
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                ),
                                                                value: item
                                                                    .toString(),
                                                              );
                                                            })?.toList() ??
                                                            [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Clinical Findings",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: TextFormField(
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[a-zA-Z0-9 ]'))
                                          ],
                                          autofocus: false,
                                          controller: ClinicalFindingController,
                                          decoration: new InputDecoration(
                                            border: InputBorder.none,
                                            hintText: "Clinical Findings",
                                            hintStyle: TextStyle(
                                                color: Colors.black26,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.025),
                                          ),
                                          style: style16titlevalue,
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Select Investigation",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          // color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding:
                                            const EdgeInsets.only(left: 0.0),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: SizedBox(
                                          width: double.infinity,
                                          height: double.infinity,
                                          // child: FlatButton(
                                          //   color: Colors.grey[200],
                                          //   onPressed: () =>
                                          //       _showMultipleInvestigationDialog(
                                          //           context),
                                          //   child: Text(
                                          //       NoInvestigationSelVal != null
                                          //           ? "${NoInvestigationSelVal} Investigations Selected"
                                          //           : "Select Investigation",
                                          //       style: TextStyle(
                                          //           color: Colors.black54,
                                          //           fontSize:
                                          //               MediaQuery.of(context)
                                          //                       .size
                                          //                       .height *
                                          //                   0.025)),
                                          // ),
                                          child: TextButton(
                                            style: TextButton.styleFrom(
                                              backgroundColor: Colors.grey[200],
                                            ),
                                            onPressed: () =>
                                                _showMultipleInvestigationDialog(
                                                    context),
                                            child: Text(
                                              NoInvestigationSelVal != null
                                                  ? "${NoInvestigationSelVal} Investigations Selected"
                                                  : "Select Investigation",
                                              style: TextStyle(
                                                color: Colors.black54,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.025,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                          "Provisional Diagnosis(As given by the Health Camp Doctor)",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: TextFormField(
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[a-zA-Z0-9 ]'))
                                          ],
                                          autofocus: false,
                                          controller:
                                              ProvisionalDiagnosisDoctorController,
                                          decoration: new InputDecoration(
                                            border: InputBorder.none,
                                            hintText:
                                                "Enter Provisional Diagnosis",
                                            hintStyle: TextStyle(
                                                color: Colors.black26,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.025),
                                          ),
                                          style: style16titlevalue,
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                          "Provisional Diagnosis(As suggested by the symptoms)",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: TextFormField(
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[a-zA-Z0-9 ]'))
                                          ],
                                          autofocus: false,
                                          controller:
                                              ProvisionalDiagnosisSymptomsController,
                                          decoration: new InputDecoration(
                                            border: InputBorder.none,
                                            hintText:
                                                " Enter Provisional Diagnosis",
                                            hintStyle: TextStyle(
                                                color: Colors.black26,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.025),
                                          ),
                                          style: style16titlevalue,
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Select Treatment",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          // color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding:
                                            const EdgeInsets.only(left: 0.0),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: SizedBox(
                                          width: double.infinity,
                                          height: double.infinity,
                                          // child: FlatButton(
                                          //   color: Colors.grey[200],
                                          //   onPressed: () =>
                                          //       _showMultipleTreatmentDialog(
                                          //           context),
                                          //
                                          //   // print("${greeting}, ${person}!");
                                          //   //
                                          //   child: Text(
                                          //       NoTreatmentsSelVal != null
                                          //           ? "${NoTreatmentsSelVal} Treatments Selected"
                                          //           : "Select Treatment",
                                          //       style: TextStyle(
                                          //           color: Colors.black54,
                                          //           fontSize:
                                          //               MediaQuery.of(context)
                                          //                       .size
                                          //                       .height *
                                          //                   0.025)),
                                          // ),
                                          child: TextButton(
                                            style: TextButton.styleFrom(
                                              backgroundColor: Colors.grey[200],
                                            ),
                                            onPressed: () =>
                                                _showMultipleTreatmentDialog(
                                                    context),
                                            child: Text(
                                              NoTreatmentsSelVal != null
                                                  ? "${NoTreatmentsSelVal} Treatments Selected"
                                                  : "Select Treatment",
                                              style: TextStyle(
                                                color: Colors.black54,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.025,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ]),
                              ),
                              Text("Referral Card : ",
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                      color: Colors.blue[900],
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.027,
                                      fontWeight: FontWeight.bold)),
                              SizedBox(
                                  height: MediaQuery.of(context).size.height *
                                      0.013),
                              Container(
                                margin: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        0.003,
                                    bottom: MediaQuery.of(context).size.height *
                                        0.013),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Container(
                                        padding: EdgeInsets.only(
                                            top: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.007,
                                            bottom:
                                                MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.007),
                                        child: Text(
                                            "Please select the Referral Type",
                                            style: TextStyle(
                                                inherit: true,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.026,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black87))),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: <Widget>[
                                        Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: <Widget>[
                                              new Radio(
                                                value: 5,
                                                groupValue:
                                                    _ReferralTypequestionvalue,
                                                onChanged:
                                                    _handleReferralTypequestionchanges,
                                              ),
                                              new Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.013),
                                                  color: _ReferralTypequestionvalue ==
                                                              -1 ||
                                                          _ReferralTypequestionvalue ==
                                                              0
                                                      ? Colors.white
                                                      : Colors.green,
                                                  boxShadow: [
                                                    BoxShadow(spreadRadius: 1),
                                                  ],
                                                ),
                                                //     width: MediaQuery.of(context).size.height * 0.070,
                                                padding: EdgeInsets.all(5.0),
                                                child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: <Widget>[
                                                      Container(
                                                        padding: EdgeInsets.symmetric(
                                                            vertical: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.003,
                                                            horizontal:
                                                                MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.010),
                                                        child: Text(
                                                          'Planned',
                                                          style: _ReferralTypequestionvalue ==
                                                                      -1 ||
                                                                  _ReferralTypequestionvalue ==
                                                                      0
                                                              ? new TextStyle(
                                                                  fontSize: MediaQuery.of(context)
                                                                          .size
                                                                          .height *
                                                                      0.022,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  color: Colors
                                                                      .black)
                                                              : new TextStyle(
                                                                  fontSize: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.022,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color: Colors
                                                                      .white),
                                                        ),
                                                      ),
                                                    ]),
                                              ),
                                            ]),
                                        Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: <Widget>[
                                              new Radio(
                                                value: 0,
                                                groupValue:
                                                    _ReferralTypequestionvalue,
                                                onChanged:
                                                    _handleReferralTypequestionchanges,
                                              ),
                                              new Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.013),
                                                  color: _ReferralTypequestionvalue ==
                                                              -1 ||
                                                          _ReferralTypequestionvalue ==
                                                              5
                                                      ? Colors.white
                                                      : Colors.red,
                                                  boxShadow: [
                                                    BoxShadow(spreadRadius: 1),
                                                  ],
                                                ),
                                                //    width: MediaQuery.of(context).size.height * 0.06,
                                                padding: EdgeInsets.all(
                                                    MediaQuery.of(context)
                                                            .size
                                                            .height *
                                                        0.007),
                                                child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: <Widget>[
                                                      Container(
                                                        padding: EdgeInsets.symmetric(
                                                            vertical: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.003,
                                                            horizontal:
                                                                MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.010),
                                                        child: Text(
                                                          'Emergency',
                                                          style: _ReferralTypequestionvalue ==
                                                                      -1 ||
                                                                  _ReferralTypequestionvalue ==
                                                                      5
                                                              ? new TextStyle(
                                                                  fontSize: MediaQuery.of(context)
                                                                          .size
                                                                          .height *
                                                                      0.022,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  color: Colors
                                                                      .black)
                                                              : new TextStyle(
                                                                  fontSize: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.022,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color: Colors
                                                                      .white),
                                                        ),
                                                      ),
                                                    ]),
                                              ),
                                            ]),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Date of Referral",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        // color: Colors.grey[200],
                                        child: Text(datereferralcardsend ?? '',
                                            style: style16titlevalue),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                          "Date of Reporting to Network Hospital",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          // color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding:
                                            const EdgeInsets.only(left: 0.0),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: SizedBox(
                                          width: double.infinity,
                                          height: double.infinity,
                                          // child: FlatButton(
                                          //   color: Colors.grey[200],
                                          //   onPressed: () =>
                                          //       _selectreportingDate(context),
                                          //   child: Text(ReferalDateStringValue,
                                          //       style: TextStyle(
                                          //           color: Colors.black54,
                                          //           fontSize:
                                          //               MediaQuery.of(context)
                                          //                       .size
                                          //                       .height *
                                          //                   0.025)),
                                          // ),
                                          child: TextButton(
                                            style: TextButton.styleFrom(
                                              backgroundColor: Colors.grey[200],
                                            ),
                                            onPressed: () =>
                                                _selectreportingDate(context),
                                            child: Text(
                                              ReferalDateStringValue,
                                              style: TextStyle(
                                                color: Colors.black54,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.025,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Select State",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value:
                                                        ReferralCardStateSelected,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: style16titlevalue,
                                                    hint: Text("Select State",
                                                        style: TextStyle(
                                                          color: Colors.black26,
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.025,
                                                        )),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        ReferralCardStateSelected =
                                                            newValue;
                                                      });
                                                      setState(() async {
                                                        NetworkHospitalSelected =
                                                            null;
                                                        networkhospitallistmain
                                                            .clear();
                                                        NetworkMithraNameSelected =
                                                            null;
                                                        ReferralCardDistrictSelected =
                                                            null;
                                                        networkhospitalmithraname
                                                            .clear();

                                                        // GetCommunicationDistrictList();

                                                        GetCommunicationDistrictListbasedonState();

                                                        progressDialog?.showMaterial(
                                                            title:
                                                                "Loading Disticts",
                                                            message:
                                                                "Please wait");
                                                        // print(ReferralCardDistrictSelected);
                                                      });
                                                    },

                                                    items: stateslistmainforPHC
                                                            ?.map(
                                                                (statelistforPHC) {
                                                          String slocname =
                                                              statelistforPHC
                                                                      .name ??
                                                                  '';
                                                          // print(slocname);
                                                          return new DropdownMenuItem(
                                                            child: new Text(
                                                              statelistforPHC
                                                                          .name !=
                                                                      null
                                                                  ? "${statelistforPHC.name}"
                                                                  : "State Name",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                              style:
                                                                  style16titlevalue,
                                                            ),
                                                            value:
                                                                statelistforPHC
                                                                    .id
                                                                    .toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Districts",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value:
                                                        ReferralCardDistrictSelected,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: style16titlevalue,
                                                    hint: Text(
                                                        "Select District",
                                                        style: TextStyle(
                                                          color: Colors.black26,
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.025,
                                                        )),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        ReferralCardDistrictSelected =
                                                            newValue;
                                                      });
                                                      setState(() async {
                                                        NetworkHospitalSelected =
                                                            null;
                                                        networkhospitallistmain
                                                            .clear();
                                                        NetworkMithraNameSelected =
                                                            null;
                                                        networkhospitalmithraname
                                                            .clear();
                                                        getNetworkHospitalListdocall(
                                                            newValue ?? '');
                                                        progressDialog?.showMaterial(
                                                            title:
                                                                "Loading Data",
                                                            message:
                                                                "Please wait");
                                                        // print(ReferralCardDistrictSelected);
                                                      });
                                                    },

                                                    items: districtlistmainbasedonstate
                                                            ?.map(
                                                                (districtlistbasedonstate) {
                                                          String slocname =
                                                              districtlistbasedonstate
                                                                      .distName ??
                                                                  '';
                                                          // print(slocname);
                                                          return new DropdownMenuItem(
                                                            child: new Text(
                                                              districtlistbasedonstate
                                                                          .distName !=
                                                                      null
                                                                  ? "${districtlistbasedonstate.distName}"
                                                                  : "District Name",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                              style:
                                                                  style16titlevalue,
                                                            ),
                                                            value:
                                                                districtlistbasedonstate
                                                                    .distId
                                                                    .toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Select Categories",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value:
                                                        ReferralCategoryselectedvalue,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: style16titlevalue,
                                                    hint: Text(
                                                        "Select Categories",
                                                        style: TextStyle(
                                                          color: Colors.black45,
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.025,
                                                        )),
                                                    onChanged: (String?
                                                        newValue) async {
                                                      setState(() {
                                                        ReferralCategoryselectedvalue =
                                                            newValue;
                                                        getNetworkHospitalListdocallFromCategory(
                                                            newValue ?? '');
                                                        progressDialog?.showMaterial(
                                                            title:
                                                                "Loading Data",
                                                            message:
                                                                "Please wait");
                                                        NetworkHospitalSelected =
                                                            null;
                                                        networkhospitallistmain
                                                            .clear();
                                                      });
                                                    },
                                                    items: referralspecialitieslistmain
                                                            ?.map(
                                                                (referralspecialitieslist) {
                                                          String slocname =
                                                              referralspecialitieslist
                                                                      .name ??
                                                                  '';
                                                          // print(slocname);
                                                          return new DropdownMenuItem(
                                                            child: new Text(
                                                              referralspecialitieslist
                                                                          .name !=
                                                                      null
                                                                  ? "${referralspecialitieslist.name}"
                                                                  : "Select Categories",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                            value:
                                                                referralspecialitieslist
                                                                    .id
                                                                    .toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Name of the Network Hospital",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.0),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isDense: true,
                                                    isExpanded: true,
                                                    // menuMaxHeight : MediaQuery.of(context).size.height * 0.040,
                                                    value:
                                                        NetworkHospitalSelected,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: TextStyle(
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.024,
                                                        color: Colors.black54),
                                                    hint: Text(
                                                        "Network Hospital",
                                                        style: TextStyle(
                                                          color: Colors.black26,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.025,
                                                        )),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        NetworkHospitalSelected =
                                                            newValue;
                                                      });
                                                      setState(() async {
                                                        NetworkHospitalMithranamesel =
                                                            null;
                                                        NetworkMithraNameSelected =
                                                            null;
                                                        networkhospitalmithraname
                                                            .clear();
                                                        NameofAarogyamithranameController
                                                            .clear();
                                                        getNetworkHospitalMithraNamedocall(
                                                            newValue ?? '');
                                                        progressDialog?.showMaterial(
                                                            title:
                                                                "Loading Data",
                                                            message:
                                                                "Please wait");
                                                        // print(NetworkHospitalSelected);
                                                      });
                                                    },

                                                    items: networkhospitallistmain
                                                            ?.map(
                                                                (networkhospitallist) {
                                                          String slocname =
                                                              networkhospitallist
                                                                      .hospName ??
                                                                  '';
                                                          // print(slocname);
                                                          return new DropdownMenuItem(
                                                            child: Flex(
                                                                direction: Axis
                                                                    .horizontal,
                                                                children: [
                                                                  Expanded(
                                                                    child:
                                                                        new Text(
                                                                      networkhospitallist.hospName !=
                                                                              null
                                                                          ? "${networkhospitallist.hospName}"
                                                                          : "Network Hospital",
                                                                      // overflow: TextOverflow.ellipsis,
                                                                      style: TextStyle(
                                                                          fontSize: MediaQuery.of(context).size.height *
                                                                              0.019,
                                                                          color:
                                                                              Colors.black54),
                                                                    ),
                                                                  ),
                                                                ]),
                                                            value:
                                                                networkhospitallist
                                                                    .hospId
                                                                    .toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                          "Name of Vaidya Mithra at Network Hospital",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.013),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                            left: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Expanded(
                                              child:
                                                  DropdownButtonHideUnderline(
                                                child: ButtonTheme(
                                                  alignedDropdown: true,
                                                  child: DropdownButton<String>(
                                                    isExpanded: true,
                                                    value:
                                                        NetworkMithraNameSelected,
                                                    iconSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.040,
                                                    // icon: (null),
                                                    style: style16titlevalue,
                                                    hint: Text(
                                                        "Name of Vaidya Mithra",
                                                        style: TextStyle(
                                                          color: Colors.black26,
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.025,
                                                        )),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        NameofAarogyamithranameController
                                                            .clear();
                                                        NetworkMithraNameSelected =
                                                            newValue;
                                                        // NameofAarogyamithranameController.text = newValue;
                                                      });

                                                      setState(() async {
                                                        getNetworkHospitalMithraContactNumberdocall(
                                                            newValue ?? '');
                                                        progressDialog?.showMaterial(
                                                            title:
                                                                "Loading Data",
                                                            message:
                                                                "Please wait");
                                                      });

                                                      /* setState(() async {
                                                      NetworkHospitalMithranamesel = null;
                                                      NameofAarogyamithranameController.clear();
                                                      getNetworkHospitalMithraNamedocall(
                                                          newValue);
                                                      progressDialog.showMaterial(
                                                          title: "Loading Data",
                                                          message:
                                                          "Please wait");
                                                      // print(NetworkMithraNameSelected);
                                                    });*/
                                                    },

                                                    items: networkhospitalmithraname
                                                            ?.map(
                                                                (Nhospitalmithraname) {
                                                          String slocname =
                                                              Nhospitalmithraname
                                                                      .name ??
                                                                  '';
                                                          // print(slocname);
                                                          return new DropdownMenuItem(
                                                            child: new Text(
                                                              Nhospitalmithraname
                                                                          .name !=
                                                                      null
                                                                  ? "${Nhospitalmithraname.name}"
                                                                  : "Mithra Name",
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                              style:
                                                                  style16titlevalue,
                                                            ),
                                                            value:
                                                                Nhospitalmithraname
                                                                    .name
                                                                    .toString(),
                                                          );
                                                        })?.toList() ??
                                                        [],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]),
                              ),
                              Container(
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text("Vaidya Mithra Contact No",
                                          textAlign: TextAlign.start,
                                          style: style20titlename),
                                      Container(
                                        margin: EdgeInsets.only(
                                            bottom: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.026),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding: EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.022,
                                        ),
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.070,
                                        child: TextFormField(
                                          readOnly: true,
                                          autofocus: false,
                                          keyboardType: TextInputType.text,
                                          controller:
                                              NameofAarogyamithranameController,
                                          decoration: new InputDecoration(
                                            border: InputBorder.none,
                                            hintText: "Contact No",
                                            hintStyle: TextStyle(
                                                color: Colors.black26,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.025),
                                          ),
                                          style: style16titlevalue,
                                        ),
                                      ),
                                    ]),
                              ),
                              Visibility(
                                visible: _ReferralTypequestionvaluesend == "E"
                                    ? true
                                    : false,
                                child: Text("Vehicle/ Transportation : ",
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                        color: Colors.blue[900],
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.030,
                                        fontWeight: FontWeight.bold)),
                              ),
                              Visibility(
                                visible: _ReferralTypequestionvaluesend == "E"
                                    ? true
                                    : false,
                                child: Container(
                                  margin: EdgeInsets.only(
                                      top: MediaQuery.of(context).size.height *
                                          0.013,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.013),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Container(
                                          padding: EdgeInsets.only(
                                              top: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.007,
                                              bottom: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.007),
                                          child: Text(
                                              "Whether call to network hospital.",
                                              style: style20titlename)),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: <Widget>[
                                          Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: <Widget>[
                                                new Radio(
                                                  value: 5,
                                                  groupValue: _1questionvalue,
                                                  onChanged:
                                                      _handle1questionchanges,
                                                ),
                                                new Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.013),
                                                    color: _1questionvalue ==
                                                                -1 ||
                                                            _1questionvalue == 0
                                                        ? Colors.white
                                                        : Colors.green,
                                                    boxShadow: [
                                                      BoxShadow(
                                                          spreadRadius: 1),
                                                    ],
                                                  ),
                                                  //     width: MediaQuery.of(context).size.height * 0.070,
                                                  padding: EdgeInsets.all(5.0),
                                                  child: Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.symmetric(
                                                              vertical: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.003,
                                                              horizontal:
                                                                  MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.010),
                                                          child: Text(
                                                            'Yes',
                                                            style: _1questionvalue ==
                                                                        -1 ||
                                                                    _1questionvalue ==
                                                                        0
                                                                ? new TextStyle(
                                                                    fontSize: MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.022,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                    color: Colors
                                                                        .black)
                                                                : new TextStyle(
                                                                    fontSize: MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.022,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    color: Colors
                                                                        .white),
                                                          ),
                                                        ),
                                                      ]),
                                                ),
                                              ]),
                                          Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: <Widget>[
                                                new Radio(
                                                  value: 0,
                                                  groupValue: _1questionvalue,
                                                  onChanged:
                                                      _handle1questionchanges,
                                                ),
                                                new Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.013),
                                                    color: _1questionvalue ==
                                                                -1 ||
                                                            _1questionvalue == 5
                                                        ? Colors.white
                                                        : Colors.red,
                                                    boxShadow: [
                                                      BoxShadow(
                                                          spreadRadius: 1),
                                                    ],
                                                  ),
                                                  //    width: MediaQuery.of(context).size.height * 0.06,
                                                  padding: EdgeInsets.all(
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.007),
                                                  child: Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.symmetric(
                                                              vertical: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.003,
                                                              horizontal:
                                                                  MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.010),
                                                          child: Text(
                                                            'No',
                                                            style: _1questionvalue ==
                                                                        -1 ||
                                                                    _1questionvalue ==
                                                                        5
                                                                ? new TextStyle(
                                                                    fontSize: MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.022,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                    color: Colors
                                                                        .black)
                                                                : new TextStyle(
                                                                    fontSize: MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.022,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    color: Colors
                                                                        .white),
                                                          ),
                                                        ),
                                                      ]),
                                                ),
                                              ]),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Visibility(
                                visible:
                                    _1questionvaluesend == "Y" ? true : false,
                                child: Container(
                                  child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text("Name of Vaidya Mithra ",
                                            textAlign: TextAlign.start,
                                            style: style20titlename),
                                        Container(
                                          margin: EdgeInsets.only(
                                              bottom: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                                MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.013),
                                            color: Colors.grey[200],
                                          ),
                                          alignment: Alignment.centerLeft,
                                          padding: EdgeInsets.only(
                                              left: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.022),
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.070,
                                          child: TextFormField(
                                            inputFormatters: [
                                              FilteringTextInputFormatter.allow(
                                                  RegExp('[a-zA-Z0-9 ]'))
                                            ],
                                            autofocus: false,
                                            controller: NWHAarogyamithraname,
                                            decoration: new InputDecoration(
                                              border: InputBorder.none,
                                              hintText: "Enter Mithra Name",
                                              hintStyle: TextStyle(
                                                  color: Colors.black26,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.025),
                                            ),
                                            style: style16titlevalue,
                                          ),
                                        ),
                                      ]),
                                ),
                              ),
                              Visibility(
                                visible:
                                    _1questionvaluesend == "Y" ? true : false,
                                child: Container(
                                  child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text("Provide Contact Number",
                                            textAlign: TextAlign.start,
                                            style: style20titlename),
                                        Container(
                                          margin: EdgeInsets.only(
                                              bottom: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                                MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.013),
                                            color: Colors.grey[200],
                                          ),
                                          alignment: Alignment.centerLeft,
                                          padding: EdgeInsets.only(
                                              left: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.022),
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.070,
                                          child: TextFormField(
                                              autofocus: false,
                                              controller:
                                                  NWHAarogyamithracontactNo,
                                              keyboardType:
                                                  TextInputType.number,
                                              decoration: new InputDecoration(
                                                border: InputBorder.none,
                                                hintText: "Enter Contact No",
                                                hintStyle: TextStyle(
                                                    color: Colors.black26,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.025),
                                              ),
                                              style: style16titlevalue,
                                              inputFormatters: [
                                                LengthLimitingTextInputFormatter(
                                                    10),
                                                FilteringTextInputFormatter
                                                    .allow(RegExp('[0-9]'))
                                              ]),
                                        ),
                                      ]),
                                ),
                              ),
                              Visibility(
                                visible:
                                    _1questionvaluesend == "Y" ? true : false,
                                child: Container(
                                  child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text("Call Date",
                                            textAlign: TextAlign.start,
                                            style: style20titlename),
                                        Container(
                                          margin: EdgeInsets.only(
                                              bottom: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                                MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.013),
                                            // color: Colors.grey[200],
                                          ),
                                          alignment: Alignment.centerLeft,
                                          padding:
                                              const EdgeInsets.only(left: 0.0),
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.070,
                                          child: SizedBox(
                                            width: double.infinity,
                                            height: double.infinity,
                                            // child: FlatButton(
                                            //   color: Colors.grey[200],
                                            //   onPressed: () =>
                                            //       _selectCallDate(context),
                                            //   child: Text(
                                            //       ReferalCallDateStringValue,
                                            //       style: TextStyle(
                                            //           color: Colors.black54,
                                            //           fontSize:
                                            //               MediaQuery.of(context)
                                            //                       .size
                                            //                       .height *
                                            //                   0.025)),
                                            // ),
                                            child: TextButton(
                                              style: TextButton.styleFrom(
                                                backgroundColor:
                                                    Colors.grey[200],
                                              ),
                                              onPressed: () =>
                                                  _selectCallDate(context),
                                              child: Text(
                                                ReferalCallDateStringValue,
                                                style: TextStyle(
                                                  color: Colors.black54,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.025,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ]),
                                ),
                              ),
                              Visibility(
                                visible:
                                    _1questionvaluesend == "Y" ? true : false,
                                child: Container(
                                  child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text("Call Duration in Minutes",
                                            textAlign: TextAlign.start,
                                            style: style20titlename),
                                        Container(
                                          margin: EdgeInsets.only(
                                              bottom: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                                MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.013),
                                            color: Colors.grey[200],
                                          ),
                                          alignment: Alignment.centerLeft,
                                          padding: EdgeInsets.only(
                                              left: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.022),
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.070,
                                          child: TextFormField(
                                            // inputFormatters:[LengthLimitingTextInputFormatter(10), FilteringTextInputFormatter.allow(RegExp('[0-9]'))],
                                            autofocus: false,
                                            keyboardType: TextInputType.number,
                                            controller:
                                                refferenceCallDurationController,
                                            decoration: new InputDecoration(
                                              border: InputBorder.none,
                                              hintText: "Call Duration",
                                              hintStyle: TextStyle(
                                                  color: Colors.black26,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.025),
                                            ),
                                            style: style16titlevalue,
                                          ),
                                        ),
                                      ]),
                                ),
                              ),
                              Visibility(
                                visible: _ReferralTypequestionvaluesend == "E"
                                    ? true
                                    : false,
                                child: SizedBox(
                                    height: MediaQuery.of(context).size.height *
                                        0.013),
                              ),
                              Visibility(
                                visible: _ReferralTypequestionvaluesend == "E"
                                    ? true
                                    : false,
                                child: Container(
                                  child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text("Transport Mode.",
                                            textAlign: TextAlign.start,
                                            style: style20titlename),
                                        Container(
                                          margin: EdgeInsets.only(
                                              bottom: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                                MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.013),
                                            color: Colors.grey[200],
                                          ),
                                          alignment: Alignment.centerLeft,
                                          padding: EdgeInsets.only(
                                              left: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.022),
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.070,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: <Widget>[
                                              Expanded(
                                                child:
                                                    DropdownButtonHideUnderline(
                                                  child: ButtonTheme(
                                                    alignedDropdown: true,
                                                    child:
                                                        DropdownButton<String>(
                                                      isExpanded: true,
                                                      value:
                                                          transportmodeselected,
                                                      iconSize:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.040,
                                                      // icon: (null),
                                                      style: style16titlevalue,
                                                      hint:
                                                          Text("Transport Mode",
                                                              style: TextStyle(
                                                                color: Colors
                                                                    .black45,
                                                                fontSize: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.025,
                                                              )),
                                                      onChanged:
                                                          (String? newValue) {
                                                        setState(() {
                                                          transportmodeselected =
                                                              newValue;
                                                        });
                                                        setState(() async {
                                                          // DoAPICall();

                                                          // print(transportmodeselected);
                                                        });
                                                      },
                                                      items:
                                                          TransportModeListfinal
                                                                  ?.map((item) {
                                                                String
                                                                    slocname =
                                                                    referralcomplaintlist
                                                                            .name ??
                                                                        '';
                                                                // print(slocname);
                                                                return new DropdownMenuItem(
                                                                  child:
                                                                      new Text(
                                                                    item != null
                                                                        ? "${item}"
                                                                        : "Transport Mode",
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                  ),
                                                                  value: item
                                                                      .toString(),
                                                                );
                                                              })?.toList() ??
                                                              [],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ]),
                                ),
                              ),
                              Visibility(
                                visible:
                                    transportmodeselected == "108 Ambulance"
                                        ? true
                                        : false,
                                child: Container(
                                  child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text("Reference Id ",
                                            textAlign: TextAlign.start,
                                            style: style20titlename),
                                        Container(
                                          margin: EdgeInsets.only(
                                              bottom: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.013),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                                MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.013),
                                            color: Colors.grey[200],
                                          ),
                                          alignment: Alignment.centerLeft,
                                          padding: EdgeInsets.only(
                                              left: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.022),
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.070,
                                          child: TextFormField(
                                            autofocus: false,
                                            controller:
                                                refferenceid108Controller,
                                            decoration: new InputDecoration(
                                              border: InputBorder.none,
                                              hintText:
                                                  "Enter 108 Reference Id",
                                              hintStyle: TextStyle(
                                                  color: Colors.black26,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.025),
                                            ),
                                            style: style16titlevalue,
                                          ),
                                        ),
                                      ]),
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.symmetric(
                                    vertical:
                                        MediaQuery.of(context).size.height *
                                            0.040,
                                    horizontal:
                                        MediaQuery.of(context).size.height *
                                            0.132),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                        MediaQuery.of(context).size.height *
                                            0.013),
                                    gradient: LinearGradient(
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                        stops: [
                                          0.5,
                                          0.9
                                        ],
                                        colors: [
                                          Colors.blue[900]!,
                                          Colors.blue[300]!
                                        ])),
                                alignment: Alignment.center,
                                padding: const EdgeInsets.only(left: 0.0),
                                height:
                                    MediaQuery.of(context).size.height * 0.070,
                                // child: FlatButton(
                                //   onPressed: () async {
                                //     validateentriesatsubmit();
                                //   },
                                //   child: Text("SUBMIT",
                                //       textAlign: TextAlign.center,
                                //       style: TextStyle(
                                //           color: Colors.white,
                                //           fontSize: MediaQuery.of(context)
                                //                   .size
                                //                   .height *
                                //               0.025)),
                                // ),
                                child: TextButton(
                                  onPressed: () async {
                                    validateentriesatsubmit();
                                  },
                                  child: Text(
                                    "SUBMIT",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.025,
                                    ),
                                  ),
                                ),
                              ),
                            ])),
                  ),
                ),
              ]),
            ),
          ),
        ),
        floatingActionButton: Visibility(
          visible: (referralcarddetailsmain.name != null &&
                      referralcarddetailsmain.name != "null") ||
                  displayreferalcardfinallistmain.isNotEmpty
              ? false
              : true,
          child: Container(
            width: MediaQuery.of(context).size.width * 0.50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: FloatingActionButton.extended(
              backgroundColor: Colors.blue.withOpacity(1.0),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (BuildContext context) {
                      return ReferredCaseListScreen();
                    },
                  ),
                );
              },
              elevation: 0,
              label: Text(
                "Referred Cases",
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.width * 0.050,
                  color: Colors.white,
                  // color:  Color(0xff001055),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

/*

           persistentFooterButtons: <Widget>[
    Visibility(
    visible: (referralcarddetailsmain.name != null && referralcarddetailsmain.name != "null") ||
           displayreferalcardfinallistmain.isNotEmpty

        ? false
        : true,
        child:
          Container(
            decoration: BoxDecoration(
                borderRadius:
                BorderRadius.circular(MediaQuery.of(context).size.height * 0.0),
                gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    stops: [
                      0.5,
                      0.9
                    ],
                    colors: [
                      Colors.blue,
                      Colors.blue
                    ])),
            alignment: Alignment.center,
            child: FlatButton(
              onPressed: () async {
                    */
/* showDialog(
                                    context: context,
                                    builder: (BuildContext context) => CustomDialog(
                                      title: "Success",
                                      description: "Flutter Tutorial is best provide tutorial.",
                                      buttonText: "Okay",
                                    ),
                                  );*/ /*

              },
              child: Text("Referred Cases",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: MediaQuery.of(context).size.height * 0.026)),
            ),
          )),

        ]

*/
      ),
    );
  }

  void DoAPICall() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = _selectcardtypevaluesend;
        String s2 = CardNumberEditTextController.text;
        String s3 = CardNumberEditTextController.text;
        // CardNumberEditTextController.text = "461580112374";
        var bytes1 = utf8.encode(CardNumberEditTextController.text +
            "760535773709671457294710381147965833"); // data being hashed
        var encryptedhassingvalue = sha256.convert(bytes1); // Hashing Process
        var encryptedhassingvaluestring = sha256.convert(bytes1).toString();

        if (_selectcardtypevaluesend == null) {
          // Fluttertoast.showToast(
          //     msg: "Please Select any one Option ",
          //     toastLength: Toast.LENGTH_SHORT);
          final snackBar =
              SnackBar(content: Text("Please Select any one Option "));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else if (CardNumberEditTextController.text == "") {
          // Fluttertoast.showToast(
          // msg: "Card Number Can't be Empty ",
          // toastLength: Toast.LENGTH_SHORT);
          final snackBar =
              SnackBar(content: Text("Card Number Can't be Empty "));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else if (CardNumberEditTextController.text.length >= 16) {
          // Fluttertoast.showToast(
          //     msg: "Card Number Length Can't be more than 15  ",
          //     toastLength: Toast.LENGTH_SHORT);

          final snackBar = SnackBar(
              content: Text("Card Number Length Can't be more than 15  "));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else {
          progressDialog?.showMaterial(
              title: "Loading Data", message: "Please wait");

          if (_selectcardtypevaluesend != null &&
              _selectcardtypevaluesend == "Aadhaar" &&
              CardNumberEditTextController.text != null) {
            setState(() {
              referralcarddetailsmain.setname("null");
            });

            final ReferralCardDetailModel user = await apiService
                .getReferralAadharDetails(encryptedhassingvaluestring);

            // print(user.statusCode);

            if (user.statusCode == 401) {
              progressDialog?.dismiss();
              customalert.showError(context);
            } else if (user.message != null) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(user.message!));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            } else {
              progressDialog?.dismiss();
              setState(() {
                referralcarddetailsmain = user;

                if (referralcarddetailsmain.name != null) {
                  // GetCaseMandalList(referralcarddetailsmain.districtCode);
                  if (!alreadytriggered) {
                    GetCaseMandalList(
                        referralcarddetailsmain.districtCode ?? '');
                    alreadytriggered = true;
                  }
                }

                if (referralcarddetailsmain.name != null) {
                  if (!maritalstatusalreadytriggered) {
                    MaritalStatusReferralList();
                    maritalstatusalreadytriggered = true;
                  }
                }
                if (referralcarddetailsmain.name != null) {
                  if (!relationwithfamilyheadytriggered) {
                    RelationshipReferralList();
                    relationwithfamilyheadytriggered = true;
                  }
                }
                if (referralcarddetailsmain.name != null) {
                  if (!castealreadytriggered) {
                    CasteReferralListmethod();
                    castealreadytriggered = true;
                  }
                }
                if (referralcarddetailsmain.name != null) {
                  if (!occupationallreadytriggered) {
                    OccupationReferralList();
                    occupationallreadytriggered = true;
                  }
                }

                if (referralcarddetailsmain.name != null) {
                  if (!commudistrictsalreadytriggered) {
                    GetCommunicationDistrictList();
                    commudistrictsalreadytriggered = true;
                  }
                }

                if (referralcarddetailsmain.name != null) {
                  if (!referralcomplainttriggered) {
                    DoAPICallForReferralComplaintList();
                    referralcomplainttriggered = true;
                  }
                }

                if (referralcarddetailsmain.name != null) {
                  if (!referralinvestigationstriggered) {
                    APICallForInvestigations();
                    referralinvestigationstriggered = true;
                  }
                }

                if (referralcarddetailsmain.name != null) {
                  if (!referraltreatmentstriggered) {
                    APICallForTreatments();
                    referraltreatmentstriggered = true;
                  }
                }

                if (referralcarddetailsmain.name != null) {
                  if (!referralcategoriestriggered) {
                    DoAPICallForCSpecialitiesList();
                    referralcategoriestriggered = true;
                  }
                }

                if (referralcarddetailsmain.name != null) {
                  if (!referralgetstatestriggered) {
                    GetStatesforPHCReferralCard();
                    referralgetstatestriggered = true;
                  }
                }
              });
            }
          } else if (_selectcardtypevaluesend != null &&
              _selectcardtypevaluesend == "UHID" &&
              CardNumberEditTextController.text != null) {
            setState(() {
              referralcarddetailsmain.setname("null");
            });

            var user = await apiService
                .getReferralUHIDDetails(CardNumberEditTextController.text);

            try {
              if (user == "Invali-Token") {
                progressDialog?.dismiss();
                customalert.showError(context);
              } else if (user.getreferralcarddetaillist.isEmpty) {
                setState(() {
                  displayreferalcardfinallistmain =
                      user.getreferralcarddetaillist;
                });
                progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(" Data Found"));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }
            } catch (_) {
              if (user != "Invali-Token") {
                excep = user;
                String errormessage = excep?.message ?? '';
                if (errormessage.isNotEmpty) {
                  progressDialog?.dismiss();
                  final snackBar = SnackBar(content: Text(errormessage));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                }
              }
            }

/*
            if (user == "Invali-Token") {
              progressDialog?.dismiss();
              customalert.showError(context);
            }
            else{
              */

            setState(() {
              displayreferalcardfinallistmain = user.getreferralcarddetaillist;
            });

            // }

            progressDialog?.dismiss();
          } else if (_selectcardtypevaluesend != null &&
              _selectcardtypevaluesend == "Ration Card" &&
              CardNumberEditTextController.text != null) {
            setState(() {
              referralcarddetailsmain.setname("null");
            });

            var user = await apiService.getReferralRationCardDetails(
                CardNumberEditTextController.text);

            try {
              if (user.getreferralcarddetaillist.isEmpty) {
                setState(() {
                  displayreferalcardfinallistmain =
                      user.getreferralcarddetaillist;
                });
                progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(" Data Found"));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }
            } catch (_) {
              excep = user;
              String errormessage = excep?.message ?? '';
              if (errormessage.isNotEmpty) {
                progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(errormessage));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }
            }
            setState(() {
              displayreferalcardfinallistmain = user.getreferralcarddetaillist;
            });
            progressDialog?.dismiss();
          } else {
            progressDialog?.dismiss();
            Fluttertoast.showToast(
                msg: "Please enter vaild details",
                toastLength: Toast.LENGTH_SHORT);
          }
        }
      } else {
        progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallforRationCard(String RationCardNumber) {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = _selectcardtypevaluesend;
        String s2 = CardNumberEditTextController.text;
        String s3 = CardNumberEditTextController.text;

        setState(() {
          LandMarkController.text == "";
        });
        if (RationCardNumber != null) {
          setState(() {
            referralcarddetailsmain.setname("null");
          });

          final ReferralCardDetailModel user = await apiService
              .getReferralAadharDetailsforRationcard(RationCardNumber);

          if (user.message != null) {
            progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(user.message!));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            progressDialog?.dismiss();
            setState(() {
              referralcarddetailsmain = user;

              PINCODEtextController.text =
                  referralcarddetailsmain.pinCode ?? '';
              ContactNumbertextController.text =
                  referralcarddetailsmain.mobileNo != null
                      ? referralcarddetailsmain.mobileNo!
                      : "";
              FamilyHeadNametextController.text =
                  referralcarddetailsmain.familyHeadName != null
                      ? referralcarddetailsmain.familyHeadName!
                      : "";
              HouseNotextController.text =
                  referralcarddetailsmain.houseNo != null
                      ? referralcarddetailsmain.houseNo!
                      : "";
              StreettextController.text = referralcarddetailsmain.street != null
                  ? referralcarddetailsmain.street!
                  : "";

              if (referralcarddetailsmain.districtCode != null) {
                GetCaseMandalList(referralcarddetailsmain.districtCode ?? '');
                /*  if (!alreadytriggered) {
                  GetCaseMandalList(referralcarddetailsmain.districtCode);
                  alreadytriggered = true;
                }*/
              }

              if (referralcarddetailsmain.name != null) {
                if (!maritalstatusalreadytriggered) {
                  MaritalStatusReferralList();
                  maritalstatusalreadytriggered = true;
                }
              }
              if (referralcarddetailsmain.name != null) {
                if (!relationwithfamilyheadytriggered) {
                  RelationshipReferralList();
                  relationwithfamilyheadytriggered = true;
                }
              }
              if (referralcarddetailsmain.name != null) {
                if (!castealreadytriggered) {
                  CasteReferralListmethod();
                  castealreadytriggered = true;
                }
              }
              if (referralcarddetailsmain.name != null) {
                if (!occupationallreadytriggered) {
                  OccupationReferralList();
                  occupationallreadytriggered = true;
                }
              }

              if (referralcarddetailsmain.name != null) {
                if (!commudistrictsalreadytriggered) {
                  GetCommunicationDistrictList();
                  commudistrictsalreadytriggered = true;
                }
              }

              if (referralcarddetailsmain.name != null) {
                if (!referralcomplainttriggered) {
                  DoAPICallForReferralComplaintList();
                  referralcomplainttriggered = true;
                }
              }

              if (referralcarddetailsmain.name != null) {
                if (!referralinvestigationstriggered) {
                  APICallForInvestigations();
                  referralinvestigationstriggered = true;
                }
              }

              if (referralcarddetailsmain.name != null) {
                if (!referraltreatmentstriggered) {
                  APICallForTreatments();
                  referraltreatmentstriggered = true;
                }
              }

              if (referralcarddetailsmain.name != null) {
                if (!referralcategoriestriggered) {
                  DoAPICallForCSpecialitiesList();
                  referralcategoriestriggered = true;
                }
              }

              if (referralcarddetailsmain.name != null) {
                if (!referralgetstatestriggered) {
                  GetStatesforPHCReferralCard();
                  referralgetstatestriggered = true;
                }
              }
            });
          }
        } else {
          progressDialog?.dismiss();
          Fluttertoast.showToast(
              msg: "Please enter vaild details",
              toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void MaritalStatusReferralList() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.MaritalStatusReferralList();
        try {
          if (user.getmariitalstatusmainlist.isEmpty) {
            setState(() {
              maritalreferrallistmain = user.getmariitalstatusmainlist;
            });
            final snackBar = SnackBar(content: Text(" Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } catch (_) {
          excep = user;
          String errormessage = excep?.message ?? '';
          if (errormessage.isNotEmpty) {
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }
        setState(() {
          maritalreferrallistmain = user.getmariitalstatusmainlist;
        });
      } else {
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void RelationshipReferralList() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.RelationshipReferralList();
        try {
          if (user.getrelationshipwithfamilyheadlist.isEmpty) {
            setState(() {
              relationwithheadreferrallistmain =
                  user.getrelationshipwithfamilyheadlist;
            });
            final snackBar = SnackBar(content: Text(" Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } catch (_) {
          excep = user;
          String errormessage = excep?.message ?? '';
          if (errormessage.isNotEmpty) {
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }
        setState(() {
          relationwithheadreferrallistmain =
              user.getrelationshipwithfamilyheadlist;
        });
      } else {
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void CasteReferralListmethod() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.CasteReferralList();
        try {
          if (user.getcastereferrallist.isEmpty) {
            setState(() {
              castereferrallistmain = user.getcastereferrallist;
            });
            final snackBar = SnackBar(content: Text(" Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } catch (_) {
          excep = user;
          String errormessage = excep?.message ?? '';
          if (errormessage.isNotEmpty) {
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }
        setState(() {
          castereferrallistmain = user.getcastereferrallist;
        });
      } else {
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void OccupationReferralList() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.OccupationReferralList();
        try {
          if (user.getoccupationreferallist.isEmpty) {
            setState(() {
              occupationreferrallistmain = user.getoccupationreferallist;
            });
            final snackBar = SnackBar(content: Text(" Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } catch (_) {
          excep = user;
          String errormessage = excep?.message ?? '';
          if (errormessage.isNotEmpty) {
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }
        setState(() {
          occupationreferrallistmain = user.getoccupationreferallist;
        });
      } else {
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void GetCaseMandalList(String DistrictCodeforcardaddressmandal) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = _selectcardtypevaluesend;

        if (DistrictCodeforcardaddressmandal != null) {
          var user = await apiService.CardAddressMandalList(
              DistrictCodeforcardaddressmandal);
          try {
            if (user.getcardaddressmandallist.isEmpty) {
              setState(() {
                cardaddressmandallistmain = user.getcardaddressmandallist;

                for (int i = 0; i < cardaddressmandallistmain.length; ++i) {
                  cardaddressmandallist = cardaddressmandallistmain[i];

                  hash_map_for_mandal[cardaddressmandallist.locId ?? ''] =
                      cardaddressmandallist.locName ?? '';
                }
              });
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep?.message ?? '';
            if (errormessage.isNotEmpty) {
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
          setState(() {
            cardaddressmandallistmain = user.getcardaddressmandallist;

            for (int i = 0; i < cardaddressmandallistmain.length; ++i) {
              cardaddressmandallist = cardaddressmandallistmain[i];
              hash_map_for_mandal[cardaddressmandallist.locId ?? ''] =
                  cardaddressmandallist.locName ?? '';

              // print(cardaddressmandallist.locId);
            }
          });
        } else {
          Fluttertoast.showToast(
              msg: "No Valid District Id", toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  /* void GetCaseMandalListWithProgress(String DistrictCodeforcardaddressmandal) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = _selectcardtypevaluesend;

        if (DistrictCodeforcardaddressmandal != null) {
          var user = await apiService.CardAddressMandalList(
              DistrictCodeforcardaddressmandal);
          try {
            if (user.getcardaddressmandallist.isEmpty) {
              setState(() {
                progressDialog?.dismiss();
                cardaddressmandallistmain = user.getcardaddressmandallist;
              });
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep?.message ?? '';
            progressDialog?.dismiss();
            if (errormessage.isNotEmpty) {
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
          setState(() {
            progressDialog?.dismiss();
            cardaddressmandallistmain = user.getcardaddressmandallist;
          });
        } else {
          progressDialog?.dismiss();
          Fluttertoast.showToast(
              msg: "No Valid District Id", toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }*/

  void DoAPICallForCardAddressVillageList(
      String MandalCodeforcardaddressvillage) async {

    print("DoAPICallForCardAddressVillageList");
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = _selectcardtypevaluesend;

        if (MandalCodeforcardaddressvillage != null) {
          var user = await apiService.CardAddressVillageList(
              MandalCodeforcardaddressvillage);
          try {
            if (user.getcardaddressvillagelist.isNotEmpty) {
              setState(() {
                cardaddressvillagelistmain = user.getcardaddressvillagelist;

                for (int i = 0; i < cardaddressvillagelistmain.length; ++i) {
                  cardaddressvillagelist = cardaddressvillagelistmain[i];
                  hash_map_for_village[cardaddressvillagelist.locId ?? ''] =
                      cardaddressvillagelist.locName ?? '';

                  // print(cardaddressvillagelist.locId);
                }
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep?.message ?? '';
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
          // setState(() {
          //   cardaddressvillagelistmain = user.getcardaddressvillagelist;
          //
          //   for (int i = 0; i < cardaddressvillagelistmain.length; ++i) {
          //     cardaddressvillagelist = cardaddressvillagelistmain[i];
          //     hash_map_for_village[cardaddressvillagelist.locId ?? ''] =
          //         cardaddressvillagelist.locName ?? '';
          //
          //     // print(cardaddressvillagelist.locId);
          //   }
          // });
          // progressDialog?.dismiss();
        } else {
          progressDialog?.dismiss();
          Fluttertoast.showToast(
              msg: "No Villages for this mandal",
              toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        progressDialog?.dismiss();
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallForCardAddressHamletsList(
      String VillageCodeforcardaddressHamlet) async {
    print("DoAPICallForCardAddressHamletsList");
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = _selectcardtypevaluesend;

        if (VillageCodeforcardaddressHamlet != null) {
          print("DoAPICallForCardAddressHamletsList inside if");
          var user = await apiService.CardAddressHamletList(
              VillageCodeforcardaddressHamlet);
          try {
            if (user.getcardaddresshamletslist.isNotEmpty) {
              setState(() {
                cardaddresshamletlistmain = user.getcardaddresshamletslist;

                for (int i = 0; i < cardaddresshamletlistmain.length; ++i) {
                  cardaddresshamletlist = cardaddresshamletlistmain[i];
                  hash_map_for_hamlet[cardaddresshamletlist.locId ?? ''] =
                      cardaddresshamletlist.locName ?? '';

                  // print(cardaddresshamletlist.locId);
                }
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep?.error ?? '';
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
          // setState(() {
          //   cardaddresshamletlistmain = user.getcardaddresshamletslist;
          //
          //   for (int i = 0; i < cardaddresshamletlistmain.length; ++i) {
          //     cardaddresshamletlist = cardaddresshamletlistmain[i];
          //     hash_map_for_hamlet[cardaddresshamletlist.locId ?? ''] =
          //         cardaddresshamletlist.locName ?? '';
          //
          //     // print(cardaddresshamletlist.locId);
          //   }
          // });
          // progressDialog?.dismiss();
        } else {
          progressDialog?.dismiss();
          Fluttertoast.showToast(
              msg: "No Villages for this mandal",
              toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        progressDialog?.dismiss();
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void GetCommunicationDistrictList() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = _selectcardtypevaluesend;

        if (DistrictCodeforcardaddressmandal != null) {
          var user =
              await apiService.CommunicationAddressDistrictListapimethod();
          try {
            if (user.getcommaddressdistrictlist.isEmpty) {
              setState(() {
                commuaddressdistrictlistmain = user.getcommaddressdistrictlist;
              });
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep?.message ?? '';
            if (errormessage.isNotEmpty) {
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
          setState(() {
            commuaddressdistrictlistmain = user.getcommaddressdistrictlist;
          });
        } else {
          Fluttertoast.showToast(
              msg: "No Valid District Id", toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void GetCommunicationDistrictListbasedonState() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = ReferralCardStateSelected ?? '';

        if (ReferralCardStateSelected != null) {
          var user = await apiService
              .districtslistbasedonState(ReferralCardStateSelected!);
          try {
            if (user.getdistrictlist.isEmpty) {
              setState(() {
                districtlistmainbasedonstate = user.getdistrictlist;
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep?.message ?? '';
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
          setState(() {
            districtlistmainbasedonstate = user.getdistrictlist;
          });

          progressDialog?.dismiss();
        } else {
          Fluttertoast.showToast(
              msg: "No Valid State Id", toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void GetStatesforPHCReferralCard() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.getstatesforphcreferralcard();
        try {
          if (user.getstateslist.isEmpty) {
            setState(() {
              stateslistmainforPHC = user.getstateslist;
            });
            final snackBar = SnackBar(content: Text(" Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } catch (_) {
          excep = user;
          String errormessage = excep?.message ?? '';
          if (errormessage.isNotEmpty) {
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }
        setState(() {
          stateslistmainforPHC = user.getstateslist;
        });
      } else {
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallForCommuAddressMandalList(
      String DistrictCodeforcommuaddressmandal) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = _selectcardtypevaluesend;

        if (DistrictCodeforcommuaddressmandal != null) {
          var user = await apiService.CommunicationAddressMandalList(
              DistrictCodeforcommuaddressmandal);
          try {
            if (user.getcommaddressmandallist.isEmpty) {
              setState(() {
                commuaddressmandallistmain = user.getcommaddressmandallist;
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep?.message ?? '';
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
          setState(() {
            commuaddressmandallistmain = user.getcommaddressmandallist;
          });
          progressDialog?.dismiss();
        } else {
          progressDialog?.dismiss();
          Fluttertoast.showToast(
              msg: "No Mandals for this District",
              toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        progressDialog?.dismiss();
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallForCommuAddressMandalListAutoSelect(
      String DistrictCodeforcommuaddressmandal) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = _selectcardtypevaluesend;

        if (DistrictCodeforcommuaddressmandal != null) {
          var user = await apiService.CommunicationAddressMandalList(
              DistrictCodeforcommuaddressmandal);
          try {
            if (user.getcommaddressmandallist.isEmpty) {
              setState(() {
                commuaddressmandallistmain = user.getcommaddressmandallist;
              });

              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep?.message ?? '';
            if (errormessage.isNotEmpty) {
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
          setState(() {
            commuaddressmandallistmain = user.getcommaddressmandallist;
          });
        } else {
          Fluttertoast.showToast(
              msg: "No Mandals for this District",
              toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallForCommuAddressVillageList(
      String MandalCodeforcommuaddressvillage) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = _selectcardtypevaluesend;

        if (MandalCodeforcommuaddressvillage != null) {
          var user = await apiService.CommunicationAddressVillageList(
              MandalCodeforcommuaddressvillage);
          try {
            if (user.getcommaddressvillagelist.isEmpty) {
              setState(() {
                commuaddressvillageistmain = user.getcommaddressvillagelist;
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep?.message ?? '';
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
          setState(() {
            commuaddressvillageistmain = user.getcommaddressvillagelist;
          });
          progressDialog?.dismiss();
        } else {
          progressDialog?.dismiss();
          Fluttertoast.showToast(
              msg: "No Villages for this mandal",
              toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        progressDialog?.dismiss();
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallForCommuAddressHamletsList(
      String VillageCodeforcommuaddressHamlet) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = _selectcardtypevaluesend;

        if (VillageCodeforcommuaddressHamlet != null) {
          var user = await apiService.CommunicationAddressHamletList(
              VillageCodeforcommuaddressHamlet);
          try {
            if (user.getcommaddresshamletslist.isEmpty) {
              setState(() {
                commuaddresshamletlistmain = user.getcommaddresshamletslist;
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep?.message ?? '';
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
          setState(() {
            commuaddresshamletlistmain = user.getcommaddresshamletslist;
          });
          progressDialog?.dismiss();
        } else {
          progressDialog?.dismiss();
          Fluttertoast.showToast(
              msg: "No Villages for this mandal",
              toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        progressDialog?.dismiss();
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallForReferralComplaintList() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.ReferralComplaintList();
        try {
          if (user.getreferralcomplaintlist.isEmpty) {
            setState(() {
              referralcomplaintlistmain = user.getreferralcomplaintlist;
            });

            final snackBar = SnackBar(content: Text(" No Complaints Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } catch (_) {
          excep = user;
          String errormessage = excep?.message ?? '';
          if (errormessage.isNotEmpty) {
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }
        setState(() {
          referralcomplaintlistmain = user.getreferralcomplaintlist;
        });
      } else {
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallForCSpecialitiesList() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.ReferralSpecialitiesList();
        try {
          if (user.getreferralspecialitieslist.isEmpty) {
            setState(() {
              referralspecialitieslistmain = user.getreferralspecialitieslist;
            });
            final snackBar = SnackBar(content: Text(" No Complaints Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } catch (_) {
          excep = user;
          String errormessage = excep?.message ?? '';
          if (errormessage.isNotEmpty) {
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }
        setState(() {
          referralspecialitieslistmain = user.getreferralspecialitieslist;
        });
      } else {
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void getNetworkHospitalListdocall(String DistrictID) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = _selectcardtypevaluesend;

        if (ReferralCategoryselectedvalue != null) {
          var user = await apiService.getNetworkHospitalList(
              ReferralCategoryselectedvalue!,
              DistrictID,
              latitudesend ?? '',
              longitudesend ?? '');
          try {
            if (user.getnetworkhospitallist.isEmpty) {
              setState(() {
                networkhospitallistmain = user.getnetworkhospitallist;
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep?.message ?? '';
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
          setState(() {
            networkhospitallistmain = user.getnetworkhospitallist;
          });
          progressDialog?.dismiss();
        } else {
          progressDialog?.dismiss();
          Fluttertoast.showToast(
              msg: "Please Select Category", toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        progressDialog?.dismiss();
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void getNetworkHospitalListdocallFromCategory(String SpecialityID) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = _selectcardtypevaluesend;

        if (ReferralCardDistrictSelected != null) {
          var user = await apiService.getNetworkHospitalList(
              SpecialityID,
              ReferralCardDistrictSelected!,
              latitudesend ?? '',
              longitudesend ?? '');
          try {
            if (user.getnetworkhospitallist.isEmpty) {
              setState(() {
                networkhospitallistmain = user.getnetworkhospitallist;
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep?.message ?? '';
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
          setState(() {
            networkhospitallistmain = user.getnetworkhospitallist;
          });
          progressDialog?.dismiss();
        } else {
          progressDialog?.dismiss();
          Fluttertoast.showToast(
              msg:
                  "Please Select District in Referral Card Section to get N/w Hospitals",
              toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        progressDialog?.dismiss();
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void getNetworkHospitalMithraNamedocall(String Hospitalid) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = _selectcardtypevaluesend;

        if (Hospitalid != null) {
          var user = await apiService.getNetworkHospitalMithraName(Hospitalid);
          try {
            if (user.getnetworkhospitalmithracontact.isEmpty) {
              setState(() {
                networkhospitalmithraname =
                    user.getnetworkhospitalmithracontact;
              });
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep?.message ?? '';
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
          setState(() {
            networkhospitalmithraname = user.getnetworkhospitalmithracontact;

            /*  if (networkhospitalmithraname != null) {
              for (int i = 0; i < networkhospitalmithraname.length; i++) {
                Nhospitalmithraname = networkhospitalmithraname[0];
                NameofAarogyamithranameController.text = Nhospitalmithraname.name;
              }
            }*/
          });
          progressDialog?.dismiss();
        } else {
          progressDialog?.dismiss();
          Fluttertoast.showToast(
              msg: "Please Select Category to get N/w Hospitals",
              toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        progressDialog?.dismiss();
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void getNetworkHospitalMithraContactNumberdocall(String MithraName) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = _selectcardtypevaluesend;

        if (NetworkHospitalSelected != null) {
          NetworkHospitalMithraContactNumberResponseModel user =
              await apiService.getNetworkHospitalMithraContactNumber(
                  NetworkHospitalSelected!, MithraName);

          if (user.mobileNo != null) {
            progressDialog?.dismiss();
            // Fluttertoast.showToast(msg: user.mobileNo, toastLength: Toast.LENGTH_SHORT);

            setState(() {
              NameofAarogyamithranameController.text = user.mobileNo!;
            });
          } else if (user.error != null) {
            progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(user.error!));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            progressDialog?.dismiss();
            Fluttertoast.showToast(
                msg: "In-Valid User", toastLength: Toast.LENGTH_SHORT);
          }
        } else {
          progressDialog?.dismiss();
          Fluttertoast.showToast(
              msg: "Please Select  N/w Hospitals",
              toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        progressDialog?.dismiss();
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void APICallForInvestigations() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.getInvestigationsList();
        try {
          if (user.getreferralinvestigationlist.isEmpty) {
            setState(() {
              referralinvestigationlistmain = user.getreferralinvestigationlist;
            });

            final snackBar = SnackBar(content: Text(" No Complaints Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } catch (_) {
          excep = user;
          String errormessage = excep?.message ?? '';
          if (errormessage.isNotEmpty) {
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }
        setState(() {
          referralinvestigationlistmain = user.getreferralinvestigationlist;
        });
      } else {
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void APICallForTreatments() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.getReferralTreatmentsList();
        try {
          if (user.getreferraltreatmentlist.isEmpty) {
            setState(() {
              referraltreatmentslistmain = user.getreferraltreatmentlist;
            });

            final snackBar = SnackBar(content: Text(" No Complaints Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } catch (_) {
          excep = user;
          String errormessage = excep?.message ?? '';
          if (errormessage.isNotEmpty) {
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }
        setState(() {
          referraltreatmentslistmain = user.getreferraltreatmentlist;
        });
      } else {
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void validateentriesatsubmit() {
    connectivityservice.checkconnectivity().then((intenet) {
      // print(OccupationselectedvalueSend);

      if (intenet != null && intenet) {
        if (NameTextController.text == null || NameTextController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Valid Name', toastLength: Toast.LENGTH_SHORT);
        } else if (referralcarddetailsmain.gender == null &&
            GenderselectedvalueSend == null) {
          Fluttertoast.showToast(
              msg: 'Please Select Gender', toastLength: Toast.LENGTH_SHORT);
        } else if (referralcarddetailsmain.maritialStatus == null &&
            MaritalselectedvalueSend == "") {
          Fluttertoast.showToast(
              msg: 'Please Select Marital Status',
              toastLength: Toast.LENGTH_SHORT);
        } else if (AgeTextController.text == "Age Not Found") {
          Fluttertoast.showToast(
              msg: 'Please Select Patient DOB',
              toastLength: Toast.LENGTH_SHORT);
        } else if (RelationshipselectedvalueSend == null) {
          Fluttertoast.showToast(
              msg: 'Please Select Relation with Family Head',
              toastLength: Toast.LENGTH_SHORT);
        } else if (CasteselectedvalueSend == null) {
          Fluttertoast.showToast(
              msg: 'Please Select Caste', toastLength: Toast.LENGTH_SHORT);
        } else if (OccupationselectedvalueSend == null) {
          Fluttertoast.showToast(
              msg: 'Please Select Occupation', toastLength: Toast.LENGTH_SHORT);
        } else if (ContactNumbertextController.text == null ||
            ContactNumbertextController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Contact Number',
              toastLength: Toast.LENGTH_SHORT);
        } else if (ContactNumbertextController.text.length < 10) {
          Fluttertoast.showToast(
              msg: 'Please Enter 10 digit Contact Number',
              toastLength: Toast.LENGTH_SHORT);
        } else if (ContactNumbertextController.text[0] != "5" &&
            ContactNumbertextController.text[0] != "6" &&
            ContactNumbertextController.text[0] != "7" &&
            ContactNumbertextController.text[0] != "8" &&
            ContactNumbertextController.text[0] != "9") {
          Fluttertoast.showToast(
              msg: 'Contact Number should start from 5 to 9',
              toastLength: Toast.LENGTH_SHORT);
        } else if (FamilyHeadNametextController.text == null ||
            FamilyHeadNametextController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Family Head Name',
              toastLength: Toast.LENGTH_SHORT);
        } else if (referralcarddetailsmain.householdcardno == null ||
            referralcarddetailsmain.householdcardno == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Ration Card Number',
              toastLength: Toast.LENGTH_SHORT);
        } else if (HouseNotextController.text == null ||
            HouseNotextController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Card Address House No',
              toastLength: Toast.LENGTH_SHORT);
        } else if (StreettextController.text == null ||
            StreettextController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Card Address Street',
              toastLength: Toast.LENGTH_SHORT);
        } else if (LandMarkController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Card Address Land Mark',
              toastLength: Toast.LENGTH_SHORT);
        } else if (PINCODEtextController.text == null ||
            PINCODEtextController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Card Address PIN Code',
              toastLength: Toast.LENGTH_SHORT);
        } else if (CommuHouseNotextController.text == null ||
            CommuHouseNotextController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Communication Address House No',
              toastLength: Toast.LENGTH_SHORT);
        } else if (CommStreettextController.text == null ||
            CommStreettextController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Communication Address Street',
              toastLength: Toast.LENGTH_SHORT);
        } else if (CommuDistrictSelected == null && checkedValue == false) {
          Fluttertoast.showToast(
              msg: 'Please Select Communication Address District',
              toastLength: Toast.LENGTH_SHORT);
        } else if (CommuMandalSelected == null && checkedValue == false) {
          Fluttertoast.showToast(
              msg: 'Please Select Communication Address Mandal',
              toastLength: Toast.LENGTH_SHORT);
        } else if (CommuVillageSelected == null && checkedValue == false) {
          Fluttertoast.showToast(
              msg: 'Please Select Communication Address Village',
              toastLength: Toast.LENGTH_SHORT);
        } else if (CommuHamletSelected == null && checkedValue == false) {
          Fluttertoast.showToast(
              msg: 'Please Select Communication Address Hamlet',
              toastLength: Toast.LENGTH_SHORT);
        } else if (CommLandMarkController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Communication Address Land Mark',
              toastLength: Toast.LENGTH_SHORT);
        } else if (CommPINCODEtextController.text == "PIN CODE" ||
            CommPINCODEtextController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Communication Address PIN Code',
              toastLength: Toast.LENGTH_SHORT);
        } else if (ReferralComplaintselectedvalue == null) {
          Fluttertoast.showToast(
              msg: 'Please Select Complaint', toastLength: Toast.LENGTH_SHORT);
        } else if (ReferralSeverityselectedvalue == null) {
          Fluttertoast.showToast(
              msg: 'Please Select Severity', toastLength: Toast.LENGTH_SHORT);
        } else if (ClinicalFindingController.text == null ||
            ClinicalFindingController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Clinical Findings',
              toastLength: Toast.LENGTH_SHORT);
        } else if (MultipleInvestigationsSelectedString == "" ||
            MultipleInvestigationsSelectedString == null) {
          Fluttertoast.showToast(
              msg: 'Please Select Investigations',
              toastLength: Toast.LENGTH_SHORT);
        } else if (ReferralCategoryselectedvalue == null) {
          Fluttertoast.showToast(
              msg: 'Please Select Category', toastLength: Toast.LENGTH_SHORT);
        } else if (ProvisionalDiagnosisDoctorController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Provisional Diagnosis Doctor',
              toastLength: Toast.LENGTH_SHORT);
        } else if (ProvisionalDiagnosisSymptomsController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Provisional Diagnosis Symptom',
              toastLength: Toast.LENGTH_SHORT);
        } else if (MultipleTreatmentsSelectedString == "" ||
            MultipleTreatmentsSelectedString == null) {
          Fluttertoast.showToast(
              msg: 'Please Select Treatment', toastLength: Toast.LENGTH_SHORT);
        } else if (ReferalDateStringValue == "" ||
            ReferalDateStringValue == "Select Reporting Date") {
          Fluttertoast.showToast(
              msg: 'Please Select Reporting Date',
              toastLength: Toast.LENGTH_SHORT);
        } else if (ReferralCardStateSelected == null) {
          Fluttertoast.showToast(
              msg: 'Please Select State', toastLength: Toast.LENGTH_SHORT);
        } else if (ReferralCardDistrictSelected == null) {
          Fluttertoast.showToast(
              msg: 'Please Select District to Get Network Hospital',
              toastLength: Toast.LENGTH_SHORT);
        } else if (NetworkHospitalSelected == null) {
          Fluttertoast.showToast(
              msg: 'Please Select Network Hospital',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_1questionvaluesend != "Y" &&
            _1questionvaluesend != "N" &&
            _ReferralTypequestionvaluesend != "P") {
          Fluttertoast.showToast(
              msg: 'Please Select Call to N/w Hospital',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_1questionvaluesend == "Y" &&
            NWHAarogyamithraname.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Vaidya Mithra Name',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_1questionvaluesend == "Y" &&
            NWHAarogyamithracontactNo.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Contact Number',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_1questionvaluesend == "Y" &&
            NWHAarogyamithracontactNo.text.length < 10) {
          Fluttertoast.showToast(
              msg: 'Please Enter 10 digit Contact Number',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_1questionvaluesend == "Y" &&
            NWHAarogyamithracontactNo.text[0] != "5" &&
            NWHAarogyamithracontactNo.text[0] != "6" &&
            NWHAarogyamithracontactNo.text[0] != "7" &&
            NWHAarogyamithracontactNo.text[0] != "8" &&
            NWHAarogyamithracontactNo.text[0] != "9") {
          Fluttertoast.showToast(
              msg: 'Contact Number should start from 5 to 9',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_ReferralTypequestionvaluesend != "P" &&
            _ReferralTypequestionvaluesend != "E") {
          Fluttertoast.showToast(
              msg: 'Please Select Referral Type',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_ReferralTypequestionvaluesend == "E" &&
            transportmodeselected == null) {
          Fluttertoast.showToast(
              msg: 'Please Select Transport Mode',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_ReferralTypequestionvaluesend == "E" &&
            transportmodeselectedsend == "108" &&
            refferenceid108Controller.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter 108 Reference Id',
              toastLength: Toast.LENGTH_SHORT);
        } else {
          // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
          connectivityservice.checkconnectivity().then((intenet) async {
            if (intenet != null && intenet) {
              progressDialog?.showMaterial(
                  title: "Submitting Data", message: "Please wait");

              final ReferralSubmitResponseList user =
                  await apiService.submitformforpchreferral(
                      referralcarddetailsmain.householdcardno != null
                          ? referralcarddetailsmain.householdcardno!
                          : "",
                      NameTextController.text != null
                          ? NameTextController.text
                          : "",
                      GenderselectedvalueSend ?? '',
                      referralcarddetailsmain.dateOfBirth ?? '',
                      yearsage ?? '',
                      monthage ?? '',
                      daysage ?? '',
                      RelationshipselectedvalueSend ?? '',
                      CasteselectedvalueSend ?? '',
                      OccupationselectedvalueSend ?? '',
                      ContactNumbertextController.text,
                      FamilyHeadNametextController.text,
                      HouseNotextController.text,
                      StreettextController.text,
                      DistrictCodeforcardaddressmandal ?? '',
                      CardMandalselectedvalueSend ?? '',
                      CardVillageselectedvalueSend ?? '',
                      CardHamletselectedvalueSend ?? '',
                      LandMarkController.text,
                      PINCODEtextController.text,
                      CommuHouseNotextController.text,
                      CommStreettextController.text,
                      CommuDistselectedvalueSend ?? '',
                      CommuMandalselectedvalueSend ?? '',
                      CommuVillageselectedvalueSend ?? '',
                      CommuHamletselectedvalueSend ?? '',
                      CommPINCODEtextController.text,
                      ReferralComplaintselectedvalue ?? '',
                      ReferralSeverityselectedvalue ?? '',
                      MultipleTreatmentsSelectedString ?? '',
                      MultipleInvestigationsSelectedString ?? '',
                      ProvisionalDiagnosisDoctorController.text,
                      ProvisionalDiagnosisSymptomsController.text,
                      ReferralCategoryselectedvalue ?? '',
                      NetworkHospitalSelected ?? '',
                      datereferralcardsend ?? '',
                      ReferalDateStringValue,
                      MaritalselectedvalueSend ?? '',
                      transportmodeselectedsend ?? '',
                      ReferalCallDateStringValue,
                      refferenceCallDurationController.text,
                      refferenceid108Controller.text,
                      _1questionvaluesend ?? '',
                      NWHAarogyamithraname.text,
                      NWHAarogyamithracontactNo.text,
                      _ReferralTypequestionvaluesend ?? '');

              if (user.message != null) {
                progressDialog?.dismiss();

                final snackBar = SnackBar(
                  duration: const Duration(minutes: 5),
                  behavior: SnackBarBehavior.floating,
                  content: Text(
                    user.message!,
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.normal,
                      fontSize: MediaQuery.of(context).size.height * 0.024,
                    ),
                  ),
                  action: SnackBarAction(
                    label: "OK",
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                          builder: (BuildContext context) =>
                              NavigationHomeScreen("Referral"),
                        ),
                        (Route route) => false,
                      );
                    },
                  ),
                );

                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              } else if (user.status != null) {
                progressDialog?.dismiss();

                final snackBar = SnackBar(
                  duration: const Duration(minutes: 5),
                  behavior: SnackBarBehavior.floating,
                  content: Text(
                    user.status!,
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.normal,
                      fontSize: MediaQuery.of(context).size.height * 0.024,
                    ),
                  ),
                  action: SnackBarAction(
                    label: "OK",
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                          builder: (BuildContext context) =>
                              NavigationHomeScreen("Referral"),
                        ),
                        (Route route) => false,
                      );
                    },
                  ),
                );

                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              } else {
                progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text("No Data Found"));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }
            } else {
              progressDialog?.dismiss();
              final snackBar =
                  SnackBar(content: Text("No Internet, Check Connectivity!"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          });
        }
      } else {
        // No-Internet Case
        final snackBar =
            SnackBar(content: Text("No Internet, Check Connectivity!"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  bool validateAndSave() {
    final form = globalFormKey.currentState;
    // if (form.validate()) {
    //   form?.save();
    //   return true;
    // }
    // return false;

    if (form != null && form.validate()) {
      form.save();
      return true;
    }
    return false;
  }
}
