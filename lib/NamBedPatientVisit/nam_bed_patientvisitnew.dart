import 'dart:convert';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';
import 'package:ysr_mithra/NamBedPatientVisit/nam_bed_patientvisitnew2nd.dart';
import 'package:ysr_mithra/models/onbed_patient_submit_response_list.dart';
import 'package:ysr_mithra/models/onbed_patient_visit_details_main.dart';
import 'package:ysr_mithra/models/onbed_patientdetails_list_main.dart';
import 'package:ysr_mithra/models/onbed_patients_detail_list_mainlatest.dart';
import 'package:ysr_mithra/models/onbedpatients_detailsmain.dart';
import 'package:ysr_mithra/screens/Navigation/navigation_home_screen.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';

import 'dart:async';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

// NetWork AarogyaMithra

class NamBedPatientVisitScreen extends StatefulWidget {
  @override
  _NamBedPatientVisitScreenState createState() =>
      _NamBedPatientVisitScreenState();
}

class _NamBedPatientVisitScreenState extends State<NamBedPatientVisitScreen> {
  APIService apiService = new APIService();
  CustomAlert customalert = new CustomAlert();
  ExceptionHandle excep = ExceptionHandle();
  ConnectivityService connectivityservice = new ConnectivityService();
  List<OnBedPatientVisitDetails> onBedPatientvisitdetails = [];
  OnBedPatientVisitDetails _onBedPatientVisitDetailssub = new OnBedPatientVisitDetails();
  final scaffoldKey = GlobalKey<ScaffoldState>();
  // OnBedPatientDetailsListMain onbedPtientListMain;
  // List<OnBedPatientDetailsList> onbedPtientList;


  int loadmoreval = 0;
  OnBedPatientDetailsListMain? onbedPtientListMainwithoutstatics;
   List<OnBedPatientDetailsList> getonbedpatientdetaillistwithoutstas = [];

  OnBedPatientDetailsListMainLatest onbedPtientListMain = new OnBedPatientDetailsListMainLatest();
  List<OnBedList> onbedPtientList = [];

  List<OnBedPatientDetailsList> onbedPtientListaftersearch = [];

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
  XFile? CameraimageResizedForBase64;
  String? CameraphotoBase64;
  String? CameraImagefileName;

  XFile? GalleryimageURI;
  XFile? GalleryimageResizedForBase64;
  String? GalleryphotoBase64;
  String? GalleryImagefileName;
  String? GalleryImagefileNamewithoutpicker;

  String? ErrorMessage;
  static LatLng? latLng;
  LocationData? currentLocation;
  String? currentlat ;
  String? currentlang ;

  String? onbedpatientcounr;
  String? onbedpatientupdated;
  String? onbedpatienttobeupdated;

  String? onbedpatienthospitalname;

  String bannerclicked = "";

  TextEditingController BeforeAdmissionamtController = TextEditingController();
  TextEditingController AtTimeAdmissionamtController = TextEditingController();
  TextEditingController AfterAdmissionamtController = TextEditingController();
  TextEditingController searchEditTextController = TextEditingController() ;
  @override
  void initState() {
    super.initState();
  }

