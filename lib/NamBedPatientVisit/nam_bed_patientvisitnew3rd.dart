import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
// import 'package:flutter_native_image/flutter_native_image.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:location/location.dart';
import 'package:ysr_mithra/models/onbed_patient_submit_response_list.dart';
import 'package:ysr_mithra/models/onbed_patient_visit_details_main.dart';
import 'package:ysr_mithra/models/onbed_patients_detail_list_mainlatest.dart';
import 'package:ysr_mithra/models/onbedpatients_detailsmain.dart';
import 'package:ysr_mithra/screens/Navigation/navigation_home_screen.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/EncryptionHelper.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';

class NamBedPatientVisitScreen3rd extends StatefulWidget {
  List<OnBedPatientVisitDetails> onBedPatientvisitdetails;

  NamBedPatientVisitScreen3rd(this.onBedPatientvisitdetails, {Key? key})
      : super(key: key);

  @override
  _NamBedPatientVisitScreenState createState() =>
      _NamBedPatientVisitScreenState();
}

class _NamBedPatientVisitScreenState
    extends State<NamBedPatientVisitScreen3rd> {
  APIService apiService = new APIService();
  CustomAlert customalert = new CustomAlert();
  ExceptionHandle excep = ExceptionHandle();
  ConnectivityService connectivityservice = new ConnectivityService();
  OnBedPatientVisitDetails _onBedPatientVisitDetailssub =
      new OnBedPatientVisitDetails();
  final scaffoldKey = GlobalKey<ScaffoldState>();
  // OnBedPatientDetailsListMain onbedPtientListMain;
  // List<OnBedPatientDetailsList> onbedPtientList;

  OnBedPatientDetailsListMainLatest onbedPtientListMain =
      new OnBedPatientDetailsListMainLatest();

  List<OnBedList> onbedPtientListaftersearch = [];

  OnBedList getdetails = new OnBedList();

  OnBedPatientDetailsMain? onbedPtientMain;

  ProgressDialog? progressDialog;
  int _10sub1iquestionvalue = -1;
  int _10sub1iiquestionvalue = -1;
  int _10sub1iiiquestionvalue = -1;

  String? _10sub1iquestionvaluesend;
  String? _10sub1iiquestionvaluesend;
  String? _10sub1iiiquestionvaluesend;

  int _moneysub1iquestionvalue = -1;
  int _moneysub1iiquestionvalue = -1;
  int _moneysub1iiiquestionvalue = -1;

  String? _moneysub1iquestionvaluesend;
  String? _moneysub1iiquestionvaluesend;
  String? _moneysub1iiiquestionvaluesend;

  String? selectedcasenumber;

  String? ifselected;

  XFile? CameraimageURI;
  File? CameraimageResizedForBase64;
  String? CameraphotoBase64;
  String? CameraImagefileName;
  XFile? _compressedCFile;

  XFile? GalleryimageURI;
  File? GalleryimageResizedForBase64;
  String? GalleryphotoBase64;
  String? GalleryImagefileName;
  String? GalleryImagefileNamewithoutpicker;
  XFile? _compressedCFileGel;

  String? ErrorMessage;
  static LatLng? latLng;
  LocationData? currentLocation;
  String? currentlat;
  String? currentlang;

  String? onbedpatientcounr;
  String? onbedpatientupdated;
  String? onbedpatienttobeupdated;

  String bannerclicked = "";

  TextEditingController BeforeAdmissionamtController = TextEditingController();
  TextEditingController AtTimeAdmissionamtController = TextEditingController();
  TextEditingController AfterAdmissionamtController = TextEditingController();
  TextEditingController searchEditTextController = TextEditingController();

  String? encryptedPid;
  String? biometricType;
  bool isCaptureSuccess =  false;

  @override
  void initState() {
    if (widget.onBedPatientvisitdetails != null) {
      for (int i = 0; i < widget.onBedPatientvisitdetails.length; i++) {
        _onBedPatientVisitDetailssub = widget.onBedPatientvisitdetails[0];
      }
    }

    super.initState();
  }

  void _handle10sub1iquestionchanges(int? value) {
    setState(() {
      _10sub1iquestionvalue = value ?? -1;
      switch (_10sub1iquestionvalue) {
        case 0:
          _10sub1iquestionvaluesend = "YES";
          break;
        case 1:
          _10sub1iquestionvaluesend = "NO";
          break;
      }
    });
  }

  void _handle10sub1iiquestionchanges(int? value) {
    setState(() {
      _10sub1iiquestionvalue = value ?? -1;
      switch (_10sub1iiquestionvalue) {
        case 0:
          _10sub1iiquestionvaluesend = "YES";
          break;
        case 1:
          _10sub1iiquestionvaluesend = "NO";
          break;
      }
    });
  }

  void _handle10sub1iiiquestionchanges(int? value) {
    setState(() {
      _10sub1iiiquestionvalue = value ?? -1;
      switch (_10sub1iiiquestionvalue) {
        case 0:
          _10sub1iiiquestionvaluesend = "YES";
          break;
        case 1:
          _10sub1iiiquestionvaluesend = "NO";
          break;
      }
    });
  }

  void _handlemoneysub1iquestionchanges(int? value) {
    setState(() {
      _moneysub1iquestionvalue = value ?? -1;
      switch (_moneysub1iquestionvalue) {
        case 0:
          _moneysub1iquestionvaluesend = "YES";
          break;
        case 1:
          _moneysub1iquestionvaluesend = "NO";
          break;
      }
    });
  }

  void _handlemoneysub1iiquestionchanges(int? value) {
    setState(() {
      _moneysub1iiquestionvalue = value ?? -1;
      switch (_moneysub1iiquestionvalue) {
        case 0:
          _moneysub1iiquestionvaluesend = "YES";
          break;
        case 1:
          _moneysub1iiquestionvaluesend = "NO";
          break;
      }
    });
  }

  void _handlemoneysub1iiiquestionchanges(int? value) {
    setState(() {
      _moneysub1iiiquestionvalue = value ?? -1;
      switch (_moneysub1iiiquestionvalue) {
        case 0:
          _moneysub1iiiquestionvaluesend = "YES";
          break;
        case 1:
          _moneysub1iiiquestionvaluesend = "NO";
          break;
      }
    });
  }

  static const _chars =
      'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
  Random _rnd = Random();
  String getRandomString(int length) => String.fromCharCodes(Iterable.generate(
      length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));

  String? randomvalonBedVisitFileName;
  String? nameforonBedVisitFileName;

  String? randomvalMoneyCollectedFileName;
  String? nameforMoneyCollectedFileName;

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    onbedPtientListMain = new OnBedPatientDetailsListMainLatest();
    onbedPtientMain = new OnBedPatientDetailsMain();

    print(GalleryphotoBase64);

    setState(() {
      if (_moneysub1iquestionvaluesend == "YES" ||
          _moneysub1iiquestionvaluesend == "YES" ||
          _moneysub1iiiquestionvaluesend == "YES") {
        ifselected = "Selected";
      } else {
        ifselected = "Not";
      }
    });

    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Colors.grey.shade300,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
          title: Text("On Bed Patient"),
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
            child: ListView(children: <Widget>[
              Container(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        margin: EdgeInsets.all(
                            MediaQuery.of(context).size.height * 0.012),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                                MediaQuery.of(context).size.height * 0.012),
                            gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                stops: [
                                  0.5,
                                  0.9
                                ],
                                colors: [
                                  Colors.green[400]!,
                                  Colors.green[300]!
                                ])),
                        child: Container(
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.012,
                              right: 0,
                              top: MediaQuery.of(context).size.height * 0.012,
                              bottom: 0),
                          height: SizeConfig.blockSizeVertical * 27,
                          // flex: 3,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: <Widget>[
                              Expanded(
                                flex: 1,
                                child: Container(
                                  // padding: const EdgeInsets.only(left: 10),
                                  // height: 150,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            // padding: EdgeInsets.only(top: 0),
                                            child: Text("Case No",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            // padding: EdgeInsets.only(top: 0),
                                            child: Text("Patient Name",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            // padding: EdgeInsets.only(bottom: 0),
                                            child: Text("Case Status",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            // padding: EdgeInsets.only(bottom: 0),
                                            child: Text("Gender",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            // padding: EdgeInsets.only(bottom: 0),
                                            child: Text("Age",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022))),
                                      ),
                                      Expanded(
                                        flex: 2,
                                        child: Container(
                                            // padding: EdgeInsets.only(bottom: 0),
                                            child: Text("Admission Date",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022))),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Container(
                                  // padding: const EdgeInsets.only(left: 10),
                                  // height: 150,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            // alignment: Alignment.centerLeft,
                                            // padding: EdgeInsets.only(top: 0),
                                            child: Text(
                                          _onBedPatientVisitDetailssub.caseId !=
                                                  null
                                              ? ":  ${_onBedPatientVisitDetailssub.caseId}"
                                              : ":  Case No",
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.022),
                                          overflow: TextOverflow.ellipsis,
                                        )),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            // alignment: Alignment.centerLeft,
                                            // padding: EdgeInsets.only(bottom: 0),
                                            child: Text(
                                                _onBedPatientVisitDetailssub
                                                            .patientName !=
                                                        null
                                                    ? ":  ${_onBedPatientVisitDetailssub.patientName}"
                                                    : ":  Name",
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            // padding: EdgeInsets.only(bottom: 0),
                                            child: Text(
                                                _onBedPatientVisitDetailssub
                                                            .caseStatus !=
                                                        null
                                                    ? ":  ${_onBedPatientVisitDetailssub.caseStatus}"
                                                    : ":  Case Status",
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                    color: Colors.black87,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            // padding: EdgeInsets.only(bottom: 0),
                                            child: Text(
                                                _onBedPatientVisitDetailssub
                                                            .gender !=
                                                        null
                                                    ? ":  ${_onBedPatientVisitDetailssub.gender}"
                                                    : ":  Gender",
                                                style: TextStyle(
                                                    color: Colors.black87,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022),
                                                overflow:
                                                    TextOverflow.ellipsis)),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            // padding: EdgeInsets.only(bottom: 0),
                                            child: Text(
                                                _onBedPatientVisitDetailssub
                                                            .age !=
                                                        null
                                                    ? ":  ${_onBedPatientVisitDetailssub.age}"
                                                    : ":  Age",
                                                style: TextStyle(
                                                    color: Colors.black87,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022))),
                                      ),
                                      Expanded(
                                        flex: 2,
                                        child: Container(
                                            // padding: EdgeInsets.only(bottom: 0),
                                            child: Text(
                                                _onBedPatientVisitDetailssub
                                                            .admissionDate !=
                                                        null
                                                    ? ":  ${_onBedPatientVisitDetailssub.admissionDate}"
                                                    : ":  Admission Date",
                                                style: TextStyle(
                                                    color: Colors.black87,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022),
                                                overflow:
                                                    TextOverflow.ellipsis)),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      //question 10 sub 1
                      Container(
                        margin: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.012,
                            right: MediaQuery.of(context).size.height * 0.012),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              MediaQuery.of(context).size.height * 0.012),
                          color: Colors.blue[100],
                        ),
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.018),
                        height: SizeConfig.blockSizeVertical * 07,
                        // color: Colors.grey[200],
                        child: Text('Patient Satisfied With :',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize:
                                  MediaQuery.of(context).size.height * 0.025,
                            )),
                      ),

                      //question 10 sub1 i
                      Container(
                        margin: EdgeInsets.only(
                            top: 0,
                            bottom: 0,
                            left: MediaQuery.of(context).size.height * 0.009),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                                padding: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        0.006,
                                    bottom: 0,
                                    left: MediaQuery.of(context).size.height *
                                        0.009),
                                child: Text("i. Treatment Provided.",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.024))),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: <Widget>[
                                Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: <Widget>[
                                      new Radio(
                                        value: 0,
                                        groupValue: _10sub1iquestionvalue,
                                        onChanged:
                                            _handle10sub1iquestionchanges,
                                      ),
                                      new Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.012),
                                          color: _10sub1iquestionvalue == -1 ||
                                                  _10sub1iquestionvalue == 1
                                              ? Colors.white
                                              : Colors.green,
                                          boxShadow: [
                                            BoxShadow(spreadRadius: 1),
                                          ],
                                        ),
                                        //     width: MediaQuery.of(context).size.height * 0.070,
                                        padding: EdgeInsets.all(
                                            MediaQuery.of(context).size.height *
                                                0.006),
                                        child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.003,
                                                    horizontal:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.010),
                                                child: Text(
                                                  'Yes',
                                                  style: _10sub1iquestionvalue ==
                                                              -1 ||
                                                          _10sub1iquestionvalue ==
                                                              1
                                                      ? new TextStyle(
                                                          fontSize:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022,
                                                          fontWeight: FontWeight
                                                              .normal,
                                                          color: Colors.black)
                                                      : new TextStyle(
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.white),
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
                                        groupValue: _10sub1iquestionvalue,
                                        onChanged:
                                            _handle10sub1iquestionchanges,
                                      ),
                                      new Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.012),
                                          color: _10sub1iquestionvalue == -1 ||
                                                  _10sub1iquestionvalue == 0
                                              ? Colors.white
                                              : Colors.red,
                                          boxShadow: [
                                            BoxShadow(spreadRadius: 1),
                                          ],
                                        ),
                                        //    width: MediaQuery.of(context).size.height * 0.06,
                                        padding: EdgeInsets.all(
                                            MediaQuery.of(context).size.height *
                                                0.006),
                                        child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.003,
                                                    horizontal:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.010),
                                                child: Text(
                                                  'No',
                                                  style: _10sub1iquestionvalue ==
                                                              -1 ||
                                                          _10sub1iquestionvalue ==
                                                              0
                                                      ? new TextStyle(
                                                          fontSize:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022,
                                                          fontWeight: FontWeight
                                                              .normal,
                                                          color: Colors.black)
                                                      : new TextStyle(
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.white),
                                                ),
                                              ),
                                            ]),
                                      ),
                                    ]),
                              ],
                            )
                          ],
                        ),
                      ),

                      //question 10 sub1 ii
                      Container(
                        margin: EdgeInsets.only(
                            top: 0,
                            bottom: 0,
                            left: MediaQuery.of(context).size.height * 0.009),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                                padding: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        0.006,
                                    bottom: 0,
                                    left: MediaQuery.of(context).size.height *
                                        0.009),
                                child: Text("ii. Food Provided.",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.024))),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: <Widget>[
                                Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: <Widget>[
                                      new Radio(
                                        value: 0,
                                        groupValue: _10sub1iiquestionvalue,
                                        onChanged:
                                            _handle10sub1iiquestionchanges,
                                      ),
                                      new Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.012),
                                          color: _10sub1iiquestionvalue == -1 ||
                                                  _10sub1iiquestionvalue == 1
                                              ? Colors.white
                                              : Colors.green,
                                          boxShadow: [
                                            BoxShadow(spreadRadius: 1),
                                          ],
                                        ),
                                        //     width: MediaQuery.of(context).size.height * 0.070,
                                        padding: EdgeInsets.all(
                                            MediaQuery.of(context).size.height *
                                                0.006),
                                        child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.003,
                                                    horizontal:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.010),
                                                child: Text(
                                                  'Yes',
                                                  style: _10sub1iiquestionvalue ==
                                                              -1 ||
                                                          _10sub1iiquestionvalue ==
                                                              1
                                                      ? new TextStyle(
                                                          fontSize:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022,
                                                          fontWeight: FontWeight
                                                              .normal,
                                                          color: Colors.black)
                                                      : new TextStyle(
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.white),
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
                                        groupValue: _10sub1iiquestionvalue,
                                        onChanged:
                                            _handle10sub1iiquestionchanges,
                                      ),
                                      new Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.012),
                                          color: _10sub1iiquestionvalue == -1 ||
                                                  _10sub1iiquestionvalue == 0
                                              ? Colors.white
                                              : Colors.red,
                                          boxShadow: [
                                            BoxShadow(spreadRadius: 1),
                                          ],
                                        ),
                                        //    width: MediaQuery.of(context).size.height * 0.06,
                                        padding: EdgeInsets.all(
                                            MediaQuery.of(context).size.height *
                                                0.006),
                                        child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.003,
                                                    horizontal:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.010),
                                                child: Text(
                                                  'No',
                                                  style: _10sub1iiquestionvalue ==
                                                              -1 ||
                                                          _10sub1iiquestionvalue ==
                                                              0
                                                      ? new TextStyle(
                                                          fontSize:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022,
                                                          fontWeight: FontWeight
                                                              .normal,
                                                          color: Colors.black)
                                                      : new TextStyle(
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.white),
                                                ),
                                              ),
                                            ]),
                                      ),
                                    ]),
                              ],
                            )
                          ],
                        ),
                      ),

                      //question 10 sub1 iii
                      Container(
                        margin: EdgeInsets.only(
                            top: 0,
                            bottom: 0,
                            left: MediaQuery.of(context).size.height * 0.009),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                                padding: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        0.006,
                                    bottom: 0,
                                    left: MediaQuery.of(context).size.height *
                                        0.009),
                                child: Text(
                                    "iii. Facilities (Linen, Bathrooms, Cleaning).",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.024))),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: <Widget>[
                                Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: <Widget>[
                                      new Radio(
                                        value: 0,
                                        groupValue: _10sub1iiiquestionvalue,
                                        onChanged:
                                            _handle10sub1iiiquestionchanges,
                                      ),
                                      new Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.012),
                                          color: _10sub1iiiquestionvalue ==
                                                      -1 ||
                                                  _10sub1iiiquestionvalue == 1
                                              ? Colors.white
                                              : Colors.green,
                                          boxShadow: [
                                            BoxShadow(spreadRadius: 1),
                                          ],
                                        ),
                                        //     width: MediaQuery.of(context).size.height * 0.070,
                                        padding: EdgeInsets.all(
                                            MediaQuery.of(context).size.height *
                                                0.006),
                                        child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.003,
                                                    horizontal:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.010),
                                                child: Text(
                                                  'Yes',
                                                  style: _10sub1iiiquestionvalue ==
                                                              -1 ||
                                                          _10sub1iiiquestionvalue ==
                                                              1
                                                      ? new TextStyle(
                                                          fontSize:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022,
                                                          fontWeight: FontWeight
                                                              .normal,
                                                          color: Colors.black)
                                                      : new TextStyle(
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.white),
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
                                        groupValue: _10sub1iiiquestionvalue,
                                        onChanged:
                                            _handle10sub1iiiquestionchanges,
                                      ),
                                      new Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.012),
                                          color: _10sub1iiiquestionvalue ==
                                                      -1 ||
                                                  _10sub1iiiquestionvalue == 0
                                              ? Colors.white
                                              : Colors.red,
                                          boxShadow: [
                                            BoxShadow(spreadRadius: 1),
                                          ],
                                        ),
                                        //    width: MediaQuery.of(context).size.height * 0.06,
                                        padding: EdgeInsets.all(5.0),
                                        child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.003,
                                                    horizontal:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.010),
                                                child: Text(
                                                  'No',
                                                  style: _10sub1iiiquestionvalue ==
                                                              -1 ||
                                                          _10sub1iiiquestionvalue ==
                                                              0
                                                      ? new TextStyle(
                                                          fontSize:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022,
                                                          fontWeight: FontWeight
                                                              .normal,
                                                          color: Colors.black)
                                                      : new TextStyle(
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.white),
                                                ),
                                              ),
                                            ]),
                                      ),
                                    ]),
                              ],
                            )
                          ],
                        ),
                      ),

                      //question 10 sub 1
                      Container(
                        margin: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.012,
                            right: MediaQuery.of(context).size.height * 0.012),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              MediaQuery.of(context).size.height * 0.012),
                          color: Colors.blue[100],
                        ),
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.018),
                        height: SizeConfig.blockSizeVertical * 07,
                        // color: Colors.grey[200],
                        child: Text('Money Collected from Patient :',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize:
                                  MediaQuery.of(context).size.height * 0.025,
                            )),
                      ),

                      //question 10 sub1 i
                      Container(
                        margin: EdgeInsets.only(
                            top: 0,
                            bottom: 0,
                            left: MediaQuery.of(context).size.height * 0.009),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                                padding: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        0.006,
                                    bottom: 0,
                                    left: MediaQuery.of(context).size.height *
                                        0.009),
                                child: Text("i. Before Admission.",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.024))),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: <Widget>[
                                Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: <Widget>[
                                      new Radio(
                                        value: 0,
                                        groupValue: _moneysub1iquestionvalue,
                                        onChanged:
                                            _handlemoneysub1iquestionchanges,
                                      ),
                                      new Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.012),
                                          color: _moneysub1iquestionvalue ==
                                                      -1 ||
                                                  _moneysub1iquestionvalue == 1
                                              ? Colors.white
                                              : Colors.green,
                                          boxShadow: [
                                            BoxShadow(spreadRadius: 1),
                                          ],
                                        ),
                                        //     width: MediaQuery.of(context).size.height * 0.070,
                                        padding: EdgeInsets.all(
                                            MediaQuery.of(context).size.height *
                                                0.006),
                                        child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.003,
                                                    horizontal:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.010),
                                                child: Text(
                                                  'Yes',
                                                  style: _moneysub1iquestionvalue ==
                                                              -1 ||
                                                          _moneysub1iquestionvalue ==
                                                              1
                                                      ? new TextStyle(
                                                          fontSize:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022,
                                                          fontWeight: FontWeight
                                                              .normal,
                                                          color: Colors.black)
                                                      : new TextStyle(
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.white),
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
                                        groupValue: _moneysub1iquestionvalue,
                                        onChanged:
                                            _handlemoneysub1iquestionchanges,
                                      ),
                                      new Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.012),
                                          color: _moneysub1iquestionvalue ==
                                                      -1 ||
                                                  _moneysub1iquestionvalue == 0
                                              ? Colors.white
                                              : Colors.red,
                                          boxShadow: [
                                            BoxShadow(spreadRadius: 1),
                                          ],
                                        ),
                                        //    width: MediaQuery.of(context).size.height * 0.06,
                                        padding: EdgeInsets.all(
                                            MediaQuery.of(context).size.height *
                                                0.006),
                                        child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.003,
                                                    horizontal:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.010),
                                                child: Text(
                                                  'No',
                                                  style: _moneysub1iquestionvalue ==
                                                              -1 ||
                                                          _moneysub1iquestionvalue ==
                                                              0
                                                      ? new TextStyle(
                                                          fontSize:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022,
                                                          fontWeight: FontWeight
                                                              .normal,
                                                          color: Colors.black)
                                                      : new TextStyle(
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.white),
                                                ),
                                              ),
                                            ]),
                                      ),
                                    ]),
                              ],
                            )
                          ],
                        ),
                      ),

                      Visibility(
                        visible: _moneysub1iquestionvaluesend == "YES"
                            ? true
                            : false,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 0,
                              horizontal:
                                  MediaQuery.of(context).size.height * 0.024),
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text("Amount Collected?",
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                        color: Colors.blue[800],
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.025)),
                                Container(
                                  margin: EdgeInsets.only(
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.012,
                                      right:
                                          MediaQuery.of(context).size.height *
                                              0.180),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                        MediaQuery.of(context).size.height *
                                            0.012),
                                    color: Colors.grey[200],
                                  ),
                                  alignment: Alignment.centerLeft,
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.018),
                                  height: SizeConfig.blockSizeVertical * 07,
                                  child: TextFormField(
                                    controller: BeforeAdmissionamtController,
                                    autofocus: false,
                                    inputFormatters: [
                                      LengthLimitingTextInputFormatter(10),
                                      FilteringTextInputFormatter.allow(
                                          RegExp('[0-9]'))
                                    ],
                                    // controller: NWHAarogyamithracontactNo,
                                    keyboardType: TextInputType.number,
                                    decoration: new InputDecoration(
                                      border: InputBorder.none,
                                      hintText: "Enter Amount ",
                                      hintStyle: TextStyle(
                                          color: Colors.black26,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.025),
                                    ),
                                    style: TextStyle(
                                        color: Colors.black54,
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.025),
                                  ),
                                ),
                              ]),
                        ),
                      ),

                      //question 10 sub1 ii
                      Container(
                        margin: EdgeInsets.only(
                            top: 0,
                            bottom: 0,
                            left: MediaQuery.of(context).size.height * 0.009),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                                padding: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        0.006,
                                    bottom: 0,
                                    left: MediaQuery.of(context).size.height *
                                        0.009),
                                child: Text("ii. At the time of Admission.",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.024))),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: <Widget>[
                                Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: <Widget>[
                                      new Radio(
                                        value: 0,
                                        groupValue: _moneysub1iiquestionvalue,
                                        onChanged:
                                            _handlemoneysub1iiquestionchanges,
                                      ),
                                      new Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.012),
                                          color: _moneysub1iiquestionvalue ==
                                                      -1 ||
                                                  _moneysub1iiquestionvalue == 1
                                              ? Colors.white
                                              : Colors.green,
                                          boxShadow: [
                                            BoxShadow(spreadRadius: 1),
                                          ],
                                        ),
                                        //     width: MediaQuery.of(context).size.height * 0.070,
                                        padding: EdgeInsets.all(
                                            MediaQuery.of(context).size.height *
                                                0.006),
                                        child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.003,
                                                    horizontal:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.010),
                                                child: Text(
                                                  'Yes',
                                                  style: _moneysub1iiquestionvalue ==
                                                              -1 ||
                                                          _moneysub1iiquestionvalue ==
                                                              1
                                                      ? new TextStyle(
                                                          fontSize:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022,
                                                          fontWeight: FontWeight
                                                              .normal,
                                                          color: Colors.black)
                                                      : new TextStyle(
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.white),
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
                                        groupValue: _moneysub1iiquestionvalue,
                                        onChanged:
                                            _handlemoneysub1iiquestionchanges,
                                      ),
                                      new Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.012),
                                          color: _moneysub1iiquestionvalue ==
                                                      -1 ||
                                                  _moneysub1iiquestionvalue == 0
                                              ? Colors.white
                                              : Colors.red,
                                          boxShadow: [
                                            BoxShadow(spreadRadius: 1),
                                          ],
                                        ),
                                        //    width: MediaQuery.of(context).size.height * 0.06,
                                        padding: EdgeInsets.all(
                                            MediaQuery.of(context).size.height *
                                                0.006),
                                        child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.003,
                                                    horizontal:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.010),
                                                child: Text(
                                                  'No',
                                                  style: _moneysub1iiquestionvalue ==
                                                              -1 ||
                                                          _moneysub1iiquestionvalue ==
                                                              0
                                                      ? new TextStyle(
                                                          fontSize:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022,
                                                          fontWeight: FontWeight
                                                              .normal,
                                                          color: Colors.black)
                                                      : new TextStyle(
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.white),
                                                ),
                                              ),
                                            ]),
                                      ),
                                    ]),
                              ],
                            )
                          ],
                        ),
                      ),

                      Visibility(
                        visible: _moneysub1iiquestionvaluesend == "YES"
                            ? true
                            : false,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 0,
                              horizontal:
                                  MediaQuery.of(context).size.height * 0.024),
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text("Amount Collected?",
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                        color: Colors.blue[800],
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.025)),
                                Container(
                                  margin: EdgeInsets.only(
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.012,
                                      right:
                                          MediaQuery.of(context).size.height *
                                              0.180),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                        MediaQuery.of(context).size.height *
                                            0.012),
                                    color: Colors.grey[200],
                                  ),
                                  alignment: Alignment.centerLeft,
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.018),
                                  height: SizeConfig.blockSizeVertical * 07,
                                  child: TextFormField(
                                    controller: AtTimeAdmissionamtController,
                                    autofocus: false,
                                    inputFormatters: [
                                      LengthLimitingTextInputFormatter(10),
                                      FilteringTextInputFormatter.allow(
                                          RegExp('[0-9]'))
                                    ],
                                    // controller: NWHAarogyamithracontactNo,
                                    keyboardType: TextInputType.number,
                                    decoration: new InputDecoration(
                                      border: InputBorder.none,
                                      hintText: "Enter Amount ",
                                      hintStyle: TextStyle(
                                          color: Colors.black26,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.025),
                                    ),
                                    style: TextStyle(
                                        color: Colors.black54,
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.025),
                                  ),
                                ),
                              ]),
                        ),
                      ),

                      //question 10 sub1 iii
                      Container(
                        margin: EdgeInsets.only(
                            top: 0,
                            bottom: 0,
                            left: MediaQuery.of(context).size.height * 0.009),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                                padding: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        0.006,
                                    bottom: 0,
                                    left: MediaQuery.of(context).size.height *
                                        0.009),
                                child: Text("iii. After Admission.",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.024))),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: <Widget>[
                                Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: <Widget>[
                                      new Radio(
                                        value: 0,
                                        groupValue: _moneysub1iiiquestionvalue,
                                        onChanged:
                                            _handlemoneysub1iiiquestionchanges,
                                      ),
                                      new Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.012),
                                          color: _moneysub1iiiquestionvalue ==
                                                      -1 ||
                                                  _moneysub1iiiquestionvalue ==
                                                      1
                                              ? Colors.white
                                              : Colors.green,
                                          boxShadow: [
                                            BoxShadow(spreadRadius: 1),
                                          ],
                                        ),
                                        //     width: MediaQuery.of(context).size.height * 0.070,
                                        padding: EdgeInsets.all(
                                            MediaQuery.of(context).size.height *
                                                0.006),
                                        child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.003,
                                                    horizontal:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.010),
                                                child: Text(
                                                  'Yes',
                                                  style: _moneysub1iiiquestionvalue ==
                                                              -1 ||
                                                          _moneysub1iiiquestionvalue ==
                                                              1
                                                      ? new TextStyle(
                                                          fontSize:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022,
                                                          fontWeight: FontWeight
                                                              .normal,
                                                          color: Colors.black)
                                                      : new TextStyle(
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.white),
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
                                        groupValue: _moneysub1iiiquestionvalue,
                                        onChanged:
                                            _handlemoneysub1iiiquestionchanges,
                                      ),
                                      new Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.012),
                                          color: _moneysub1iiiquestionvalue ==
                                                      -1 ||
                                                  _moneysub1iiiquestionvalue ==
                                                      0
                                              ? Colors.white
                                              : Colors.red,
                                          boxShadow: [
                                            BoxShadow(spreadRadius: 1),
                                          ],
                                        ),
                                        //    width: MediaQuery.of(context).size.height * 0.06,
                                        padding: EdgeInsets.all(
                                            MediaQuery.of(context).size.height *
                                                0.006),
                                        child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.003,
                                                    horizontal:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.010),
                                                child: Text(
                                                  'No',
                                                  style: _moneysub1iiiquestionvalue ==
                                                              -1 ||
                                                          _moneysub1iiiquestionvalue ==
                                                              0
                                                      ? new TextStyle(
                                                          fontSize:
                                                              MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022,
                                                          fontWeight: FontWeight
                                                              .normal,
                                                          color: Colors.black)
                                                      : new TextStyle(
                                                          fontSize: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.022,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.white),
                                                ),
                                              ),
                                            ]),
                                      ),
                                    ]),
                              ],
                            )
                          ],
                        ),
                      ),

                      Visibility(
                        visible: _moneysub1iiiquestionvaluesend == "YES"
                            ? true
                            : false,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 0,
                              horizontal:
                                  MediaQuery.of(context).size.height * 0.024),
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text("Amount Collected?",
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                        color: Colors.blue[800],
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.025)),
                                Container(
                                  margin: EdgeInsets.only(
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.012,
                                      right:
                                          MediaQuery.of(context).size.height *
                                              0.180),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                        MediaQuery.of(context).size.height *
                                            0.012),
                                    color: Colors.grey[200],
                                  ),
                                  alignment: Alignment.centerLeft,
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.018),
                                  height: SizeConfig.blockSizeVertical * 07,
                                  child: TextFormField(
                                    controller: AfterAdmissionamtController,
                                    autofocus: false,
                                    inputFormatters: [
                                      LengthLimitingTextInputFormatter(10),
                                      FilteringTextInputFormatter.allow(
                                          RegExp('[0-9]'))
                                    ],
                                    // controller: NWHAarogyamithracontactNo,
                                    keyboardType: TextInputType.number,
                                    decoration: new InputDecoration(
                                      border: InputBorder.none,
                                      hintText: "Enter Amount ",
                                      hintStyle: TextStyle(
                                          color: Colors.black26,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.025),
                                    ),
                                    style: TextStyle(
                                        color: Colors.black54,
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.025),
                                  ),
                                ),
                              ]),
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.012,
                            right: MediaQuery.of(context).size.height * 0.012),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              MediaQuery.of(context).size.height * 0.012),
                          color: Colors.blue[100],
                        ),
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.012),
                        height: SizeConfig.blockSizeVertical * 07,
                        // color: Colors.grey[200],
                        child: Text('Attachments :',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize:
                                  MediaQuery.of(context).size.height * 0.025,
                            )),
                      ),

                      Container(
                        margin: EdgeInsets.only(
                            top: 0,
                            bottom: 0,
                            left: MediaQuery.of(context).size.height * 0.009),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                                padding: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        0.006,
                                    bottom: 0,
                                    left: MediaQuery.of(context).size.height *
                                        0.009),
                                child: Text("i. On Bed Patient Photo.",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.024))),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                      margin: EdgeInsets.symmetric(
                                          vertical: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.012,
                                          horizontal: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.022),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.012),
                                        // color: Colors.grey[200],
                                        color: Colors.white60,
                                      ),
                                      alignment: Alignment.center,
                                      padding: const EdgeInsets.only(left: 0.0),
                                      height: SizeConfig.blockSizeVertical * 09,
                                      // child: FlatButton(
                                      //   color: Colors.white,
                                      //   onPressed: ()  {
                                      //     // getLocation();
                                      //     getImageFromCamera();
                                      //   },
                                      //   child: Image.asset(
                                      //       'assets/camera_icon_new.png'),
                                      // ),
                                      child: TextButton(
                                        onPressed: () {
                                          getImageFromCamera();
                                        },
                                        style: TextButton.styleFrom(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                                  0.02), // Removes extra space around the image
                                        ),
                                        child: Image.asset(
                                            'assets/camera_icon_new.png'),
                                      )),
                                  Visibility(
                                    visible: CameraphotoBase64 == null
                                        ? true
                                        : false,
                                    child: Text('Capture Image',
                                        textAlign: TextAlign.start,
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.025,
                                        )),
                                  ),
                                  Visibility(
                                    visible: CameraphotoBase64 == null
                                        ? false
                                        : true,
                                    child: Text('File Chosen  ',
                                        textAlign: TextAlign.start,
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.025,
                                        )),
                                  ),
                                  Visibility(
                                    visible: CameraphotoBase64 == null
                                        ? false
                                        : true,
                                    child: ClipOval(
                                      child: Container(
                                        padding: const EdgeInsets.all(2.2),
                                        color: Colors.green,
                                        child: Icon(Icons.check,
                                            color: Colors.white,
                                            size: MediaQuery.of(context)
                                                .size
                                                .height *
                                                0.020),
                                      ),
                                    ),
                                  ),
                                ]),
                            SizedBox(
                                height:
                                MediaQuery.of(context).size.height * 0.015),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    _showDeviceSelectionModal();
                                  },
                                  child: Stack(
                                    alignment: Alignment.topRight,
                                    children: [
                                      Container(
                                        margin: EdgeInsets.symmetric(
                                          vertical: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.012,
                                          horizontal: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.022,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                  .size
                                                  .height *
                                                  0.012),
                                          color: Colors.white,
                                        ),
                                        alignment: Alignment.center,
                                        height:
                                        SizeConfig.blockSizeVertical * 12,
                                        width:
                                        SizeConfig.blockSizeVertical * 12,
                                        child: Image.asset(
                                          'assets/fingerprint.jpg',
                                          fit: BoxFit.contain,
                                        ),
                                      ),

                                      // ✅ Green Tick overlay
                                      if (isCaptureSuccess)
                                        Positioned(
                                          top: 5,
                                          right: 5,
                                          child: ClipOval(
                                            child: Container(
                                              padding:
                                              const EdgeInsets.all(2.2),
                                              color: Colors.green,
                                              child: Icon(
                                                Icons.check,
                                                color: Colors.white,
                                                size: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                    0.020,
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                // GestureDetector(
                                //   onTap: () {
                                //     // onFaceScannerTap();
                                //   },
                                //   child: Container(
                                //     margin: EdgeInsets.symmetric(
                                //       vertical:
                                //           MediaQuery.of(context).size.height *
                                //               0.012,
                                //       horizontal:
                                //           MediaQuery.of(context).size.height *
                                //               0.022,
                                //     ),
                                //     decoration: BoxDecoration(
                                //       borderRadius: BorderRadius.circular(
                                //           MediaQuery.of(context).size.height *
                                //               0.012),
                                //       color: Colors.white,
                                //     ),
                                //     alignment: Alignment.center,
                                //     height: SizeConfig.blockSizeVertical * 9,
                                //     width: SizeConfig.blockSizeVertical * 9,
                                //     child: Image.asset(
                                //       'assets/face.jpg',
                                //       fit: BoxFit.contain,
                                //     ),
                                //   ),
                                // ),
                              ],
                            )
                          ],
                        ),
                      ),

                      Visibility(
                        visible: _moneysub1iquestionvaluesend == "YES" ||
                                _moneysub1iiquestionvaluesend == "YES" ||
                                _moneysub1iiiquestionvaluesend == "YES"
                            ? true
                            : false,
                        child: Container(
                          margin: EdgeInsets.only(
                              top: 0,
                              bottom: 0,
                              left: MediaQuery.of(context).size.height * 0.009),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                  padding: EdgeInsets.only(
                                      top: MediaQuery.of(context).size.height *
                                          0.006,
                                      bottom: 0,
                                      left: MediaQuery.of(context).size.height *
                                          0.009),
                                  child: Text("ii. Money Collected Attachment.",
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.024))),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                        margin: EdgeInsets.symmetric(
                                            vertical: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.012,
                                            horizontal: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.012),
                                          color: Colors.grey[200],
                                        ),
                                        alignment: Alignment.center,
                                        padding:
                                            const EdgeInsets.only(left: 0.0),
                                        height:
                                            SizeConfig.blockSizeVertical * 07,
                                        // child: FlatButton(
                                        //   color: Colors.white,
                                        //   onPressed: () {
                                        //     getImageFromGallery();
                                        //   },
                                        //   child: Image.asset(
                                        //       'assets/upload_icon.png'),
                                        // ),
                                        child: TextButton(
                                          onPressed: () {
                                            getImageFromGallery();
                                          },
                                          style: TextButton.styleFrom(
                                            backgroundColor: Colors.white,
                                            // padding: EdgeInsets.zero, // Optional: keeps image tight with no extra spacing
                                          ),
                                          child: Image.asset(
                                              'assets/upload_icon.png'),
                                        )),
                                    Visibility(
                                      visible: GalleryphotoBase64 == null
                                          ? true
                                          : false,
                                      child: Text('Choose File',
                                          textAlign: TextAlign.start,
                                          style: TextStyle(
                                            color: Colors.black54,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.025,
                                          )),
                                    ),
                                    Visibility(
                                      visible: GalleryphotoBase64 == null
                                          ? false
                                          : true,
                                      child: Text('File Chosen  ',
                                          textAlign: TextAlign.start,
                                          style: TextStyle(
                                            color: Colors.black54,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.025,
                                          )),
                                    ),
                                    Visibility(
                                      visible: GalleryphotoBase64 == null
                                          ? false
                                          : true,
                                      child: ClipOval(
                                        child: Container(
                                          padding: const EdgeInsets.all(2.2),
                                          color: Colors.green,
                                          child: Icon(Icons.check,
                                              color: Colors.white,
                                              size: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.020),
                                        ),
                                      ),
                                    ),
                                  ]),
                            ],
                          ),
                        ),
                      ),

                      Container(
                          margin: EdgeInsets.symmetric(
                              vertical:
                                  MediaQuery.of(context).size.height * 0.042,
                              horizontal:
                                  MediaQuery.of(context).size.height * 0.132),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                  MediaQuery.of(context).size.height * 0.012),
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
                          height: SizeConfig.blockSizeVertical * 07,
                          // child: FlatButton(
                          //   onPressed: () async {
                          //     validateentriesatsubmit();
                          //   },
                          //   child: Text("SUBMIT",
                          //       textAlign: TextAlign.center,
                          //       style: TextStyle(
                          //           color: Colors.white, fontSize: MediaQuery.of(context).size.height * 0.025)),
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
                                    MediaQuery.of(context).size.height * 0.025,
                              ),
                            ),
                          )),
                    ]),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Future getImageFromCamera() async {
    var imageo = await ImagePicker().pickImage(source: ImageSource.camera);
    if (imageo == null) return;
    var image = await FlutterImageCompress.compressAndGetFile(
      XFile(imageo.path).path,
      XFile(imageo.path).path + 'compressed.jpg',
      quality: 40,
    );
    if (image == null) return;
    setState(() {
      _compressedCFile = image;
    });

    if (_compressedCFile != null) {
      File file = File(_compressedCFile!.path);

      int sizeInBytes = file.lengthSync();
      double sizeInMb = sizeInBytes / (1024 * 1024);
      print('${sizeInMb} in compressed MB');

      if (sizeInMb > .3) {
        Fluttertoast.showToast(
            msg: "Image Size is Large", toastLength: Toast.LENGTH_LONG);
      } else {
        List<int> imageBytes = await image.readAsBytes();

        setState(() {
          CameraimageURI = XFile(image.path);
          // FinalDischargeLetterimageURI = File(CameraimageURI.path);

          CameraphotoBase64 = base64Encode(imageBytes);
          // FinalDischargeLettreFinalBase64 = CameraphotoBase64;
          print(CameraphotoBase64);
        });
      }
    } else {
      print('Compressed file is null.');
    }

    /* setState(() async {
      CameraimageURI = image;
      CameraImagefileName = image.path.split('/').last;
      print(CameraImagefileName);
      print(CameraimageURI);
      // below 3 lines for base 64
      // List<int> imageBytes = image.readAsBytesSync();

      List<int> imageBytes = await image.readAsBytes();
      CameraphotoBase64 = base64Encode(imageBytes);
      print(CameraphotoBase64);
    });*/

    getLocation();
  }

  Future getImageFromGallery() async {
    //Opens Android/iOS Photo Gallery and waits for user to select an image
    // var image = await ImagePicker.pickImage(source: ImageSource.gallery);

    var imageo = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (imageo == null) return;

    var image = await FlutterImageCompress.compressAndGetFile(
      XFile(imageo.path).path,
      XFile(imageo.path).path + 'compressed.jpg',
      quality: 40,
    );
    if (image == null) return;
    setState(() {
      _compressedCFileGel = image;
    });

    if (_compressedCFileGel != null) {
      File file = File(_compressedCFileGel!.path);

      int sizeInBytes = file.lengthSync();
      double sizeInMb = sizeInBytes / (1024 * 1024);
      print('${sizeInMb} in compressed MB');
      if (sizeInMb > .3) {
        Fluttertoast.showToast(
            msg: "Image Size is Large", toastLength: Toast.LENGTH_LONG);
      } else {
        List<int> imageBytes = await image.readAsBytes();

        setState(() {
          GalleryimageURI = XFile(image.path);
          // FinalDischargeLetterimageURI = File(GalleryimageURI.path);

          GalleryphotoBase64 = base64Encode(imageBytes);
          // FinalDischargeLettreFinalBase64 = GalleryphotoBase64;
          print(GalleryphotoBase64);
        });
      }
    } else {
      print('Compressed file is null.');
    }

    /* setState(() async{
      GalleryimageURI = image;
      GalleryImagefileName = image.path.split('/').last;
      GalleryImagefileNamewithoutpicker = GalleryImagefileName.substring(12, GalleryImagefileName.length);
      print(GalleryImagefileName);
      print(GalleryImagefileNamewithoutpicker);
      print(GalleryimageURI);
      print(GalleryimageResizedForBase64);
      // below 3 lines for base 64
      // List<int> imageBytes = image.readAsBytesSync();

      List<int> imageBytes = await image.readAsBytes();
      GalleryphotoBase64 = base64Encode(imageBytes);
      print(GalleryphotoBase64);
    });*/
  }

  getLocation() async {
    var location = new Location();
    location.onLocationChanged.listen((currentLocation) {
      if (currentLocation.latitude != null &&
          currentLocation.longitude != null) {
        print("currentLocation");
        print(currentLocation.latitude);
        print(currentLocation.longitude);
        setState(() {
          latLng =
              LatLng(currentLocation.latitude!, currentLocation.longitude!);
          currentlat = latLng!.latitude.toString();
          currentlang = latLng!.longitude.toString();
        });
      }
    });
  }

  void validateentriesatsubmit() {
    randomvalonBedVisitFileName = getRandomString(5);
    nameforonBedVisitFileName = "OnBed" +
        (_onBedPatientVisitDetailssub.caseId ?? '') +
        (randomvalonBedVisitFileName ?? '') +
        ".jpg";

    randomvalMoneyCollectedFileName = getRandomString(5);
    nameforMoneyCollectedFileName = "MoneyCollected" +
        (_onBedPatientVisitDetailssub.caseId ?? '') +
        (randomvalonBedVisitFileName ?? '') +
        ".jpg";

    connectivityservice.checkconnectivity().then((intenet) {
      if (intenet != null && intenet) {
        if (_10sub1iquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select if Treatment Provided',
              toastLength: Toast.LENGTH_LONG);
        } else if (_10sub1iiquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select if Food Provided',
              toastLength: Toast.LENGTH_LONG);
        } else if (_10sub1iiiquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select Facilites', toastLength: Toast.LENGTH_LONG);
        } else if (_moneysub1iquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select if Before Admission',
              toastLength: Toast.LENGTH_LONG);
        } else if (_moneysub1iquestionvaluesend == "YES" &&
            BeforeAdmissionamtController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Before Admission Amount',
              toastLength: Toast.LENGTH_LONG);
        } else if (_moneysub1iiquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select if Time of Admission',
              toastLength: Toast.LENGTH_LONG);
        } else if (_moneysub1iiquestionvaluesend == "YES" &&
            AtTimeAdmissionamtController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Time of Admission Amount',
              toastLength: Toast.LENGTH_LONG);
        } else if (_moneysub1iiiquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select if After Admission',
              toastLength: Toast.LENGTH_LONG);
        } else if (_moneysub1iiiquestionvaluesend == "YES" &&
            AfterAdmissionamtController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter After Admission Amount',
              toastLength: Toast.LENGTH_LONG);
        } else if (CameraphotoBase64 == null) {
          Fluttertoast.showToast(
              msg: 'Please Capture Bed Patient Photo',
              toastLength: Toast.LENGTH_LONG);
        } else if (ifselected == "Selected" && GalleryphotoBase64 == null) {
          Fluttertoast.showToast(
              msg: 'Please Select Amount Collected Attachment',
              toastLength: Toast.LENGTH_LONG);
        }
        else if (!isCaptureSuccess) {
          Fluttertoast.showToast(
              msg: 'Please capture the Biometric Authentication',
              toastLength: Toast.LENGTH_LONG);
        }
        else {
          // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
          connectivityservice.checkconnectivity().then((intenet) async {
            if (intenet != null && intenet) {
              progressDialog?.showMaterial(
                  title: "Submitting Data", message: "Please wait");

              // submitforOnBedPatient
              final OnBedPatientSubmitResponseList user =
              await apiService.submitforOnBedPatientBioCapture(
              // await apiService.submitforOnBedPatient(
                  _onBedPatientVisitDetailssub.caseId != null
                      ? _onBedPatientVisitDetailssub.caseId!
                      : "",
                  _onBedPatientVisitDetailssub.patientName != null
                      ? _onBedPatientVisitDetailssub.patientName!
                      : "",
                  _10sub1iquestionvaluesend ?? '',
                  _10sub1iiquestionvaluesend ?? '',
                  _10sub1iiiquestionvaluesend ?? '',
                  _moneysub1iquestionvaluesend ?? '',
                  _moneysub1iiquestionvaluesend ?? '',
                  _moneysub1iiiquestionvaluesend ?? '',
                  BeforeAdmissionamtController.text,
                  AtTimeAdmissionamtController.text,
                  AfterAdmissionamtController.text,
                  currentlat ?? '',
                  currentlang ?? '',
                  nameforonBedVisitFileName ?? '',
                  CameraphotoBase64 ?? '',
                  nameforMoneyCollectedFileName ?? '',
                  GalleryphotoBase64 ?? '',
                  encryptedPid ?? '',
                  biometricType ?? ''
              );

              print("user: ${user.toString()}");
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
                              NavigationHomeScreen("Bed"),
                        ),
                        (Route route) => false,
                      );
                    },
                  ),
                );

                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }
              else if (user.status != null) {
                progressDialog?.dismiss();

                if (user.authErrCode == "200") {
                //   if (true) {
                  final snackBar = SnackBar(
                    duration: const Duration(minutes: 5),
                    behavior: SnackBarBehavior.floating,
                    content: Text(
                      user.status!,
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.normal,
                        fontSize: MediaQuery
                            .of(context)
                            .size
                            .height * 0.024,
                      ),
                    ),
                    action: SnackBarAction(
                      label: "OK",
                      onPressed: () {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (BuildContext context) =>
                                NavigationHomeScreen("Bed"),
                          ),
                              (Route route) => false,
                        );
                      },
                    ),
                  );

                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                }
                else{
                  setState(() {
                    isCaptureSuccess=false;
                  });

                  Fluttertoast.showToast(
                      msg: user.status!,
                      toastLength: Toast.LENGTH_LONG);
                }

                /* progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(user.status));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
                Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                  builder: (BuildContext context) => NavigationHomeScreen("Main"),), (Route route) => false,);*/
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

  void _showDeviceSelectionModal() {
    final List<Map<String, String>> rdDevices = [
      {"name": "MFS110", "package": "com.mantra.mfs110.rdservice"},
      {"name": "AST300", "package": "com.acpl.registersdk_l1"},
      {"name": "FM220U L1", "package": "com.acpl.registersdk_l1"},
    ];

    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: rdDevices.map((device) {
            return ListTile(
              leading: Icon(Icons.usb),
              title: Text(device['name']!),
              onTap: () {
                Navigator.pop(context); // Close modal
                captureFingerprint(device['package']!); // Pass package name
              },
            );
          }).toList(),
        );
      },
    );
  }

  Future<void> captureFingerprint(String packageName) async {
    const platform = MethodChannel('aadhaar.fingerprint.channel');

    try {
      // Now this is raw XML, not JSON
      final String pidXml = await platform.invokeMethod('captureFingerprint', {
        'package': packageName,
      });




      // Extract error values directly from the XML string
      final String? errCode = _extractValueFromXml(pidXml, 'errCode');
      // print("errorCode: $errCode");
      final String? errInfo = _extractValueFromXml(pidXml, 'errInfo');
      // print("errInfo: $errInfo");

      if (errCode == '0') {
        // Success - encrypt the XML directly
        // await logJsonToFile(pidXml, "before_encyrption_aadhar_scanner");
        encryptedPid = await EncryptionHelper.encryptPidJson(pidXml);



        setState(() {
          isCaptureSuccess = true;
          biometricType = "F";
        });
        _showMessage('Success', 'Fingerprint captured.');
      } else {
        // Error - show errInfo from XML
        _showMessage('Capture Failed', errInfo ?? 'Unknown error');
        print("errInfo: $errInfo");
      }
    } on PlatformException catch (e) {
      _showMessage('Error', e.message ?? 'Unknown platform error');
    } catch (e) {
      _showMessage('Unexpected Error', "Unexpected Error");
    }
  }

  String? _extractValueFromXml(String xml, String attribute) {
    final unescapedXml = xml.replaceAll(r'\"', '"'); // unescape quotes
    final regex = RegExp('$attribute="(.*?)"');
    final match = regex.firstMatch(unescapedXml);
    return match?.group(1);
  }

  void _showMessage(String title, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(child: Text(message)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  Future<void> logJsonToFile(String jsonString,String fileName) async {
    try {
      // 1️⃣ पहले storage permission मांगें


      // 2️⃣ Downloads path (ज्यादातर डिवाइस पर ये होता है)
      final downloadsDir = Directory('/storage/emulated/0/Download');
      if (!await downloadsDir.exists()) {
        print('❌ Downloads folder not found');
        return;
      }

      // 3️⃣ JSON लिखें
      final filePath = '${downloadsDir.path}/${fileName}.json';
      final file = File(filePath);
      await file.writeAsString(jsonString);

      print('✅ JSON saved to Downloads: $filePath');
    } catch (e) {
      print('❌ Error writing log file: $e');
    }
  }
}