  void _handle10sub1iquestionchanges(int? value) {
    setState(() {
      _10sub1iquestionvalue = value ?? -1 ;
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
      _10sub1iiquestionvalue = value ?? -1 ;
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
      _10sub1iiiquestionvalue = value ?? -1 ;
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
      _moneysub1iquestionvalue = value ?? -1 ;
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
      _moneysub1iiquestionvalue = value ?? -1 ;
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
      _moneysub1iiiquestionvalue = value ?? -1 ;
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


 /* void filterSearchResults(String query) {
    onbedPtientListaftersearch.clear();
    if (query.isNotEmpty) {
      for (int i = 0; i < onbedPtientList.length; i++) {
        getdetails = onbedPtientList[i];
        // if (displayfinallist.hospName.toLowerCase().contains(query.toLowerCase())   || displayfinallist.specialityName.toLowerCase().contains(query.toLowerCase())   ) {

        if (getdetails.patientName.toLowerCase().contains(query.toLowerCase())   ) {
          setState(() {
            onbedPtientListaftersearch.add(onbedPtientList[i]);
            int i1 = onbedPtientListaftersearch.length;
            int i2 = onbedPtientListaftersearch.length;
          });
        }
      }
    } else {
      for (int i = 0; i < onbedPtientList.length; i++) {
        setState(() {
          onbedPtientListaftersearch.add(onbedPtientList[i]);
        });
      }
    }
  }*/

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    onbedPtientListMain = new OnBedPatientDetailsListMainLatest();
    onbedPtientMain = new OnBedPatientDetailsMain();

    onbedPtientListMainwithoutstatics = new OnBedPatientDetailsListMain();


    print(GalleryphotoBase64);

    setState(() {
      if(_moneysub1iquestionvaluesend == "YES" || _moneysub1iiquestionvaluesend == "YES"  || _moneysub1iiiquestionvaluesend == "YES" )
      {
        ifselected = "Selected";
      }else{
        ifselected = "Not";
      }
    });




    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);
    return Scaffold(
        key: scaffoldKey,
        backgroundColor: Colors.grey.shade300,
        resizeToAvoidBottomInset: false,
        appBar: AppBar(title: Text("On Bed Patient"), centerTitle: true,
            // leading: Icon(Icons.menu),
            // backgroundColor: Colors.redAccent,

            actions: <Widget>[
              IconButton(
                  icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
            ]),
        body:



        Material(

            child: FutureBuilder<dynamic>(
              future: apiService.getOnBedPatientVistMainDetails(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {

                  try {

                      if (snapshot.data.toBeUpdate != null ) {

                       // if (snapshot.data.OnBedPatient.isEmpty) {

                      onbedPtientMain = snapshot.data;
                      onbedpatientcounr = onbedPtientMain!.onBedPatient;
                      onbedpatientupdated = onbedPtientMain!.updated;
                      onbedpatienttobeupdated = onbedPtientMain!.toBeUpdate;
                      onbedpatienthospitalname = onbedPtientMain!.hospName;

                     /* onbedPtientListMain = snapshot.data;
                      onbedPtientList = onbedPtientListMain.onBedList;*/

                      /*  onbedPtientListMain = snapshot.data;
                  onbedPtientList = onbedPtientListMain.getonbedpatientdetaillist;*/
                    }
                  } catch (_) {

                    if (snapshot.data.message != null) {
                      ErrorMessage = snapshot.data.message;
                      Fluttertoast.showToast(msg: ErrorMessage ?? '', toastLength: Toast.LENGTH_LONG);

                      /*
                       final snackBar = SnackBar(content: Text(excep.message));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                  */
                      return Container();
                    } else {
                      customalert.showError(context);
                      return Container();
                    }
                  }

                  onbedPtientMain = snapshot.data;
                  onbedpatientcounr = onbedPtientMain!.onBedPatient;
                  onbedpatientupdated = onbedPtientMain!.updated;
                  onbedpatienttobeupdated = onbedPtientMain!.toBeUpdate;
                  onbedpatienthospitalname = onbedPtientMain!.hospName;

                 /* onbedPtientListMain = snapshot.data;
                  onbedPtientList = onbedPtientListMain.onBedList;*/

                  /* onbedPtientListMain = snapshot.data;
              onbedPtientList = onbedPtientListMain.getonbedpatientdetaillist;*/




                  return Container(
                    color: Colors.white,
                    child: ListView(
                      children: <Widget>[
                        Container(),



                          Padding(
                      padding: new EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.0,
                          right: MediaQuery.of(context).size.height * 0.0,
                          bottom: MediaQuery.of(context).size.height * 0.0),
                      child: new Image.asset(
                        "assets/onbedpatientbanner.png",
                        fit: BoxFit
                            .fill, // I thought this would fill up my Container but it doesn't
                      ),
                    ),













                        Container(

                          padding: EdgeInsets.zero,
                          color: Colors.grey[300],
                          child: Card(
                            color: Colors.grey[300],
                            // color: Colors.blueGrey[50],
                            // color:    [Colors.green[400], Colors.green[300]],
                            child:
                            Container(
                              // color: Colors.white,

                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  gradient: LinearGradient(
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                      stops: [0.5, 0.9],
                                      colors: [Colors.white, Colors.white])),
                              margin:EdgeInsets.only(
                                  left: MediaQuery.of(context).size.height * 0.00,
                                  right: MediaQuery.of(context).size.height * 0.00,
                                  bottom: MediaQuery.of(context).size.height * 0.005,
                                  top: MediaQuery.of(context).size.height * 0.00),
                              padding: EdgeInsets.only(
                                  left: MediaQuery.of(context).size.height * 0.005,
                                  right: MediaQuery.of(context).size.height * 0.005,
                                  bottom: MediaQuery.of(context).size.height * 0.005,
                                  top: MediaQuery.of(context).size.height * 0.005),
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[



                                    Container(
                                      // color: Colors.red,
                                      // height: MediaQuery.of(context).size.height * 0.125,
                                      padding: EdgeInsets.only(
                                          left: MediaQuery.of(context).size.height * 0.00,
                                          right: MediaQuery.of(context).size.height * 0.020,
                                          top: MediaQuery.of(context).size.height * 0.00,
                                          bottom: MediaQuery.of(context).size.height * 0.00),

                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: <Widget>[




                                          Expanded(
                                            flex: 2,
                                            child:



                                            ClipRRect(
                                                borderRadius: BorderRadius.circular(130.0),
                                                child: new Image.asset(
                                                    'assets/Hospital.png',
                                                    fit: BoxFit.fill)),


                                          ),



                                          SizedBox(
                                              width: MediaQuery.of(context).size.height *
                                                  0.010),


                                          Expanded(
                                            flex: 9,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: <Widget>[
                                                Text(
                                                  "Hospital Name",
                                                  style: TextStyle(
                                                      color: Colors.black54,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                          0.024),
                                                ),

                                                Text(
                                                  onbedpatienthospitalname != null ? "${onbedpatienthospitalname}" : " NA",
                                                  style: TextStyle(
                                                      color: Color(0xff025877),

                                                      fontWeight: FontWeight.bold,
                                                      fontSize: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                          0.030),
                                                ),


                                              ],
                                            ),
                                          ),

                                          // SizedBox(width: MediaQuery.of(context).size.height * 0.040),




                                        ],
                                      ),
                                    ),






                                  ]),
                            ),
                          ),



                        ),














                        GestureDetector(
                          onTap: () async {
                            // print("asdasd");
                            setState(() {
                              bannerclicked = "clicked";
                              progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                              DoAPICallForFullOnBedPatientDetailsList();
                            });

                            // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                          },
                          child:
                          Container(
                          margin: EdgeInsets.only( bottom: MediaQuery.of(context).size.height * 0.012,
                            left: MediaQuery.of(context).size.height * 0.002,
                            right:MediaQuery.of(context).size.height * 0.002 ,

                          ),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.015),
                              gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  stops: [
                                    0.5,
                                    0.9
                                  ],
                                  colors: [
                                    Colors.yellow[400]!,
                                    Colors.yellow[300]!
                                  ])),
                          child:
                            Container(
                            padding:  EdgeInsets.only(
                                left: MediaQuery.of(context).size.height * 0.015,
                                top : MediaQuery.of(context).size.height * 0.015,
                                right: MediaQuery.of(context).size.height * 0.015,
                                bottom:  MediaQuery.of(context).size.height * 0.0),
                            height: SizeConfig.blockSizeVertical * 20,
                            // flex: 3,
                            child: Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceAround,
                              children: <Widget>[




















                                Expanded(
                                  flex: 1,
                                  child: Container(
                                    // padding: const EdgeInsets.only(left: 10),
                                    // height: 150,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                      MainAxisAlignment.end,
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: <Widget>[














                                        Expanded(
                                          flex: 1,
                                          child: Container(
                                            // padding: EdgeInsets.only(top: 0),
                                              child: Text("On Bed Patient",
                                                  style: TextStyle(
                                                      color: Colors.black45,
                                                      fontSize: MediaQuery.of(context).size.height * 0.026))),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Container(
                                            // padding: EdgeInsets.only(top: 0),
                                              child: Text("Updated",
                                                  style: TextStyle(
                                                      color: Colors.green,
                                                      fontSize: MediaQuery.of(context).size.height * 0.026))),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Container(
                                            // padding: EdgeInsets.only(bottom: 0),
                                              child: Text("To be Updated",
                                                  style: TextStyle(
                                                      color: Colors.red,
                                                      fontSize: MediaQuery.of(context).size.height * 0.026))),
                                        ),

                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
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
                                          onbedpatientcounr != null
                                                    ? ":     ${onbedpatientcounr}"
                                                    : ":     NA",
                                                style: TextStyle(
                                                    color: Colors.black45,
                                                    fontSize: MediaQuery.of(context).size.height * 0.022),
                                                overflow:
                                                TextOverflow.ellipsis,
                                              )),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Container(
                                            // alignment: Alignment.centerLeft,
                                            // padding: EdgeInsets.only(bottom: 0),
                                              child: Text(
                                                  onbedpatientupdated != null
                                                      ? ":     ${onbedpatientupdated}"
                                                      : ":     NA",
                                                  overflow: TextOverflow
                                                      .ellipsis,
                                                  style: TextStyle(
                                                      color: Colors.green,
                                                      fontSize: MediaQuery.of(context).size.height * 0.022))),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Container(
                                            // padding: EdgeInsets.only(bottom: 0),
                                              child: Text(
                                                  onbedpatienttobeupdated != null
                                                      ? ":     ${onbedpatienttobeupdated}"
                                                      : ":     NA",
                                                  overflow: TextOverflow
                                                      .ellipsis,
                                                  style: TextStyle(
                                                      color:
                                                      Colors.red,
                                                      fontSize: MediaQuery.of(context).size.height * 0.022))),
                                        ),

                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ),
                        ),






                      /*  Visibility(
                          visible: onBedPatientvisitdetails == null ||
                              onBedPatientvisitdetails.length == 0
                              ? false : true,
                          child:
                    Center(child: CircularProgressIndicator())
                        ),*/







                       /* Visibility(
                          visible:
                          onbedPtientList.length > 0 &&  onBedPatientvisitdetails.length == 0
                              ? true : false,
                          child:                      // For Search
                        Container(
                          padding:  EdgeInsets.symmetric(horizontal:  MediaQuery.of(context).size.height * 0.007, vertical: 0.0),
                          child: Card(
                            child: Container(
                              child: TextFormField(
                                autofocus: false,
                                controller: searchEditTextController,
                                inputFormatters:[LengthLimitingTextInputFormatter(15), FilteringTextInputFormatter.allow(RegExp('[a-zA-Z0-9]'))],
                                keyboardType: TextInputType.text,
                                onChanged: (value) {
                                  print('First text field: $value');
                                   filterSearchResults(value);

                                  *//*setState(() {

                                    // filterSearchResults(value);
                                  });*//*
                                },
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(MediaQuery.of(context).size.height * 0.007)),
                                    borderSide: BorderSide(color: Colors.grey),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(Radius.circular(MediaQuery.of(context).size.height * 0.007)),
                                      borderSide: BorderSide(color: Colors.grey)),
                                  contentPadding: EdgeInsets.symmetric(
                                      horizontal:  MediaQuery.of(context).size.height * 0.022, vertical:  MediaQuery.of(context).size.height * 0.016),
                                  hintText: "Search",
                                  // border: InputBorder.none,
                                  prefixIcon: IconButton(
                                      onPressed: () {}, icon: Icon(Icons.search)),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ),*/





                       /* Visibility(
                          visible: onBedPatientvisitdetails == null ||
                              onBedPatientvisitdetails.length == 0
                              ? true : false,
                          child: Container(
                            color: Colors.white,
                            child: Card(
                              elevation: 0.0,
                              color: Colors.blueGrey[50],
                              child: Container(
                                child: Column(
                                  children: <Widget>[
                                    ListView.builder(
                                      physics: ScrollPhysics(),
                                      // physics: const AlwaysScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: onbedPtientListaftersearch.length,
                                      itemBuilder: (BuildContext context, int index) {
                                        OnBedList getdetails = onbedPtientListaftersearch[index];

                                        return Container(
                                          height:SizeConfig.blockSizeVertical * 21,
                                          padding: EdgeInsets.symmetric(
                                              horizontal: MediaQuery.of(context).size.height * 0.00,
                                              vertical: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                                  0.00),
                                          color: Colors.white,
                                          child: GestureDetector(
                                            onTap: () {
                                              DoAPICallForOnBedPatientDetails(
                                                  onbedPtientListaftersearch[index].caseId);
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
                                                      padding:
                                                      EdgeInsets.only(
                                                          left: MediaQuery.of(context).size.height * 0.024),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                        children: [
                                                          Align(
                                                              alignment: Alignment
                                                                  .centerLeft,
                                                              child: Icon(Icons
                                                                  .credit_card_outlined)),
                                                          Container(
                                                              margin:
                                                              EdgeInsets
                                                                  .only(
                                                                  left: MediaQuery.of(context).size.height * 0.012),
                                                              child: Text(
                                                                getdetails.cardNo !=
                                                                    null
                                                                    ? getdetails
                                                                    .cardNo
                                                                    : 'Card Number',
                                                                style: TextStyle(
                                                                    fontSize: MediaQuery.of(context).size.height * 0.025),
                                                              ))
                                                        ],
                                                      ),
                                                    ),
                                                  ),

                                                  Expanded(
                                                    flex: 5,
                                                    child: Container(
                                                      margin: EdgeInsets.all(0),
                                                      decoration: BoxDecoration(
                                                        // borderRadius: BorderRadius.circular(10),
                                                          gradient: LinearGradient(
                                                              begin: Alignment
                                                                  .centerLeft,
                                                              end: Alignment
                                                                  .centerRight,
                                                              stops: [
                                                                0.5,
                                                                0.9
                                                              ],
                                                              colors: [
                                                                Colors.white70,
                                                                Colors.white70
                                                              ])),
                                                      child:

                                                    *//*Expanded(
                                                  // flex: 3,
                                                  child:*//*

                                                      Row(
                                                        mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceAround,
                                                        children: <Widget>[
                                                          Expanded(
                                                            flex: 1,
                                                            child: Padding(
                                                              padding:
                                                              EdgeInsets
                                                                  .only(
                                                                  left: MediaQuery.of(context).size.height * 0.012,
                                                                  top: MediaQuery.of(context).size.height * 0.012),
                                                              child: Column(
                                                                crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                                children: <Widget>[
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Container(
                                                                        child: Text(
                                                                            "Name",
                                                                            style: TextStyle(
                                                                                color:
                                                                                Colors.black,
                                                                                fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                                  ),
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Container(
                                                                        child: Text(
                                                                            "Case No",
                                                                            style: TextStyle(
                                                                                color:
                                                                                Colors.black,
                                                                                fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                                  ),
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Container(
                                                                        child: Text(
                                                                            "Gender",
                                                                            style: TextStyle(
                                                                                color:
                                                                                Colors.black,
                                                                                fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                                  ),
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Container(
                                                                        child: Text(
                                                                            "Age",
                                                                            style: TextStyle(
                                                                                color:
                                                                                Colors.black,
                                                                                fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 2,
                                                            child: Padding(
                                                              padding:
                                                              EdgeInsets.only(
                                                                  top: MediaQuery.of(context).size.height * 0.012),
                                                              child: Column(
                                                                crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                                children: <Widget>[
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Container(
                                                                        child: Text(
                                                                          getdetails.patientName !=
                                                                              null
                                                                              ? ":  ${getdetails.patientName}"
                                                                              : ": Name",
                                                                          style: TextStyle(
                                                                              color: Colors
                                                                                  .black54,
                                                                              fontSize:
                                                                              MediaQuery.of(context).size.height * 0.022),
                                                                          overflow:
                                                                          TextOverflow
                                                                              .ellipsis,
                                                                        )),
                                                                  ),
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Container(
                                                                        child: Text(
                                                                            getdetails.caseId !=
                                                                                null
                                                                                ? ":  ${getdetails.caseId}"
                                                                                : ": Case No",
                                                                            style: TextStyle(
                                                                                color:
                                                                                Colors.black54,
                                                                                fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                                  ),
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Container(
                                                                        child: Text(
                                                                            getdetails.gender !=
                                                                                null
                                                                                ? ":  ${getdetails.gender}"
                                                                                : ": Gender",
                                                                            style: TextStyle(
                                                                                color:
                                                                                Colors.black54,
                                                                                fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                                  ),
                                                                  Expanded(
                                                                    flex: 1,
                                                                    child: Container(
                                                                        child: Text(
                                                                            getdetails.age !=
                                                                                null
                                                                                ? ":  ${getdetails.age}"
                                                                                : ": Last Updated",
                                                                            style: TextStyle(
                                                                                color: Colors
                                                                                    .black54,
                                                                                fontSize:
                                                                                MediaQuery.of(context).size.height * 0.022),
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

                                                  // ),
                                                ],

                                                // ),
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),

                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),*/

                        // for other containers

                        Visibility(
                          visible: onBedPatientvisitdetails == null ||
                              onBedPatientvisitdetails.length > 0
                              ? true
                              : false,
                          child: Container(
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[



                                  Container(
                                    margin: EdgeInsets.all(MediaQuery.of(context).size.height * 0.012),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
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
                                      padding:  EdgeInsets.only(
                                          left: MediaQuery.of(context).size.height * 0.012, right: 0, top: MediaQuery.of(context).size.height * 0.012, bottom: 0),
                                      height: SizeConfig.blockSizeVertical * 27,
                                      // flex: 3,
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                        children: <Widget>[
                                          Expanded(
                                            flex: 1,
                                            child: Container(
                                              // padding: const EdgeInsets.only(left: 10),
                                              // height: 150,
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment:
                                                MainAxisAlignment.end,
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
                                                                fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Container(
                                                      // padding: EdgeInsets.only(top: 0),
                                                        child: Text("Patient Name",
                                                            style: TextStyle(
                                                                color: Colors.white,
                                                                fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Container(
                                                      // padding: EdgeInsets.only(bottom: 0),
                                                        child: Text("Case Status",
                                                            style: TextStyle(
                                                                color: Colors.white,
                                                                fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Container(
                                                      // padding: EdgeInsets.only(bottom: 0),
                                                        child: Text("Gender",
                                                            style: TextStyle(
                                                                color: Colors.white,
                                                                fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Container(
                                                      // padding: EdgeInsets.only(bottom: 0),
                                                        child: Text("Age",
                                                            style: TextStyle(
                                                                color: Colors.white,
                                                                fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Container(
                                                      // padding: EdgeInsets.only(bottom: 0),
                                                        child: Text(
                                                            "Admission Date",
                                                            style: TextStyle(
                                                                color: Colors.white,
                                                                fontSize: MediaQuery.of(context).size.height * 0.022))),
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
                                                          _onBedPatientVisitDetailssub
                                                              .caseId !=
                                                              null
                                                              ? ":  ${_onBedPatientVisitDetailssub.caseId}"
                                                              : ":  Case No",
                                                          style: TextStyle(
                                                              color: Colors.black,
                                                              fontSize: MediaQuery.of(context).size.height * 0.022),
                                                          overflow:
                                                          TextOverflow.ellipsis,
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
                                                            overflow: TextOverflow
                                                                .ellipsis,
                                                            style: TextStyle(
                                                                color: Colors.black,
                                                                fontSize: MediaQuery.of(context).size.height * 0.022))),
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
                                                            overflow: TextOverflow
                                                                .ellipsis,
                                                            style: TextStyle(
                                                                color:
                                                                Colors.black87,
                                                                fontSize: MediaQuery.of(context).size.height * 0.022))),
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
                                                                color:
                                                                Colors.black87,
                                                                fontSize: MediaQuery.of(context).size.height * 0.022),
                                                            overflow: TextOverflow
                                                                .ellipsis)),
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
                                                                color:
                                                                Colors.black87,
                                                                fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                  ),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Container(
                                                      // padding: EdgeInsets.only(bottom: 0),
                                                        child: Text(
                                                            _onBedPatientVisitDetailssub
                                                                .admissionDate !=
                                                                null
                                                                ? ":  ${_onBedPatientVisitDetailssub.admissionDate}"
                                                                : ":  Admission Date",
                                                            style: TextStyle(
                                                                color:
                                                                Colors.black87,
                                                                fontSize: MediaQuery.of(context).size.height * 0.022),
                                                            overflow: TextOverflow
                                                                .ellipsis)),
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
                                    margin:
                                    EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.012, right: MediaQuery.of(context).size.height * 0.012),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                      color: Colors.blue[100],
                                    ),
                                    alignment: Alignment.centerLeft,
                                    padding:  EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.018),
                                    height: SizeConfig.blockSizeVertical * 07,
                                    // color: Colors.grey[200],
                                    child: Text('Patient Satisfied With :',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: MediaQuery.of(context).size.height * 0.025,
                                        )),
                                  ),

                                  //question 10 sub1 i
                                  Container(
                                    margin:
                                    EdgeInsets.only(top: 0, bottom: 0, left: MediaQuery.of(context).size.height * 0.009),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Container(
                                            padding: EdgeInsets.only(
                                                top:  MediaQuery.of(context).size.height * 0.006, bottom: 0, left: MediaQuery.of(context).size.height * 0.009),
                                            child: Text("i. Treatment Provided.",
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: MediaQuery.of(context).size.height * 0.024))),
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                          children: <Widget>[
                                            Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                                children: <Widget>[
                                                  new Radio(
                                                    value: 0,
                                                    groupValue:
                                                    _10sub1iquestionvalue,
                                                    onChanged:
                                                    _handle10sub1iquestionchanges,
                                                  ),
                                                  new Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                                      color: _10sub1iquestionvalue ==
                                                          -1 ||
                                                          _10sub1iquestionvalue ==
                                                              1
                                                          ? Colors.white
                                                          : Colors.green,
                                                      boxShadow: [
                                                        BoxShadow(spreadRadius: 1),
                                                      ],
                                                    ),
                                                    //     width: MediaQuery.of(context).size.height * 0.070,
                                                    padding: EdgeInsets.all( MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.006),
                                                    child: Row(
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                        mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                        children: <Widget>[
                                                          Container(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                vertical:  MediaQuery.of(context)
                                                                    .size
                                                                    .height *
                                                                    0.003,
                                                                horizontal:  MediaQuery.of(context)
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
                                                                  MediaQuery.of(context).size.height * 0.022,
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                                  color: Colors
                                                                      .black)
                                                                  : new TextStyle(
                                                                  fontSize:
                                                                  MediaQuery.of(context).size.height * 0.022,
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
                                                    value: 1,
                                                    groupValue:
                                                    _10sub1iquestionvalue,
                                                    onChanged:
                                                    _handle10sub1iquestionchanges,
                                                  ),
                                                  new Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                                      color: _10sub1iquestionvalue ==
                                                          -1 ||
                                                          _10sub1iquestionvalue ==
                                                              0
                                                          ? Colors.white
                                                          : Colors.red,
                                                      boxShadow: [
                                                        BoxShadow(spreadRadius: 1),
                                                      ],
                                                    ),
                                                    //    width: MediaQuery.of(context).size.height * 0.06,
                                                    padding: EdgeInsets.all( MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.006),
                                                    child: Row(
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                        mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                        children: <Widget>[
                                                          Container(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                vertical:  MediaQuery.of(context)
                                                                    .size
                                                                    .height *
                                                                    0.003,
                                                                horizontal:  MediaQuery.of(context)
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
                                                                  MediaQuery.of(context).size.height * 0.022,
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                                  color: Colors
                                                                      .black)
                                                                  : new TextStyle(
                                                                  fontSize:
                                                                  MediaQuery.of(context).size.height * 0.022,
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
                                        )
                                      ],
                                    ),
                                  ),

                                  //question 10 sub1 ii
                                  Container(
                                    margin:
                                    EdgeInsets.only(top: 0, bottom: 0, left: MediaQuery.of(context).size.height * 0.009),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Container(
                                            padding: EdgeInsets.only(
                                                top:  MediaQuery.of(context).size.height * 0.006, bottom: 0, left: MediaQuery.of(context).size.height * 0.009),
                                            child: Text("ii. Food Provided.",
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: MediaQuery.of(context).size.height * 0.024))),
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                          children: <Widget>[
                                            Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                                children: <Widget>[
                                                  new Radio(
                                                    value: 0,
                                                    groupValue:
                                                    _10sub1iiquestionvalue,
                                                    onChanged:
                                                    _handle10sub1iiquestionchanges,
                                                  ),
                                                  new Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                                      color: _10sub1iiquestionvalue ==
                                                          -1 ||
                                                          _10sub1iiquestionvalue ==
                                                              1
                                                          ? Colors.white
                                                          : Colors.green,
                                                      boxShadow: [
                                                        BoxShadow(spreadRadius: 1),
                                                      ],
                                                    ),
                                                    //     width: MediaQuery.of(context).size.height * 0.070,
                                                    padding: EdgeInsets.all( MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.006),
                                                    child: Row(
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                        mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                        children: <Widget>[
                                                          Container(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                vertical:  MediaQuery.of(context)
                                                                    .size
                                                                    .height *
                                                                    0.003,
                                                                horizontal:  MediaQuery.of(context)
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
                                                                  MediaQuery.of(context).size.height * 0.022,
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                                  color: Colors
                                                                      .black)
                                                                  : new TextStyle(
                                                                  fontSize:
                                                                  MediaQuery.of(context).size.height * 0.022,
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
                                                    value: 1,
                                                    groupValue:
                                                    _10sub1iiquestionvalue,
                                                    onChanged:
                                                    _handle10sub1iiquestionchanges,
                                                  ),
                                                  new Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                                      color: _10sub1iiquestionvalue ==
                                                          -1 ||
                                                          _10sub1iiquestionvalue ==
                                                              0
                                                          ? Colors.white
                                                          : Colors.red,
                                                      boxShadow: [
                                                        BoxShadow(spreadRadius: 1),
                                                      ],
                                                    ),
                                                    //    width: MediaQuery.of(context).size.height * 0.06,
                                                    padding: EdgeInsets.all( MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.006),
                                                    child: Row(
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                        mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                        children: <Widget>[
                                                          Container(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                vertical:  MediaQuery.of(context)
                                                                    .size
                                                                    .height *
                                                                    0.003,
                                                                horizontal:  MediaQuery.of(context)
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
                                                                  MediaQuery.of(context).size.height * 0.022,
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                                  color: Colors
                                                                      .black)
                                                                  : new TextStyle(
                                                                  fontSize:
                                                                  MediaQuery.of(context).size.height * 0.022,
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
                                        )
                                      ],
                                    ),
                                  ),

                                  //question 10 sub1 iii
                                  Container(
                                    margin:
                                    EdgeInsets.only(top: 0, bottom: 0, left: MediaQuery.of(context).size.height * 0.009),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Container(
                                            padding: EdgeInsets.only(
                                                top:  MediaQuery.of(context).size.height * 0.006, bottom: 0, left: MediaQuery.of(context).size.height * 0.009),
                                            child: Text(
                                                "iii. Facilities (Linen, Bathrooms, Cleaning).",
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: MediaQuery.of(context).size.height * 0.024))),
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                          children: <Widget>[
                                            Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                                children: <Widget>[
                                                  new Radio(
                                                    value: 0,
                                                    groupValue:
                                                    _10sub1iiiquestionvalue,
                                                    onChanged:
                                                    _handle10sub1iiiquestionchanges,
                                                  ),
                                                  new Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                                      color: _10sub1iiiquestionvalue ==
                                                          -1 ||
                                                          _10sub1iiiquestionvalue ==
                                                              1
                                                          ? Colors.white
                                                          : Colors.green,
                                                      boxShadow: [
                                                        BoxShadow(spreadRadius: 1),
                                                      ],
                                                    ),
                                                    //     width: MediaQuery.of(context).size.height * 0.070,
                                                    padding: EdgeInsets.all( MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.006),
                                                    child: Row(
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                        mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                        children: <Widget>[
                                                          Container(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                vertical:  MediaQuery.of(context)
                                                                    .size
                                                                    .height *
                                                                    0.003,
                                                                horizontal:  MediaQuery.of(context)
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
                                                                  MediaQuery.of(context).size.height * 0.022,
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                                  color: Colors
                                                                      .black)
                                                                  : new TextStyle(
                                                                  fontSize:
                                                                  MediaQuery.of(context).size.height * 0.022,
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
                                                    value: 1,
                                                    groupValue:
                                                    _10sub1iiiquestionvalue,
                                                    onChanged:
                                                    _handle10sub1iiiquestionchanges,
                                                  ),
                                                  new Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                                      color: _10sub1iiiquestionvalue ==
                                                          -1 ||
                                                          _10sub1iiiquestionvalue ==
                                                              0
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
                                                        CrossAxisAlignment
                                                            .start,
                                                        mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                        children: <Widget>[
                                                          Container(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                vertical:  MediaQuery.of(context)
                                                                    .size
                                                                    .height *
                                                                    0.003,
                                                                horizontal:  MediaQuery.of(context)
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
                                                                  MediaQuery.of(context).size.height * 0.022,
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                                  color: Colors
                                                                      .black)
                                                                  : new TextStyle(
                                                                  fontSize:
                                                                  MediaQuery.of(context).size.height * 0.022,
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
                                        )
                                      ],
                                    ),
                                  ),

                                  //question 10 sub 1
                                  Container(
                                    margin:
                                    EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.012, right: MediaQuery.of(context).size.height * 0.012),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                      color: Colors.blue[100],
                                    ),
                                    alignment: Alignment.centerLeft,
                                    padding:  EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.018),
                                    height: SizeConfig.blockSizeVertical * 07,
                                    // color: Colors.grey[200],
                                    child: Text('Money Collected from Patient :',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: MediaQuery.of(context).size.height * 0.025,
                                        )),
                                  ),

                                  //question 10 sub1 i
                                  Container(
                                    margin:
                                    EdgeInsets.only(top: 0, bottom: 0, left: MediaQuery.of(context).size.height * 0.009),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Container(
                                            padding: EdgeInsets.only(
                                                top:  MediaQuery.of(context).size.height * 0.006, bottom: 0, left: MediaQuery.of(context).size.height * 0.009),
                                            child: Text("i. Before Admission.",
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: MediaQuery.of(context).size.height * 0.024))),
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                          children: <Widget>[
                                            Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                                children: <Widget>[
                                                  new Radio(
                                                    value: 0,
                                                    groupValue:
                                                    _moneysub1iquestionvalue,
                                                    onChanged:
                                                    _handlemoneysub1iquestionchanges,
                                                  ),
                                                  new Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                                      color: _moneysub1iquestionvalue ==
                                                          -1 ||
                                                          _moneysub1iquestionvalue ==
                                                              1
                                                          ? Colors.white
                                                          : Colors.green,
                                                      boxShadow: [
                                                        BoxShadow(spreadRadius: 1),
                                                      ],
                                                    ),
                                                    //     width: MediaQuery.of(context).size.height * 0.070,
                                                    padding: EdgeInsets.all( MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.006),
                                                    child: Row(
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                        mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                        children: <Widget>[
                                                          Container(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                vertical:  MediaQuery.of(context)
                                                                    .size
                                                                    .height *
                                                                    0.003,
                                                                horizontal:  MediaQuery.of(context)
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
                                                                  MediaQuery.of(context).size.height * 0.022,
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                                  color: Colors
                                                                      .black)
                                                                  : new TextStyle(
                                                                  fontSize:
                                                                  MediaQuery.of(context).size.height * 0.022,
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
                                                    value: 1,
                                                    groupValue:
                                                    _moneysub1iquestionvalue,
                                                    onChanged:
                                                    _handlemoneysub1iquestionchanges,
                                                  ),
                                                  new Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                                      color: _moneysub1iquestionvalue ==
                                                          -1 ||
                                                          _moneysub1iquestionvalue ==
                                                              0
                                                          ? Colors.white
                                                          : Colors.red,
                                                      boxShadow: [
                                                        BoxShadow(spreadRadius: 1),
                                                      ],
                                                    ),
                                                    //    width: MediaQuery.of(context).size.height * 0.06,
                                                    padding: EdgeInsets.all( MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.006),
                                                    child: Row(
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                        mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                        children: <Widget>[
                                                          Container(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                vertical: MediaQuery.of(context)
                                                                    .size
                                                                    .height *
                                                                    0.003,
                                                                horizontal:  MediaQuery.of(context)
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
                                                                  MediaQuery.of(context).size.height * 0.022,
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                                  color: Colors
                                                                      .black)
                                                                  : new TextStyle(
                                                                  fontSize:
                                                                  MediaQuery.of(context).size.height * 0.022,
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
                                        )
                                      ],
                                    ),
                                  ),

                                  Visibility(
                                    visible: _moneysub1iquestionvaluesend == "YES"
                                        ? true
                                        : false,
                                    child: Container(
                                      padding:  EdgeInsets.symmetric(
                                          vertical: 0, horizontal: MediaQuery.of(context)
                                          .size
                                          .height *
                                          0.024),
                                      child: Column(
                                          mainAxisAlignment:
                                          MainAxisAlignment.start,
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Text("Amount Collected?",
                                                textAlign: TextAlign.start,
                                                style: TextStyle(
                                                    color: Colors.blue[800],
                                                    fontSize: MediaQuery.of(context).size.height * 0.025)),
                                            Container(
                                              margin: EdgeInsets.only(
                                                  bottom: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.012,
                                                  right: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.180),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                                color: Colors.grey[200],
                                              ),
                                              alignment: Alignment.centerLeft,
                                              padding:
                                              EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.018),
                                              height: SizeConfig.blockSizeVertical * 07,
                                              child: TextFormField(
                                                controller:
                                                BeforeAdmissionamtController,
                                                autofocus: false,
                                                inputFormatters: [
                                                  LengthLimitingTextInputFormatter(
                                                      10),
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
                                                      fontSize: MediaQuery.of(context).size.height * 0.025),
                                                ),
                                                style: TextStyle(
                                                    color: Colors.black54,
                                                    fontSize: MediaQuery.of(context).size.height * 0.025),
                                              ),
                                            ),
                                          ]),
                                    ),
                                  ),

                                  //question 10 sub1 ii
                                  Container(
                                    margin:
                                    EdgeInsets.only(top: 0, bottom: 0, left: MediaQuery.of(context).size.height * 0.009),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Container(
                                            padding: EdgeInsets.only(
                                                top:  MediaQuery.of(context).size.height * 0.006, bottom: 0, left: MediaQuery.of(context).size.height * 0.009),
                                            child: Text(
                                                "ii. At the time of Admission.",
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: MediaQuery.of(context).size.height * 0.024))),
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                          children: <Widget>[
                                            Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                                children: <Widget>[
                                                  new Radio(
                                                    value: 0,
                                                    groupValue:
                                                    _moneysub1iiquestionvalue,
                                                    onChanged:
                                                    _handlemoneysub1iiquestionchanges,
                                                  ),
                                                  new Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                                      color: _moneysub1iiquestionvalue ==
                                                          -1 ||
                                                          _moneysub1iiquestionvalue ==
                                                              1
                                                          ? Colors.white
                                                          : Colors.green,
                                                      boxShadow: [
                                                        BoxShadow(spreadRadius: 1),
                                                      ],
                                                    ),
                                                    //     width: MediaQuery.of(context).size.height * 0.070,
                                                    padding: EdgeInsets.all(MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.006),
                                                    child: Row(
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                        mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                        children: <Widget>[
                                                          Container(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                vertical: MediaQuery.of(context)
                                                                    .size
                                                                    .height *
                                                                    0.003,
                                                                horizontal: MediaQuery.of(context)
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
                                                                  MediaQuery.of(context).size.height * 0.022,
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                                  color: Colors
                                                                      .black)
                                                                  : new TextStyle(
                                                                  fontSize:
                                                                  MediaQuery.of(context).size.height * 0.022,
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
                                                    value: 1,
                                                    groupValue:
                                                    _moneysub1iiquestionvalue,
                                                    onChanged:
                                                    _handlemoneysub1iiquestionchanges,
                                                  ),
                                                  new Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                                      color: _moneysub1iiquestionvalue ==
                                                          -1 ||
                                                          _moneysub1iiquestionvalue ==
                                                              0
                                                          ? Colors.white
                                                          : Colors.red,
                                                      boxShadow: [
                                                        BoxShadow(spreadRadius: 1),
                                                      ],
                                                    ),
                                                    //    width: MediaQuery.of(context).size.height * 0.06,
                                                    padding: EdgeInsets.all(MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.006),
                                                    child: Row(
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                        mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                        children: <Widget>[
                                                          Container(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                vertical: MediaQuery.of(context)
                                                                    .size
                                                                    .height *
                                                                    0.003,
                                                                horizontal: MediaQuery.of(context)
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
                                                                  MediaQuery.of(context).size.height * 0.022,
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                                  color: Colors
                                                                      .black)
                                                                  : new TextStyle(
                                                                  fontSize:
                                                                  MediaQuery.of(context).size.height * 0.022,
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
                                        )
                                      ],
                                    ),
                                  ),

                                  Visibility(
                                    visible: _moneysub1iiquestionvaluesend == "YES"
                                        ? true
                                        : false,
                                    child: Container(
                                      padding:  EdgeInsets.symmetric(
                                          vertical: 0, horizontal: MediaQuery.of(context)
                                          .size
                                          .height *
                                          0.024),
                                      child: Column(
                                          mainAxisAlignment:
                                          MainAxisAlignment.start,
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Text("Amount Collected?",
                                                textAlign: TextAlign.start,
                                                style: TextStyle(
                                                    color: Colors.blue[800],
                                                    fontSize: MediaQuery.of(context).size.height * 0.025)),
                                            Container(
                                              margin: EdgeInsets.only(
                                                  bottom: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.012,
                                                  right: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.180),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                                color: Colors.grey[200],
                                              ),
                                              alignment: Alignment.centerLeft,
                                              padding:
                                              EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.018),
                                              height:SizeConfig.blockSizeVertical * 07,
                                              child: TextFormField(
                                                controller:
                                                AtTimeAdmissionamtController,
                                                autofocus: false,
                                                inputFormatters: [
                                                  LengthLimitingTextInputFormatter(
                                                      10),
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
                                                      fontSize: MediaQuery.of(context).size.height * 0.025),
                                                ),
                                                style: TextStyle(
                                                    color: Colors.black54,
                                                    fontSize: MediaQuery.of(context).size.height * 0.025),
                                              ),
                                            ),
                                          ]),
                                    ),
                                  ),

                                  //question 10 sub1 iii
                                  Container(
                                    margin:
                                    EdgeInsets.only(top: 0, bottom: 0, left: MediaQuery.of(context).size.height * 0.009),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Container(
                                            padding: EdgeInsets.only(
                                                top:  MediaQuery.of(context).size.height * 0.006, bottom: 0, left: MediaQuery.of(context).size.height * 0.009),
                                            child: Text("iii. After Admission.",
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: MediaQuery.of(context).size.height * 0.024))),
                                        Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                          children: <Widget>[
                                            Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                                children: <Widget>[
                                                  new Radio(
                                                    value: 0,
                                                    groupValue:
                                                    _moneysub1iiiquestionvalue,
                                                    onChanged:
                                                    _handlemoneysub1iiiquestionchanges,
                                                  ),
                                                  new Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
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
                                                    padding: EdgeInsets.all(MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.006),
                                                    child: Row(
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                        mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                        children: <Widget>[
                                                          Container(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                vertical: MediaQuery.of(context)
                                                                    .size
                                                                    .height *
                                                                    0.003,
                                                                horizontal: MediaQuery.of(context)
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
                                                                  MediaQuery.of(context).size.height * 0.022,
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                                  color: Colors
                                                                      .black)
                                                                  : new TextStyle(
                                                                  fontSize:
                                                                  MediaQuery.of(context).size.height * 0.022,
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
                                                    value: 1,
                                                    groupValue:
                                                    _moneysub1iiiquestionvalue,
                                                    onChanged:
                                                    _handlemoneysub1iiiquestionchanges,
                                                  ),
                                                  new Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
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
                                                    padding: EdgeInsets.all(MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.006),
                                                    child: Row(
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                        mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                        children: <Widget>[
                                                          Container(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                vertical: MediaQuery.of(context)
                                                                    .size
                                                                    .height *
                                                                    0.003,
                                                                horizontal: MediaQuery.of(context)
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
                                                                  MediaQuery.of(context).size.height * 0.022,
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                                  color: Colors
                                                                      .black)
                                                                  : new TextStyle(
                                                                  fontSize:
                                                                  MediaQuery.of(context).size.height * 0.022,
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
                                        )
                                      ],
                                    ),
                                  ),

                                  Visibility(
                                    visible: _moneysub1iiiquestionvaluesend == "YES"
                                        ? true
                                        : false,
                                    child: Container(
                                      padding:  EdgeInsets.symmetric(
                                          vertical: 0, horizontal:  MediaQuery.of(context)
                                          .size
                                          .height *
                                          0.024),
                                      child: Column(
                                          mainAxisAlignment:
                                          MainAxisAlignment.start,
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Text("Amount Collected?",
                                                textAlign: TextAlign.start,
                                                style: TextStyle(
                                                    color: Colors.blue[800],
                                                    fontSize: MediaQuery.of(context).size.height * 0.025)),
                                            Container(
                                              margin: EdgeInsets.only(
                                                  bottom: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.012,
                                                  right: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.180),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                                color: Colors.grey[200],
                                              ),
                                              alignment: Alignment.centerLeft,
                                              padding:
                                              EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.018),
                                              height: SizeConfig.blockSizeVertical * 07,
                                              child: TextFormField(
                                                controller:
                                                AfterAdmissionamtController,
                                                autofocus: false,
                                                inputFormatters: [
                                                  LengthLimitingTextInputFormatter(
                                                      10),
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
                                                      fontSize: MediaQuery.of(context).size.height * 0.025),
                                                ),
                                                style: TextStyle(
                                                    color: Colors.black54,
                                                    fontSize: MediaQuery.of(context).size.height * 0.025),
                                              ),
                                            ),
                                          ]),
                                    ),
                                  ),

                                  Container(
                                    margin:
                                    EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.012, right: MediaQuery.of(context).size.height * 0.012),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                      color: Colors.blue[100],
                                    ),
                                    alignment: Alignment.centerLeft,
                                    padding:  EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.012),
                                    height: SizeConfig.blockSizeVertical * 07,
                                    // color: Colors.grey[200],
                                    child: Text('Attachments :',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: MediaQuery.of(context).size.height * 0.025,
                                        )),
                                  ),

                                  Container(
                                    margin:
                                    EdgeInsets.only(top: 0, bottom: 0, left: MediaQuery.of(context).size.height * 0.009),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Container(
                                            padding: EdgeInsets.only(
                                                top:  MediaQuery.of(context).size.height * 0.006, bottom: 0, left: MediaQuery.of(context).size.height * 0.009),
                                            child: Text("i. On Bed Patient Photo.",
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: MediaQuery.of(context).size.height * 0.024))),
                                        Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.start,
                                            crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                            children: [
                                              Container(
                                                margin: EdgeInsets.symmetric(
                                                    vertical:  MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.012,
                                                    horizontal:
                                                    MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.022),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                  BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                                  color: Colors.grey[200],
                                                ),
                                                alignment: Alignment.center,
                                                padding: const EdgeInsets.only(
                                                    left: 0.0),
                                                height:  SizeConfig.blockSizeVertical * 09,
                                                // child: FlatButton(
                                                //   color: Colors.white,
                                                //   onPressed: ()  {
                                                //     getLocation();
                                                //     getImageFromCamera();
                                                //   },
                                                //   child: Image.asset(
                                                //       'assets/camera_icon_new.png'),
                                                // ),
                                                child : TextButton(
                                                  onPressed: () {
                                                    getLocation();
                                                    getImageFromCamera();
                                                  },
                                                  style: TextButton.styleFrom(
                                                    backgroundColor: Colors.white,
                                                    // padding: EdgeInsets.zero,       // Removes extra space around image
                                                  ),
                                                  child: Image.asset('assets/camera_icon_new.png'),
                                                )

                                              ),

                                              Visibility(
                                                visible:  CameraphotoBase64 == null ? true : false,
                                                child:
                                                Text('Capture Image',
                                                    textAlign: TextAlign.start,
                                                    style: TextStyle(
                                                      color: Colors.black54,
                                                      fontSize: MediaQuery.of(context).size.height * 0.025,
                                                    )),),

                                              Visibility(
                                                visible:  CameraphotoBase64 == null ? false : true,
                                                child:
                                                Text('File Chosen  ',
                                                    textAlign: TextAlign.start,
                                                    style: TextStyle(
                                                      color: Colors.black54,
                                                      fontSize: MediaQuery.of(context).size.height * 0.025,
                                                    )),),

                                              Visibility(
                                                visible: CameraphotoBase64 == null ? false : true,
                                                child:
                                                ClipOval(
                                                  child: Container(
                                                    padding:
                                                    const EdgeInsets.all(2.2),
                                                    color: Colors.green,
                                                    child: Icon(Icons.check,
                                                        color: Colors.white,
                                                        size:  MediaQuery.of(context).size.height * 0.020),
                                                  ),
                                                ),),



                                            ]),
                                      ],
                                    ),
                                  ),




                                  Visibility(
                                    visible: _moneysub1iquestionvaluesend == "YES" ||  _moneysub1iiquestionvaluesend == "YES" ||  _moneysub1iiiquestionvaluesend == "YES"
                                        ? true
                                        : false,
                                    child:
                                    Container(
                                      margin:
                                      EdgeInsets.only(top: 0, bottom: 0, left: MediaQuery.of(context).size.height * 0.009),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Container(
                                              padding: EdgeInsets.only(
                                                  top:  MediaQuery.of(context).size.height * 0.006, bottom: 0, left: MediaQuery.of(context).size.height * 0.009),
                                              child: Text(
                                                  "ii. Money Collected Attachment.",
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: MediaQuery.of(context).size.height * 0.024))),
                                          Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                              children: [
                                                Container(
                                                  margin: EdgeInsets.symmetric(
                                                      vertical:  MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                          0.012,
                                                      horizontal:
                                                      MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                          0.022),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                    BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                                    color: Colors.grey[200],
                                                  ),
                                                  alignment: Alignment.center,
                                                  padding: const EdgeInsets.only(
                                                      left: 0.0),
                                                  height: SizeConfig.blockSizeVertical * 07,
                                                  // child: FlatButton(
                                                  //   color: Colors.white,
                                                  //   onPressed: () {
                                                  //     getImageFromGallery();
                                                  //   },
                                                  //   child: Image.asset(
                                                  //       'assets/upload_icon.png'),
                                                  // ),
                                                  child : TextButton(
                                                    onPressed: () {
                                                      getImageFromGallery();
                                                    },
                                                    style: TextButton.styleFrom(
                                                      backgroundColor: Colors.white,
                                                      // padding: EdgeInsets.zero, // ensures image fits tightly like FlatButton
                                                    ),
                                                    child: Image.asset('assets/upload_icon.png'),
                                                  )

                                                ),



                                                Visibility(
                                                  visible:  GalleryphotoBase64 == null ? true : false,
                                                  child:
                                                  Text('Choose File',
                                                      textAlign: TextAlign.start,
                                                      style: TextStyle(
                                                        color: Colors.black54,
                                                        fontSize: MediaQuery.of(context).size.height * 0.025,
                                                      )),),

                                                Visibility(
                                                  visible:  GalleryphotoBase64 == null ? false : true,
                                                  child:
                                                  Text('File Chosen  ',
                                                      textAlign: TextAlign.start,
                                                      style: TextStyle(
                                                        color: Colors.black54,
                                                        fontSize: MediaQuery.of(context).size.height * 0.025,
                                                      )),),

                                                Visibility(
                                                  visible: GalleryphotoBase64 == null ? false : true,
                                                  child:
                                                  ClipOval(
                                                    child: Container(
                                                      padding:
                                                      const EdgeInsets.all(2.2),
                                                      color: Colors.green,
                                                      child: Icon(Icons.check,
                                                          color: Colors.white,
                                                          size: MediaQuery.of(context).size.height * 0.020),
                                                    ),
                                                  ),),


                                              ]),
                                        ],
                                      ),
                                    ),),







                                  Container(
                                    margin: EdgeInsets.symmetric(
                                        vertical:  MediaQuery.of(context).size.height * 0.042,
                                        horizontal: MediaQuery.of(context).size.height * 0.132),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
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
                                    height:SizeConfig.blockSizeVertical * 07,
                                    // child: FlatButton(
                                    //   onPressed: () async {
                                    //     validateentriesatsubmit();
                                    //   },
                                    //   child: Text("SUBMIT",
                                    //       textAlign: TextAlign.center,
                                    //       style: TextStyle(
                                    //           color: Colors.white, fontSize: MediaQuery.of(context).size.height * 0.025)),
                                    // ),
                                    child : TextButton(
                                      onPressed: () async {
                                        validateentriesatsubmit();
                                      },
                                      child: Text(
                                        "SUBMIT",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: MediaQuery.of(context).size.height * 0.025,
                                        ),
                                      ),
                                    )

                                  ),





                                ]),
                          ),
                        ),










                      ],

                    ),
                  );
                }

                /*else if (snapshot.hasError) {
              customalert.showError(context);
              return Container();
            }*/

                /* else if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }*/

                /* else if (!snapshot.hasData || snapshot.data.isEmpty) {
              return Center(child: CircularProgressIndicator());
            }*/

                else {
                  return Center(child: CircularProgressIndicator());
                }

              },
            ))
    );
  }

  Future getImageFromCamera() async {
    //Opens Android/iOS camera and waits for user to take a picture.
    // var image = await ImagePicker.pickImage(source: ImageSource.camera);

    var image = await ImagePicker().pickImage(source: ImageSource.camera);
    if(image == null) return ;



      CameraimageResizedForBase64 = await FlutterImageCompress.compressAndGetFile(
      image.path,
      '${image.path}_compressed.jpg',
      quality: 100,
      minWidth: 120,
      minHeight: 120,
    );

    setState(() async{
      CameraimageURI = image;
      CameraImagefileName = image.path.split('/').last;
      print(CameraImagefileName);
      print(CameraimageURI);
      // below 3 lines for base 64
      // List<int> imageBytes = image.readAsBytesSync();
      List<int> imageBytes = await image.readAsBytes();
      CameraphotoBase64 = base64Encode(imageBytes);
      print(CameraphotoBase64);
    });
  }

  Future getImageFromGallery() async {
    //Opens Android/iOS Photo Gallery and waits for user to select an image
    // var image = await ImagePicker.pickImage(source: ImageSource.gallery);

    var image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if(image == null) return ;


      GalleryimageResizedForBase64 = await FlutterImageCompress.compressAndGetFile(
      image.path,
      '${image.path}_compressed.jpg',
      quality: 100,
      minWidth: 120,
      minHeight: 120,
    );
    setState(() async{
      GalleryimageURI = image;
      GalleryImagefileName = image.path.split('/').last;
      GalleryImagefileNamewithoutpicker = (GalleryImagefileName ?? "").substring(12, (GalleryImagefileName ?? '').length);
      print(GalleryImagefileName);
      print(GalleryImagefileNamewithoutpicker);
      print(GalleryimageURI);
      print(GalleryimageResizedForBase64);
      // below 3 lines for base 64
      // List<int> imageBytes = image.readAsBytesSync();
      List<int> imageBytes = await image.readAsBytes();
      GalleryphotoBase64 = base64Encode(imageBytes);
      print(GalleryphotoBase64);
    });
  }


  getLocation() async {

    var location = new Location();
    location.onLocationChanged.listen((  currentLocation) {

      if(currentLocation.latitude != null && currentLocation.longitude != null) {
        print("currentLocation");
        print(currentLocation.latitude);
        print(currentLocation.longitude);
        setState(() {
          latLng =  LatLng(currentLocation.latitude!, currentLocation.longitude!);
          currentlat =   latLng!.latitude.toString();
          currentlang =   latLng!.longitude.toString();
        });
      }
       
    });

  }
  






  void DoAPICallForFullOnBedPatientDetailsList() {

    print("DoAPICallForFullOnBedPatientDetailsList");

    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {

            var user = await apiService.getOnBedPatientVistLitDetails("$onbedpatientcounr",namebd1: true);

            try {
              if (user.getonbedpatientdetaillist.isNotEmpty) {
                setState(() {

                  getonbedpatientdetaillistwithoutstas = user.getonbedpatientdetaillist;

                  //for search
                  for (int i = 0; i < getonbedpatientdetaillistwithoutstas.length; i++) {
                    setState(() {
                      onbedPtientListaftersearch.add(getonbedpatientdetaillistwithoutstas[i]);
                    });
                  }

                });
                progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(" Data Found"));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }
            } catch (_) {
              excep = user;
              String errormessage = excep.message ?? '';
              if (errormessage.isNotEmpty) {
                progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(errormessage));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }
            }
            // setState(() {
            //   getonbedpatientdetaillistwithoutstas = user.getonbedpatientdetaillist;
            //
            //   //for search
            //   for (int i = 0; i < getonbedpatientdetaillistwithoutstas.length; i++) {
            //     setState(() {
            //       onbedPtientListaftersearch.add(getonbedpatientdetaillistwithoutstas[i]);
            //     });
            //   }
            //
            // });
            progressDialog?.dismiss();

            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (BuildContext context) {
                  return NamBedPatientVisitScreen2nd(user.getonbedpatientdetaillist);
                },
              ),
            );

            /* Fluttertoast.showToast(
              msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/


      } else {
        progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }








  void DoAPICallForOnBedPatientDetails(String CaseIdNo) {
    print(onBedPatientvisitdetails.length);
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = CaseIdNo;

        if (CaseIdNo == "" || CaseIdNo == null) {
          progressDialog?.dismiss();
          final snackBar =
          SnackBar(content: Text("No Response For this Case "));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else {
          if (CaseIdNo != null) {
            var user = await apiService.getOnBedPatientVistDetails(CaseIdNo);

            try {
              if (user.getonbedpatientvisitdetails.isEmpty) {
                setState(() {
                  onBedPatientvisitdetails = user.getonbedpatientvisitdetails;
                });
                progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(" Data Found"));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }
            } catch (_) {
              excep = user;
              String errormessage = excep.message ?? '';
              if (errormessage.isNotEmpty) {
                progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(errormessage));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }
            }
            setState(() {
              onBedPatientvisitdetails = user.getonbedpatientvisitdetails;

              if (onBedPatientvisitdetails != null) {
                for (int i = 0; i < onBedPatientvisitdetails.length; i++) {
                  _onBedPatientVisitDetailssub = onBedPatientvisitdetails[0];
                }
              }
            });
            progressDialog?.dismiss();

            /* Fluttertoast.showToast(
              msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/
          }
        }
      } else {
        progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void validateentriesatsubmit() {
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
          Fluttertoast.showToast(msg: 'Please select if Before Admission', toastLength: Toast.LENGTH_LONG);
        } else if (_moneysub1iquestionvaluesend == "YES" && BeforeAdmissionamtController.text == "") {
          Fluttertoast.showToast(msg: 'Please Enter Before Admission Amount', toastLength: Toast.LENGTH_LONG);
        } else if (_moneysub1iiquestionvalue == -1) {
          Fluttertoast.showToast(msg: 'Please select if Time of Admission', toastLength: Toast.LENGTH_LONG);
        } else if (_moneysub1iiquestionvaluesend == "YES" && AtTimeAdmissionamtController.text == "") {
          Fluttertoast.showToast(msg: 'Please Enter Time of Admission Amount', toastLength: Toast.LENGTH_LONG);
        } else if (_moneysub1iiiquestionvalue == -1) {
          Fluttertoast.showToast(msg: 'Please select if After Admission', toastLength: Toast.LENGTH_LONG);
        } else if (_moneysub1iiiquestionvaluesend == "YES" && AfterAdmissionamtController.text == "") {
          Fluttertoast.showToast(msg: 'Please Enter After Admission Amount', toastLength: Toast.LENGTH_LONG);
        }

        else if (CameraphotoBase64 == null ) {
          Fluttertoast.showToast(msg: 'Please Capture Bed Patient Photo', toastLength: Toast.LENGTH_LONG);
        }

        else if (ifselected == "Selected" && GalleryphotoBase64 == null ) {
          Fluttertoast.showToast(msg: 'Please Select Amount Collected Attachment', toastLength: Toast.LENGTH_LONG);
        }


        else {
          // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
          connectivityservice.checkconnectivity().then((intenet) async {
            if (intenet != null && intenet) {
              progressDialog?.showMaterial(
                  title: "Submitting Data", message: "Please wait");

              final OnBedPatientSubmitResponseList user = await apiService.submitforOnBedPatient(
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

                  CameraImagefileName ?? '', CameraphotoBase64 ?? '',
                  GalleryImagefileNamewithoutpicker ?? '', GalleryphotoBase64 ?? ''
              );

              if (user.message != null) {
                progressDialog?.dismiss();

                final snackBar = SnackBar(
                  duration: const Duration(minutes: 5),
                  behavior: SnackBarBehavior.floating,
                  content: Text(user.message!,  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.normal,
                    fontSize:   MediaQuery.of(context).size.height * 0.024,
                  ),),
                  action: SnackBarAction(
                    label:"OK",
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                        builder: (BuildContext context) => NavigationHomeScreen("Bed"),), (Route route) => false,);
                    },
                  ),
                );

                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              } else if (user.status != null) {
                progressDialog?.dismiss();

                final snackBar = SnackBar(
                  duration: const Duration(minutes: 5),
                  behavior: SnackBarBehavior.floating,
                  content: Text(user.status!,  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.normal,
                    fontSize:   MediaQuery.of(context).size.height * 0.024,
                  ),),
                  action: SnackBarAction(
                    label:"OK",
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                        builder: (BuildContext context) => NavigationHomeScreen("Bed"),), (Route route) => false,);
                    },
                  ),
                );

                ScaffoldMessenger.of(context).showSnackBar(snackBar);







                /* 
                progressDialog?.dismiss();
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
              final snackBar = SnackBar(content: Text("No Internet, Check Connectivity!"));
               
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
}
