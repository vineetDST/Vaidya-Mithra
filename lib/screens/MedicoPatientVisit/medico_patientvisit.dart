import 'dart:convert';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter_native_image/flutter_native_image.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';
import 'package:ysr_mithra/NamBedPatientVisit/nam_bed_patientvisitnew2nd.dart';
import 'package:ysr_mithra/models/MedcoAttachmentsMain.dart';
import 'package:ysr_mithra/models/MedcoPatientsList.dart';
import 'package:ysr_mithra/models/onbed_patient_submit_response_list.dart';
import 'package:ysr_mithra/models/onbed_patient_visit_details_main.dart';
import 'package:ysr_mithra/models/onbed_patientdetails_list_main.dart';
import 'package:ysr_mithra/models/onbed_patients_detail_list_mainlatest.dart';
import 'package:ysr_mithra/models/onbedpatients_detailsmain.dart';
import 'package:ysr_mithra/screens/MedicoPatientVisit/medico_patientvisit2nd.dart';
import 'package:ysr_mithra/screens/Navigation/navigation_home_screen.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'dart:async';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

class MedicoPatientVisitScreen extends StatefulWidget {
  @override
  _MedicoPatientVisitScreenState createState() =>
      _MedicoPatientVisitScreenState();
}

class _MedicoPatientVisitScreenState extends State<MedicoPatientVisitScreen> {
  APIService apiService = new APIService();
  CustomAlert customalert = new CustomAlert();
  ExceptionHandle excep = ExceptionHandle();
  ConnectivityService connectivityservice = new ConnectivityService();
  List<OnBedPatientVisitDetails> onBedPatientvisitdetails = [];
  OnBedPatientVisitDetails _onBedPatientVisitDetailssub = new OnBedPatientVisitDetails();
  final scaffoldKey = GlobalKey<ScaffoldState>();


  int loadmoreval = 0;


  List<MedcoPatientDetailsList> getmedcopatientdetaillistwithoutstas = [];


  List<MedcoPatientDetailsList> medcoPtientListaftersearch = [];

  MedcoAttachmentsDetailsMain? medcoPtientMain;

  ProgressDialog? progressDialog;

  String? ErrorMessage;
  static LatLng? latLng;
  LocationData? currentLocation;
  String? currentlat ;
  String? currentlang ;


  String? hospId;
  String? hospName;
  String? patientId;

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

  int _selectcardtypevalue = 0;
  String _selectcardtypevaluesend = "CI";


  List stateList = [
    "All",
    "Medical",
    "Surgical",
  ];

  String? myspecialitytype;
  String myspecialitytypeval = "surgical";

  String bannerclicked = "";

  TextEditingController searchEditTextController = TextEditingController();


  @override
  void initState() {
    doInitialApiCall();
    super.initState();
  }


  Future doInitialApiCall() async {
    DoAPICallForDropDown();

  }



  void _handleCardTypeSelectedchanges(int? value) {
    setState(() {

      _selectcardtypevalue = value ?? -1;
      switch (_selectcardtypevalue) {
        case 0:
          _selectcardtypevaluesend = "CI";
          break;
        case 1:
          _selectcardtypevaluesend = "PI";
          break;
      }
    });
  }



  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    TextStyle optionstyle16 = new TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.023, color: Colors.black);
    TextStyle optionstyle16sel = new TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.023, fontWeight: FontWeight.bold, color: Colors.white);


    medcoPtientMain = new MedcoAttachmentsDetailsMain();




    progressDialog = ProgressDialog(context: context, barrierDismissible: false);

    return Scaffold(
        key: scaffoldKey,
        backgroundColor: Colors.grey.shade300,
        resizeToAvoidBottomInset: false,
        appBar: AppBar(title: Text("Attachment worklist"), centerTitle: true,
            // leading: Icon(Icons.menu),
            // backgroundColor: Colors.redAccent,

            actions: <Widget>[
              IconButton(
                  icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
            ]),
        body:

        Material(
            child:



            /*FutureBuilder<dynamic>(
              future: apiService.getMedcoPatientVistMainDetails(myspecialitytypeval),
              builder: (context, snapshot) {
                if (snapshot.hasData) {

                  try {

                    if (snapshot.data.hospId != null ) {

                      // if (snapshot.data.OnBedPatient.isEmpty) {

                      medcoPtientMain = snapshot.data;

                      hospId = medcoPtientMain.hospId;
                      hospName = medcoPtientMain.hospName;
                      OB_Status = medcoPtientMain.OB_Status;
                      IOP_Status = medcoPtientMain.IOP_Status;
                      ICUP_Status = medcoPtientMain.ICUP_Status;
                      SDW_Status = medcoPtientMain.SDW_Status;
                      WP_Status = medcoPtientMain.WP_Status;
                      DIP_Status = medcoPtientMain.DIP_Status;
                      PSP_Status = medcoPtientMain.PSP_Status;
                      OB = medcoPtientMain.OB;
                      IOP = medcoPtientMain.IOP;
                      ICUP = medcoPtientMain.ICUP;
                      SDW = medcoPtientMain.SDW;
                      WP = medcoPtientMain.WP;
                      DIP = medcoPtientMain.DIP;
                      PSP = medcoPtientMain.PSP;
                    }
                  } catch (_) {

                    if (snapshot.data.message != null) {
                      ErrorMessage = snapshot.data.message;
                      Fluttertoast.showToast(msg: ErrorMessage, toastLength: Toast.LENGTH_LONG);

                      return Container();
                    } else {
                      customalert.showError(context);
                      return Container();
                    }
                  }

                  medcoPtientMain = snapshot.data;

                  hospId = medcoPtientMain.hospId;
                  hospName = medcoPtientMain.hospName;
                  OB_Status = medcoPtientMain.OB_Status;
                  IOP_Status = medcoPtientMain.IOP_Status;
                  ICUP_Status = medcoPtientMain.ICUP_Status;
                  SDW_Status = medcoPtientMain.SDW_Status;
                  WP_Status = medcoPtientMain.WP_Status;
                  DIP_Status = medcoPtientMain.DIP_Status;
                  PSP_Status = medcoPtientMain.PSP_Status;

                  OB = medcoPtientMain.OB;
                  IOP = medcoPtientMain.IOP;
                  ICUP = medcoPtientMain.ICUP;
                  SDW = medcoPtientMain.SDW;
                  WP = medcoPtientMain.WP;
                  DIP = medcoPtientMain.DIP;
                  PSP = medcoPtientMain.PSP;


                  return*/

                    Container(
                    color: Colors.white,
                    child: ListView(
                      children: <Widget>[
                        Container(),





                       /* Padding(
                          padding: new EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.0,
                              right: MediaQuery.of(context).size.height * 0.0,
                              bottom: MediaQuery.of(context).size.height * 0.0),
                          child: new Image.asset(
                            "assets/onbedpatientbanner.png",
                            fit: BoxFit
                                .fill, // I thought this would fill up my Container but it doesn't
                          ),
                        ),*/





                        /*Container(
                          padding:EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.00,
                              right: MediaQuery.of(context).size.height * 0.00,
                              bottom: MediaQuery.of(context).size.height * 0.00,
                              top: MediaQuery.of(context).size.height * 0.00),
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
                                      height: MediaQuery.of(context).size.height * 0.12,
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
                                              width: MediaQuery.of(context).size.height * 0.010),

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
                                                  hospName != null ? "${hospName}" : " NA",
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
                        ),*/







                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: <Widget>[



                                                Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceEvenly,
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              new Radio(
                                value: 0,
                                groupValue: _selectcardtypevalue,
                                onChanged:
                                _handleCardTypeSelectedchanges,
                              ),
                              new Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.black,
                                    width: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.001,
                                  ),
                                  borderRadius:
                                  BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                  color: _selectcardtypevalue == -1 ||
                                      _selectcardtypevalue ==
                                          1 ||
                                      _selectcardtypevalue == 2
                                      ? Colors.white
                                      : Colors.green,
                                ),
                                //     width: MediaQuery.of(context).size.height * 0.070,
                                padding: EdgeInsets.all(
                                    MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.005),

                                child: Row(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                    MainAxisAlignment.center,
                                    children: <Widget>[
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            vertical: MediaQuery.of(
                                                context)
                                                .size
                                                .height *
                                                0.003,
                                            horizontal: 0),
                                        child: Text(
                                          " Case Id ",
                                          style: _selectcardtypevalue ==
                                              -1 ||
                                              _selectcardtypevalue ==
                                                  1 ||
                                              _selectcardtypevalue ==
                                                  2
                                              ? optionstyle16
                                              : optionstyle16sel,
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
                                _handleCardTypeSelectedchanges,
                              ),
                              new Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.black,
                                    //                   <--- border color
                                    width: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.001,
                                  ),
                                  borderRadius:
                                  BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                  color: _selectcardtypevalue == -1 ||
                                      _selectcardtypevalue ==
                                          0 ||
                                      _selectcardtypevalue == 2
                                      ? Colors.white
                                      : Colors.green,
                                ),
                                //     width: MediaQuery.of(context).size.height * 0.070,
                                padding: EdgeInsets.all(
                                    MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.005),

                                child: Row(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                    MainAxisAlignment.center,
                                    children: <Widget>[
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            vertical: MediaQuery.of(
                                                context)
                                                .size
                                                .height *
                                                0.003,
                                            horizontal: 0),
                                        child: Text(
                                          " Patient Id ",
                                          style: _selectcardtypevalue ==
                                              -1 ||
                                              _selectcardtypevalue ==
                                                  0 ||
                                              _selectcardtypevalue ==
                                                  2
                                              ? optionstyle16
                                              : optionstyle16sel,
                                        ),
                                      ),
                                    ]),
                              ),
                            ]),



                        ]),








                        // For Search
                        Container(

                          margin: EdgeInsets.only(
                              bottom: MediaQuery.of(context).size.height * 0.00,
                              left:  MediaQuery.of(context).size.height * 0.020,
                              right: MediaQuery.of(context).size.height * 0.020,
                              top: MediaQuery.of(context).size.height * 0.00),
                         /* padding:  EdgeInsets.symmetric(
                              horizontal:  MediaQuery.of(context).size.height * 0.007,
                              vertical: 0.0),*/
                          child: Card(
                            child: Container(
                              child: TextFormField(
                                autofocus: false,
                                controller: searchEditTextController,
                                inputFormatters:[LengthLimitingTextInputFormatter(15), FilteringTextInputFormatter.allow(RegExp('[a-zA-Z0-9 ]'))],
                                keyboardType: TextInputType.text,
                                onChanged: (value) {

                                /*  setState(() {
                                    filterSearchResults(value);
                                  });*/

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
                                  hintText: "Search by Case/Patient Id",
                                  // border: InputBorder.none,
                                 /* prefixIcon: IconButton(
                                      onPressed: () {}, icon: Icon(Icons.search)),*/

                                  suffixIcon: IconButton(
                                      onPressed: () {

                                        DoAPICallForSearch();
                                      }, icon: Icon(Icons.search)),
                                ),
                              ),
                            ),
                          ),
                        ),


                        Container(
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  margin: EdgeInsets.only(
                                      bottom: MediaQuery.of(context).size.height * 0.020,
                                      left:  MediaQuery.of(context).size.height * 0.020,
                                      right: MediaQuery.of(context).size.height * 0.020,
                                      top: MediaQuery.of(context).size.height * 0.020),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.black12,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.white,
                                    boxShadow: [
                                      BoxShadow(
                                        spreadRadius: 1,
                                        color: Colors.black54,
                                      ),
                                    ],
                                  ),
                                  alignment: Alignment.centerLeft,
                                  padding: EdgeInsets.only(
                                      left:
                                      MediaQuery.of(context).size.height *
                                          0.015),
                                  height: SizeConfig.blockSizeVertical * 05,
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
                                              value: myspecialitytype,
                                              iconSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                                  0.040,
                                              // icon: (null),
                                              style: TextStyle(
                                                  inherit: true,
                                                  fontSize:
                                                  MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                      0.024,
                                                  color: Colors.black54),
                                              hint: Text("Surgical",
                                                  style: TextStyle(
                                                      inherit: true,
                                                      fontSize: MediaQuery.of(
                                                          context)
                                                          .size
                                                          .height *
                                                          0.024,
                                                      color: Colors.black54)),
                                              onChanged: (String? newValue) {
                                                setState(() {
                                                  myspecialitytype = newValue;


                                                  if(myspecialitytype == "All")
                                                  {
                                                    myspecialitytypeval = "all";
                                                    print(myspecialitytypeval);
                                                  }
                                                  else if(myspecialitytype == "Medical"){
                                                    myspecialitytypeval = "medical";
                                                  }
                                                  else {
                                                    myspecialitytypeval = "surgical";
                                                  }

                                                });

                                                if(searchEditTextController.text != "" || searchEditTextController.text == null){
                                                  DoAPICallForSearch();
                                                } else {
                                                  DoAPICallForDropDown();
                                                }

                                               /* DoAPICallForDistSpeci();
                                                progressDialog.showMaterial(
                                                    title: "Loading Data", message: "Please wait");*/


                                              },
                                              items: stateList?.map((item) {
                                                return new DropdownMenuItem(
                                                  child: new Text(
                                                    item != null
                                                        ? "${item}"
                                                        : "Select A/C Holder",
                                                    overflow: TextOverflow
                                                        .ellipsis,
                                                  ),
                                                  value: item.toString(),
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














                      Visibility(
                        visible: myspecialitytypeval == "all"
                            ? true
                            : false,
                        child:


                        GestureDetector(

                          onTap: () async {
                          },
                          child:
                          Container(
                            margin: EdgeInsets.only(
                              bottom: MediaQuery.of(context).size.height * 0.010,
                              top: MediaQuery.of(context).size.height * 0.005,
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
                                      Colors.white60,
                                      Colors.white70
                                    ])),
                            child:
                            Card(
                              color: Colors.white,
                              // color: Colors.blueGrey[50],
                              // color:    [Colors.green[400], Colors.green[300]],
                              child:
                            Container(
                              padding:  EdgeInsets.only(
                                  left: MediaQuery.of(context).size.height * 0.005,
                                  top : MediaQuery.of(context).size.height * 0.015,
                                  right: MediaQuery.of(context).size.height * 0.00,
                                  bottom:  MediaQuery.of(context).size.height * 0.0),
                              height: SizeConfig.blockSizeVertical * 50,
                              // flex: 3,
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceAround,
                                children: <Widget>[

                                  Expanded(

                                    flex: 9,
                                    child: Container(
                                      // padding: const EdgeInsets.only(left: 10),
                                      // height: 150,
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[



                                          Expanded(
                                            flex: 1,
                                            child:
                                            GestureDetector(
                                              onTap: () async {
                                                if (OB != "0"){
                                                  setState(() {
                                                    bannerclicked = "clicked";
                                                    progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                    DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', OB_Status ?? '', "Photos taken at Kiosk/On Bed*" );
                                                  });
                                                } else {

                                                  final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);

                                                 /* final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                  */

                                                }

                                                // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                              },
                                              child:
                                            Container(
                                              // padding: EdgeInsets.only(top: 0),
                                                child: Text("Photos taken at Kiosk/On Bed*",
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                         fontWeight: FontWeight.bold,
                                                        fontSize: MediaQuery.of(context).size.height * 0.024))),
                                          ),
                                          ),




                                          Expanded(
                                            flex: 1,
                                            child:GestureDetector(
                                              onTap: () async {
                                                if (IOP != "0"){
                                                  setState(() {
                                                    bannerclicked = "clicked";
                                                    progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                    DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', IOP_Status ?? '', "Intra OP Photos");
                                                  });
                                                } else {
                                                  Fluttertoast.showToast(msg: 'Records not available*', toastLength: Toast.LENGTH_LONG);
                                                }

                                                // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                              },
                                              child:
                                            Container(
                                              // padding: EdgeInsets.only(top: 0),
                                                child: Text("Intra OP Photos*",
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                         fontWeight: FontWeight.bold,
                                                        fontSize: MediaQuery.of(context).size.height * 0.024))),
                                          ),
                                          ),



                                          Expanded(
                                            flex: 1,
                                            child: GestureDetector(
                                              onTap: () async {
                                                if (ICUP != "0"){
                                                  setState(() {
                                                    bannerclicked = "clicked";
                                                    progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                    DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', ICUP_Status ?? '', "ICU/ICU with ventilator photos");
                                                  });
                                                } else {
                                                  Fluttertoast.showToast(msg: 'Records not available*', toastLength: Toast.LENGTH_LONG);
                                                }

                                              },
                                              child:
                                            Container(
                                              // padding: EdgeInsets.only(bottom: 0),
                                                child: Text("ICU/ICU with ventilator photos*",
                                                    style: TextStyle(
                                                        color:  Colors.black,
                                                         fontWeight: FontWeight.bold,
                                                        fontSize: MediaQuery.of(context).size.height * 0.024))),
                                          ),
                                          ),





                                             Expanded(
                                            flex: 1,
                                            child: GestureDetector(
                                              onTap: () async {
                                                if (SDW != "0"){
                                                  setState(() {
                                                    bannerclicked = "clicked";
                                                    progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                    DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', SDW_Status ?? '', "Stepdown ward*");
                                                  });
                                                } else {
                                                  final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);

                                                  // Fluttertoast.showToast(msg: 'Records not available', toastLength: Toast.LENGTH_LONG);
                                                }
                                              },
                                              child:

                                            Container(
                                              // padding: EdgeInsets.only(top: 0),
                                                child: Text("Stepdown ward*",
                                                    style: TextStyle(
                                                        color:  Colors.black,
                                                         fontWeight: FontWeight.bold,
                                                        fontSize: MediaQuery.of(context).size.height * 0.024))),
                                          ),
                                             ),



                                          Expanded(
                                            flex: 1,
                                            child: GestureDetector(
                                              onTap: () async {

                                                if (WP != "0"){
                                                  setState(() {
                                                    bannerclicked = "clicked";
                                                    progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                    DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', WP_Status ?? '', "Ward Photos*");
                                                  });
                                                } else {
                                                  final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                }

                                             },
                                              child:

                                            Container(
                                              // padding: EdgeInsets.only(top: 0),
                                                child: Text("Ward Photos*",
                                                    style: TextStyle(
                                                        color:  Colors.black,
                                                         fontWeight: FontWeight.bold,
                                                        fontSize: MediaQuery.of(context).size.height * 0.024))),
                                          ),
                                          ),


                                          Expanded(
                                            flex: 1,
                                            child: GestureDetector(
                                              onTap: () async {
                                                if (DIP != "0"){
                                                  setState(() {
                                                    bannerclicked = "clicked";
                                                    progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                    DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', DIP_Status ?? '', "Drug / Injection vial photos");
                                                  });
                                                } else {
                                                  final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                }

                                                // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                              },
                                              child:

                                            Container(
                                              // padding: EdgeInsets.only(top: 0),
                                                child: Text("Drug / Injection vial photos*",
                                                    style: TextStyle(
                                                        color:  Colors.black,
                                                         fontWeight: FontWeight.bold,
                                                        fontSize: MediaQuery.of(context).size.height * 0.024))),
                                          ),
                                          ),



                                          Expanded(
                                            flex: 1,
                                            child: GestureDetector(
                                              onTap: () async {
                                                if (DP != "0"){
                                                  setState(() {
                                                    bannerclicked = "clicked";
                                                    progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                    DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', DP_Status ?? '', "Discharge Photos*");
                                                  });
                                                } else {
                                                  final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                }
                                              },
                                              child:

                                            Container(
                                              // padding: EdgeInsets.only(top: 0),
                                                child: Text("Discharge Photos*",
                                                    style: TextStyle(
                                                        color:  Colors.black,
                                                         fontWeight: FontWeight.bold,
                                                        fontSize: MediaQuery.of(context).size.height * 0.024))),
                                          ),
                                          ),




                                          Expanded(
                                            flex: 1,
                                            child: GestureDetector(
                                              onTap: () async {
                                                if (PSP != "0"){
                                                  setState(() {
                                                    bannerclicked = "clicked";
                                                    progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                    DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', PSP_Status ?? '',"Post operative scar photos/Wound heal photos*");
                                                  });
                                                } else {
                                                  final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                }
                                              },
                                              child:

                                              Container(
                                                // padding: EdgeInsets.only(top: 0),
                                                  child: Text("Post operative scar photos/Wound heal photos*",
                                                      style: TextStyle(
                                                          color:  Colors.black,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: MediaQuery.of(context).size.height * 0.024))),
                                            ),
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

                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[


                                          Expanded(
                                            flex: 1,
                                            child:

                                            GestureDetector(
                                              onTap: () async {

                                                if (OB != "0"){
                                                  setState(() {
                                                    bannerclicked = "clicked";
                                                    progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                    DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', OB_Status ?? '', "Photo taken at Kiosk/On Bed*" );
                                                  });
                                                } else {
                                                  final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                }

                                              },
                                              child:Container(
                                              // alignment: Alignment.centerLeft,
                                              // padding: EdgeInsets.only(top: 0),
                                                child: Text(
                                                  OB != null
                                                      ? ": ${OB}"
                                                      : ": NA",
                                                  style: TextStyle(
                                                      color: Colors.blue,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: MediaQuery.of(context).size.height * 0.022),
                                                  overflow:
                                                  TextOverflow.ellipsis,
                                                )),
                                          ),
                                          ),




                                          Expanded(
                                            flex: 1,
                                            child:
                                            GestureDetector(
                                              onTap: () async {

                                                if (IOP != "0"){
                                                  setState(() {
                                                    bannerclicked = "clicked";
                                                    progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                    DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', IOP_Status ?? '', "Intra OP Photos*");
                                                  });
                                                } else {
                                                  final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                }



                                                // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                              },
                                              child:

                                            Container(
                                              // alignment: Alignment.centerLeft,
                                              // padding: EdgeInsets.only(bottom: 0),
                                                child: Text(
                                                    IOP != null
                                                        ? ": ${IOP}"
                                                        : ": NA",
                                                    overflow: TextOverflow
                                                        .ellipsis,
                                                    style: TextStyle(
                                                        color:Colors.blue,
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: MediaQuery.of(context).size.height * 0.022))),
                                          ),
                                          ),




                                          Expanded(
                                            flex: 1,
                                            child:
                                            GestureDetector(
                                              onTap: () async {

                                                if (ICUP != "0"){
                                                  setState(() {
                                                    bannerclicked = "clicked";
                                                    progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                    DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', ICUP_Status ?? '', "ICU/ICU with ventilator photos*");
                                                  });
                                                } else {
                                                  final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                }

                                                // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                              },
                                              child:

                                            Container(
                                              // padding: EdgeInsets.only(bottom: 0),
                                                child: Text(
                                                    ICUP != null
                                                        ? ": ${ICUP}"
                                                        : ": NA",
                                                    overflow: TextOverflow
                                                        .ellipsis,
                                                    style: TextStyle(
                                                        color: Colors.blue,
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: MediaQuery.of(context).size.height * 0.022))),
                                          ),
                                          ),





                                          Expanded(
                                            child:
                                            GestureDetector(
                                              onTap: () async {

                                                if (SDW != "0"){
                                                  setState(() {
                                                    bannerclicked = "clicked";
                                                    progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                    DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', SDW_Status ?? '', "Stepdown ward*" );
                                                  });
                                                } else {
                                                  final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                }


                                                // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                              },
                                              child:

                                            Container(
                                                  // alignment: Alignment.centerLeft,
                                              // padding: EdgeInsets.only(top: 0),
                                                child: Text(
                                                  SDW != null
                                                      ? ": ${SDW}"
                                                      : ": NA",
                                                  style: TextStyle(
                                                      color: Colors.blue,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: MediaQuery.of(context).size.height * 0.022),
                                                  overflow:
                                                  TextOverflow.ellipsis,
                                                )),
                                          ),
                                          ),





                                          Expanded(

                                            flex: 1,
                                            child:
                                            GestureDetector(
                                              onTap: () async {


                                                if (WP != "0"){
                                                  setState(() {
                                                    bannerclicked = "clicked";
                                                    progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                    DoAPICallForFullMedcoPatientDetailsList(hospId ?? ''  , WP_Status ?? '', "Ward Photos*");
                                                  });
                                                } else {
                                                  final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                }




                                                // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                              },
                                              child:

                                            Container(
                                              // alignment: Alignment.centerLeft,
                                              // padding: EdgeInsets.only(bottom: 0),
                                                child: Text(
                                                    WP != null
                                                        ? ": ${WP}"
                                                        : ": NA",
                                                    overflow: TextOverflow
                                                        .ellipsis,
                                                    style: TextStyle(
                                                        color: Colors.blue,
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: MediaQuery.of(context).size.height * 0.022))),
                                          ),
                                          ),








                                          Expanded(

                                            flex: 1,
                                            child:

                                            GestureDetector(
                                              onTap: () async {

                                                if (DIP != "0"){
                                                  setState(() {
                                                    bannerclicked = "clicked";
                                                    progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                    DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', DIP_Status ?? '', "Drug / Injection vial photos " );
                                                  });
                                                } else {
                                                  final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                }

                                                // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                              },
                                              child:

                                            Container(
                                              // alignment: Alignment.centerLeft,
                                              // padding: EdgeInsets.only(bottom: 0),
                                                child: Text(
                                                    DIP != null
                                                        ? ": ${DIP}"
                                                        : ": NA",
                                                    overflow: TextOverflow
                                                        .ellipsis,
                                                    style: TextStyle(
                                                        color:Colors.blue,
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: MediaQuery.of(context).size.height * 0.022))),
                                          ),
                                          ),


                                          Expanded(

                                            flex: 1,
                                            child:
                                            GestureDetector(
                                              onTap: () async {


                                                if (DP != "0"){
                                                  setState(() {
                                                    bannerclicked = "clicked";
                                                    progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                    DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', DP_Status ?? '', "Discharge Photos*");
                                                  });
                                                } else {
                                                  final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                }

                                                // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                              },
                                              child:

                                            Container(
                                              // alignment: Alignment.centerLeft,
                                              // padding: EdgeInsets.only(bottom: 0),
                                                child: Text(
                                                    DP != null
                                                        ? ": ${DP}"
                                                        : ": NA",
                                                    overflow: TextOverflow
                                                        .ellipsis,
                                                    style: TextStyle(
                                                        color:Colors.blue,
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: MediaQuery.of(context).size.height * 0.022))),
                                          ),
                                          ),




                                          Expanded(

                                            flex: 1,
                                            child:
                                            GestureDetector(
                                              onTap: () async {


                                                if (PSP != "0"){
                                                  setState(() {
                                                    bannerclicked = "clicked";
                                                    progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                    DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', PSP_Status ?? '', "Post operative scar photos/Wound heal photos*" );
                                                  });
                                                } else {
                                                  final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                }

                                                // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                              },
                                              child:

                                              Container(
                                                // alignment: Alignment.centerLeft,
                                                // padding: EdgeInsets.only(bottom: 0),
                                                  child: Text(
                                                      PSP != null
                                                          ? ": ${PSP}"
                                                          : ": NA",
                                                      overflow: TextOverflow
                                                          .ellipsis,
                                                      style: TextStyle(
                                                          color:Colors.blue,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: MediaQuery.of(context).size.height * 0.022))),
                                            ),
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

                        ),
                      ),






                        // For Medical




                      Visibility(
                        visible: myspecialitytypeval == "medical"
                            ? true
                            : false,
                        child:
                        GestureDetector(

                          onTap: () async {
                          },
                          child:
                          Container(
                            margin: EdgeInsets.only(
                              bottom: MediaQuery.of(context).size.height * 0.010,
                              top: MediaQuery.of(context).size.height * 0.005,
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
                                      Colors.white60,
                                      Colors.white70
                                    ])),
                            child:
                            Card(
                              color: Colors.white,
                              // color: Colors.blueGrey[50],
                              // color:    [Colors.green[400], Colors.green[300]],
                              child:
                              Container(
                                padding:  EdgeInsets.only(
                                    left: MediaQuery.of(context).size.height * 0.005,
                                    top : MediaQuery.of(context).size.height * 0.015,
                                    right: MediaQuery.of(context).size.height * 0.00,
                                    bottom:  MediaQuery.of(context).size.height * 0.0),
                                height: SizeConfig.blockSizeVertical * 42,
                                // flex: 3,
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceAround,
                                  children: <Widget>[

                                    Expanded(

                                      flex: 9,
                                      child: Container(
                                        // padding: const EdgeInsets.only(left: 10),
                                        // height: 150,
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: <Widget>[



                                            Expanded(
                                              flex: 1,
                                              child:
                                              GestureDetector(
                                                onTap: () async {
                                                  if (OB != "0"){
                                                    setState(() {
                                                      bannerclicked = "clicked";
                                                      progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                      DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', OB_Status ?? '', "Photos taken at Kiosk/On Bed*" );
                                                    });
                                                  } else {
                                                    final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                  }

                                                  // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                                },
                                                child:
                                                Container(
                                                  // padding: EdgeInsets.only(top: 0),
                                                    child: Text("Photos taken at Kiosk/On Bed*",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                             fontWeight: FontWeight.bold,
                                                            fontSize: MediaQuery.of(context).size.height * 0.024))),
                                              ),
                                            ),







                                            Expanded(
                                              flex: 1,
                                              child:
                                              GestureDetector(
                                                onTap: () async {
                                                },
                                                child:
                                                Container(
                                                  // padding: EdgeInsets.only(top: 0),
                                                    child: Text("Daily On Bed Photo*",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                             fontWeight: FontWeight.bold,
                                                            fontSize: MediaQuery.of(context).size.height * 0.024))),
                                              ),
                                            ),






                                            Expanded(
                                              flex: 1,
                                              child: GestureDetector(
                                                onTap: () async {
                                                  if (ICUP != "0"){
                                                    setState(() {
                                                      bannerclicked = "clicked";
                                                      progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                      DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', ICUP_Status ?? '', "ICU/ICU with ventilator photos*");
                                                    });
                                                  } else {
                                                    final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                  }

                                                },
                                                child:
                                                Container(
                                                  // padding: EdgeInsets.only(bottom: 0),
                                                    child: Text("ICU/ICU with ventilator photos*",
                                                        style: TextStyle(
                                                            color:  Colors.black,
                                                            // fontWeight: FontWeight.bold,
                                                            fontSize: MediaQuery.of(context).size.height * 0.026))),
                                              ),
                                            ),









                                              Expanded(
                                                flex: 1,
                                                child: GestureDetector(
                                                  onTap: () async {

                                                    if (WP != "0"){
                                                      setState(() {
                                                        bannerclicked = "clicked";
                                                        progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                        DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', WP_Status ?? '', "Ward Photos*");
                                                      });
                                                    } else {
                                                      final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                    }

                                                  },
                                                  child:

                                                  Container(
                                                    // padding: EdgeInsets.only(top: 0),
                                                      child: Text("Ward Photos*",
                                                          style: TextStyle(
                                                              color:  Colors.black,
                                                              // fontWeight: FontWeight.bold,
                                                              fontSize: MediaQuery.of(context).size.height * 0.026))),
                                                ),
                                              ),




                                              Expanded(
                                                flex: 1,
                                                child: GestureDetector(
                                                  onTap: () async {
                                                    if (DIP != "0"){
                                                      setState(() {
                                                        bannerclicked = "clicked";
                                                        progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                        DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', DIP_Status ?? '', "Drug / Injection vial photos");
                                                      });
                                                    } else {
                                                      final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                    }

                                                    // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                                  },
                                                  child:

                                                  Container(
                                                    // padding: EdgeInsets.only(top: 0),
                                                      child: Text("Drug / Injection vial photos",
                                                          style: TextStyle(
                                                              color:  Colors.black,
                                                              fontWeight: FontWeight.bold,
                                                              fontSize: MediaQuery.of(context).size.height * 0.024))),
                                                ),
                                              ),


                                           /* Expanded(
                                              flex: 1,
                                              child: GestureDetector(
                                                onTap: () async {
                                                  if (PSP != null){
                                                    setState(() {
                                                      bannerclicked = "clicked";
                                                      progressDialog.showMaterial(title: "Loading Data", message: "Please wait");
                                                      DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', PSP_Status ?? '');
                                                    });
                                                  } else {
                                                    final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                  }
                                                },
                                                child:

                                                Container(
                                                  // padding: EdgeInsets.only(top: 0),
                                                    child: Text("Post operative scar photos/Wound heal photos*",
                                                        style: TextStyle(
                                                            color:  Colors.black,
                                                            fontWeight: FontWeight.bold,
                                                            fontSize: MediaQuery.of(context).size.height * 0.024))),
                                              ),
                                            ),*/




                                            Expanded(
                                              flex: 1,
                                              child: GestureDetector(
                                                onTap: () async {
                                                  if (DP != "0"){
                                                    setState(() {
                                                      bannerclicked = "clicked";
                                                      progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                      DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', DP_Status ?? '', "Discharge Photos*");
                                                    });
                                                  } else {
                                                    final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                  }
                                                },
                                                child:

                                                Container(
                                                  // padding: EdgeInsets.only(top: 0),
                                                    child: Text("Discharge Photos*",
                                                        style: TextStyle(
                                                            color:  Colors.black,
                                                            fontWeight: FontWeight.bold,
                                                            fontSize: MediaQuery.of(context).size.height * 0.024))),
                                              ),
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

                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: <Widget>[


                                            Expanded(
                                              flex: 1,
                                              child:

                                              GestureDetector(
                                                onTap: () async {

                                                  if (OB != "0"){
                                                    setState(() {
                                                      bannerclicked = "clicked";
                                                      progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                      DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', OB_Status ?? '', "Photo taken at Kiosk/On Bed*" );
                                                    });
                                                  } else {
                                                    final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                  }

                                                },
                                                child:Container(
                                                  // alignment: Alignment.centerLeft,
                                                  // padding: EdgeInsets.only(top: 0),
                                                    child: Text(
                                                      OB != null
                                                          ? ": ${OB}"
                                                          : ": NA",
                                                      style: TextStyle(
                                                          color: Colors.blue,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: MediaQuery.of(context).size.height * 0.022),
                                                      overflow:
                                                      TextOverflow.ellipsis,
                                                    )),
                                              ),
                                            ),


                                            Expanded(
                                              flex: 1,
                                              child:

                                              GestureDetector(
                                                onTap: () async {

                                                },
                                                child:Container(
                                                  // alignment: Alignment.centerLeft,
                                                  // padding: EdgeInsets.only(top: 0),
                                                    child: Text(
                                                      "",
                                                      style: TextStyle(
                                                          color: Colors.blue[900],
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: MediaQuery.of(context).size.height * 0.022),
                                                      overflow:
                                                      TextOverflow.ellipsis,
                                                    )),
                                              ),
                                            ),







                                            Expanded(
                                              flex: 1,
                                              child:
                                              GestureDetector(
                                                onTap: () async {

                                                  if (ICUP != "0"){
                                                    setState(() {
                                                      bannerclicked = "clicked";
                                                      progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                      DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', ICUP_Status ?? '', "ICU/ICU with ventilator photos*	");
                                                    });
                                                  } else {
                                                    final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                  }

                                                  // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                                },
                                                child:

                                                Container(
                                                  // padding: EdgeInsets.only(bottom: 0),
                                                    child: Text(
                                                        ICUP != null
                                                            ? ": ${ICUP}"
                                                            : ": NA",
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: TextStyle(
                                                            color: Colors.blue,
                                                            fontWeight: FontWeight.bold,
                                                            fontSize: MediaQuery.of(context).size.height * 0.022))),
                                              ),
                                            ),










                                              Expanded(

                                                flex: 1,
                                                child:
                                                GestureDetector(
                                                  onTap: () async {


                                                    if (WP != "0"){
                                                      setState(() {
                                                        bannerclicked = "clicked";
                                                        progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                        DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', WP_Status ?? '', "Ward Photos*" );
                                                      });
                                                    } else {
                                                      final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                    }




                                                    // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                                  },
                                                  child:

                                                  Container(
                                                    // alignment: Alignment.centerLeft,
                                                    // padding: EdgeInsets.only(bottom: 0),
                                                      child: Text(
                                                          WP != null
                                                              ? ": ${WP}"
                                                              : ": NA",
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: TextStyle(
                                                              color: Colors.blue,
                                                              fontWeight: FontWeight.bold,
                                                              fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                ),
                                              ),








                                              Expanded(

                                                flex: 1,
                                                child:

                                                GestureDetector(
                                                  onTap: () async {

                                                    if (DIP != "0"){
                                                      setState(() {
                                                        bannerclicked = "clicked";
                                                        progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                        DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', DIP_Status ?? '', "Drug / Injection vial photos");
                                                      });
                                                    } else {
                                                      final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                    }

                                                    // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                                  },
                                                  child:

                                                  Container(
                                                    // alignment: Alignment.centerLeft,
                                                    // padding: EdgeInsets.only(bottom: 0),
                                                      child: Text(
                                                          DIP != null
                                                              ? ": ${DIP}"
                                                              : ": NA",
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: TextStyle(
                                                              color: Colors.blue,
                                                              fontWeight: FontWeight.bold,
                                                              fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                ),
                                              ),



                                            Expanded(

                                              flex: 1,
                                              child:
                                              GestureDetector(
                                                onTap: () async {


                                                  if (DP != "0"){
                                                    setState(() {
                                                      bannerclicked = "clicked";
                                                      progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                      DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', DP_Status ?? '', "Discharge Photos*" );
                                                    });
                                                  } else {
                                                    final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                  }

                                                  // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                                },
                                                child:

                                                Container(
                                                  // alignment: Alignment.centerLeft,
                                                  // padding: EdgeInsets.only(bottom: 0),
                                                    child: Text(
                                                        DP != null
                                                            ? ": ${DP}"
                                                            : ": NA",
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: TextStyle(
                                                            color: Colors.blue,
                                                            fontWeight: FontWeight.bold,
                                                            fontSize: MediaQuery.of(context).size.height * 0.022))),
                                              ),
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

                        ),
                      ),





         // For Surgical





                      Visibility(
                        visible: myspecialitytypeval == "surgical"
                            ? true
                            : false,
                        child:

                        GestureDetector(

                          onTap: () async {
                          },
                          child:
                          Container(
                            margin: EdgeInsets.only(
                              bottom: MediaQuery.of(context).size.height * 0.010,
                              top: MediaQuery.of(context).size.height * 0.005,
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
                                      Colors.white60,
                                      Colors.white70
                                    ])),
                            child:
                            Card(
                              color: Colors.white,
                              // color: Colors.blueGrey[50],
                              // color:    [Colors.green[400], Colors.green[300]],
                              child:
                              Container(
                                padding:  EdgeInsets.only(
                                    left: MediaQuery.of(context).size.height * 0.005,
                                    top : MediaQuery.of(context).size.height * 0.015,
                                    right: MediaQuery.of(context).size.height * 0.00,
                                    bottom:  MediaQuery.of(context).size.height * 0.0),
                                height: SizeConfig.blockSizeVertical * 42,
                                // flex: 3,
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceAround,
                                  children: <Widget>[

                                    Expanded(

                                      flex: 9,
                                      child: Container(
                                        // padding: const EdgeInsets.only(left: 10),
                                        // height: 150,
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: <Widget>[



                                            Expanded(
                                              flex: 1,
                                              child:
                                              GestureDetector(
                                                onTap: () async {
                                                  if (OB != "0"){
                                                    setState(() {
                                                      bannerclicked = "clicked";
                                                      progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                      DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', OB_Status ?? '', "Photos taken at Kiosk/On Bed*" );
                                                    });
                                                  } else {
                                                    final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                  }

                                                  // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                                },
                                                child:
                                                Container(
                                                  // padding: EdgeInsets.only(top: 0),
                                                    child: Text("Photos taken at Kiosk/On Bed*",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontWeight: FontWeight.bold,
                                                            fontSize: MediaQuery.of(context).size.height * 0.024))),
                                              ),
                                            ),





                                              Expanded(
                                                flex: 1,
                                                child:GestureDetector(
                                                  onTap: () async {
                                                    if (IOP != "0"){
                                                      setState(() {
                                                        bannerclicked = "clicked";
                                                        progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                        DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', IOP_Status ?? '', "Intra OP Photos*");
                                                      });
                                                    } else {
                                                      final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                    }

                                                    // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                                  },
                                                  child:
                                                  Container(
                                                    // padding: EdgeInsets.only(top: 0),
                                                      child: Text("Intra OP Photos*",
                                                          style: TextStyle(
                                                              color: Colors.black,
                                                              fontWeight: FontWeight.bold,
                                                              fontSize: MediaQuery.of(context).size.height * 0.024))),
                                                ),
                                              ),



                                            Expanded(
                                              flex: 1,
                                              child: GestureDetector(
                                                onTap: () async {
                                                  if (ICUP != "0"){
                                                    setState(() {
                                                      bannerclicked = "clicked";
                                                      progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                      DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', ICUP_Status ?? '', "ICU/ICU with ventilator photos*");
                                                    });
                                                  } else {
                                                    final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                  }

                                                },
                                                child:
                                                Container(
                                                  // padding: EdgeInsets.only(bottom: 0),
                                                    child: Text("ICU/ICU with ventilator photos*",
                                                        style: TextStyle(
                                                            color:  Colors.black,
                                                            fontWeight: FontWeight.bold,
                                                            fontSize: MediaQuery.of(context).size.height * 0.024))),
                                              ),
                                            ),






                                              Expanded(
                                                flex: 1,
                                                child: GestureDetector(
                                                  onTap: () async {
                                                    if (SDW != "0"){
                                                      setState(() {
                                                        bannerclicked = "clicked";
                                                        progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                        DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', SDW_Status ?? '', "Stepdown ward*");
                                                      });
                                                    } else {
                                                      final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                    }
                                                  },
                                                  child:

                                                  Container(
                                                    // padding: EdgeInsets.only(top: 0),
                                                      child: Text("Stepdown ward*",
                                                          style: TextStyle(
                                                              color:  Colors.black,
                                                              fontWeight: FontWeight.bold,
                                                              fontSize: MediaQuery.of(context).size.height * 0.024))),
                                                ),
                                              ),



                                            Expanded(
                                              flex: 1,
                                              child: GestureDetector(
                                                onTap: () async {
                                                  if (DP != "0"){
                                                    setState(() {
                                                      bannerclicked = "clicked";
                                                      progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                      DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', DP_Status ?? '', "Discharge Photos*");
                                                    });
                                                  } else {
                                                    final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                  }
                                                },
                                                child:

                                                Container(
                                                  // padding: EdgeInsets.only(top: 0),
                                                    child: Text("Discharge Photos*",
                                                        style: TextStyle(
                                                            color:  Colors.black,
                                                            fontWeight: FontWeight.bold,
                                                            fontSize: MediaQuery.of(context).size.height * 0.024))),
                                              ),
                                            ),



                                            Expanded(
                                              flex: 1,
                                              child: GestureDetector(
                                                onTap: () async {
                                                  if (PSP != "0"){
                                                    setState(() {
                                                      bannerclicked = "clicked";
                                                      progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                      DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', PSP_Status ?? '', "Post operative scar photos/Wound heal photos*");
                                                    });
                                                  } else {
                                                    final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                  }
                                                },
                                                child:

                                                Container(
                                                  // padding: EdgeInsets.only(top: 0),
                                                    child: Text("Post operative scar photos/Wound heal photos*",
                                                        style: TextStyle(
                                                            color:  Colors.black,
                                                            fontWeight: FontWeight.bold,
                                                            fontSize: MediaQuery.of(context).size.height * 0.024))),
                                              ),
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

                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: <Widget>[


                                            Expanded(
                                              flex: 1,
                                              child:

                                              GestureDetector(
                                                onTap: () async {

                                                  if (OB != "0"){
                                                    setState(() {
                                                      bannerclicked = "clicked";
                                                      progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                      DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', OB_Status ?? '', "Photo taken at Kiosk/On Bed*"  );
                                                    });
                                                  } else {
                                                    final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                  }

                                                },
                                                child:Container(
                                                  // alignment: Alignment.centerLeft,
                                                  // padding: EdgeInsets.only(top: 0),
                                                    child: Text(
                                                      OB != null
                                                          ? ": ${OB}"
                                                          : ": NA",
                                                      style: TextStyle(
                                                          color: Colors.blue,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: MediaQuery.of(context).size.height * 0.022),
                                                      overflow:
                                                      TextOverflow.ellipsis,
                                                    )),
                                              ),
                                            ),







                                              Expanded(
                                                flex: 1,
                                                child:
                                                GestureDetector(
                                                  onTap: () async {

                                                    if (IOP != "0"){
                                                      setState(() {
                                                        bannerclicked = "clicked";
                                                        progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                        DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', IOP_Status ?? '', "Intra OP Photos*");
                                                      });
                                                    } else {
                                                      final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                    }



                                                    // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                                  },
                                                  child:

                                                  Container(
                                                    // alignment: Alignment.centerLeft,
                                                    // padding: EdgeInsets.only(bottom: 0),
                                                      child: Text(
                                                          IOP != null
                                                              ? ": ${IOP}"
                                                              : ": NA",
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: TextStyle(
                                                              color:Colors.blue,
                                                              fontWeight: FontWeight.bold,
                                                              fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                ),
                                              ),



                                            Expanded(
                                              flex: 1,
                                              child:
                                              GestureDetector(
                                                onTap: () async {

                                                  if (ICUP != "0"){
                                                    setState(() {
                                                      bannerclicked = "clicked";
                                                      progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                      DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', ICUP_Status ?? '', "ICU/ICU with ventilator photos*");
                                                    });
                                                  } else {
                                                    final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                  }

                                                  // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                                },
                                                child:

                                                Container(
                                                  // padding: EdgeInsets.only(bottom: 0),
                                                    child: Text(
                                                        ICUP != null
                                                            ? ": ${ICUP}"
                                                            : ": NA",
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: TextStyle(
                                                            color: Colors.blue,
                                                            fontWeight: FontWeight.bold,
                                                            fontSize: MediaQuery.of(context).size.height * 0.022))),
                                              ),
                                            ),






                                              Expanded(
                                                child:
                                                GestureDetector(
                                                  onTap: () async {

                                                    if (SDW != "0"){
                                                      setState(() {
                                                        bannerclicked = "clicked";
                                                        progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                        DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', SDW_Status ?? '', "Stepdown ward*");
                                                      });
                                                    } else {
                                                      final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                    }


                                                    // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                                  },
                                                  child:

                                                  Container(
                                                    // alignment: Alignment.centerLeft,
                                                    // padding: EdgeInsets.only(top: 0),
                                                      child: Text(
                                                        SDW != null
                                                            ? ": ${SDW}"
                                                            : ": NA",
                                                        style: TextStyle(
                                                            color: Colors.blue,
                                                            fontWeight: FontWeight.bold,
                                                            fontSize: MediaQuery.of(context).size.height * 0.022),
                                                        overflow:
                                                        TextOverflow.ellipsis,
                                                      )),
                                                ),
                                              ),




                                            Expanded(

                                              flex: 1,
                                              child:
                                              GestureDetector(
                                                onTap: () async {


                                                  if (DP != "0"){
                                                    setState(() {
                                                      bannerclicked = "clicked";
                                                      progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                      DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', DP_Status ?? '', "Discharge Photos*" );
                                                    });
                                                  } else {
                                                    final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                  }

                                                  // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                                },
                                                child:

                                                Container(
                                                  // alignment: Alignment.centerLeft,
                                                  // padding: EdgeInsets.only(bottom: 0),
                                                    child: Text(
                                                        DP != null
                                                            ? ": ${DP}"
                                                            : ": NA",
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: TextStyle(
                                                            color: Colors.blue,
                                                            fontWeight: FontWeight.bold,
                                                            fontSize: MediaQuery.of(context).size.height * 0.022))),
                                              ),
                                            ),




                                            Expanded(

                                              flex: 1,
                                              child:
                                              GestureDetector(
                                                onTap: () async {


                                                  if (PSP != "0"){
                                                    setState(() {
                                                      bannerclicked = "clicked";
                                                      progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                      DoAPICallForFullMedcoPatientDetailsList(hospId ?? '', PSP_Status ?? '', "Post operative scar photos/Wound heal photos*");
                                                    });
                                                  } else {
                                                    final snackBar = SnackBar(content: Text("Records not available"), backgroundColor: Colors.red,);
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                  }

                                                  // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                                                },
                                                child:

                                                Container(
                                                  // alignment: Alignment.centerLeft,
                                                  // padding: EdgeInsets.only(bottom: 0),
                                                    child: Text(
                                                        PSP != null
                                                            ? ": ${PSP}"
                                                            : ": NA",
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: TextStyle(
                                                            color: Colors.blue,
                                                            fontWeight: FontWeight.bold,
                                                            fontSize: MediaQuery.of(context).size.height * 0.022))),
                                              ),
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

                        ),
                      ),




















                      ],

                    ),
                  )
        ),

    );
  }






  void DoAPICallForFullMedcoPatientDetailsList(String  hospitalidsend, String statuscodeval, String statustextval) {

    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {

        var user = await apiService.getMedcoPatientVistList("$loadmoreval" , hospitalidsend, statuscodeval , patientId != null ? patientId! : "" );

        try {
          if (user.getmedcopatientdetaillist.isEmpty) {
            setState(() {

              getmedcopatientdetaillistwithoutstas = user.getmedcopatientdetaillist;

              //for search
              for (int i = 0; i < getmedcopatientdetaillistwithoutstas.length; i++) {
                setState(() {
                  medcoPtientListaftersearch.add(getmedcopatientdetaillistwithoutstas[i]);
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
        setState(() {
          getmedcopatientdetaillistwithoutstas = user.getmedcopatientdetaillist;

          //for search
          for (int i = 0; i < getmedcopatientdetaillistwithoutstas.length; i++) {
            setState(() {
              medcoPtientListaftersearch.add(getmedcopatientdetaillistwithoutstas[i]);
            });
          }

        });
        progressDialog?.dismiss();

        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (BuildContext context) {
              return MedicoPatientVisitScreen2nd(user.getmedcopatientdetaillist, hospitalidsend, statuscodeval, statustextval, patientId != null ? patientId! : "" );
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

















  void DoAPICallForDropDown() {

    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {

        progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");

            var user = await apiService.getMedcoPatientVistMainDetails(myspecialitytypeval);


              if (user.hospId != null) {
                setState(() {
                  hospId = user.hospId;
                  hospName = user.hospName;
                  patientId = user.PatientId;

                  OB_Status = user.OB_Status;
                  IOP_Status = user.IOP_Status;
                  ICUP_Status = user.ICUP_Status;
                  SDW_Status = user.SDW_Status;
                  WP_Status = user.WP_Status;
                  DIP_Status = user.DIP_Status;
                  DP_Status = user.DP_Status;
                  PSP_Status = user.PSP_Status;
                  OB = user.OB;
                  IOP = user.IOP;
                  ICUP = user.ICUP;
                  SDW = user.SDW;
                  WP = user.WP;
                  DIP = user.DIP;
                  DP = user.DP;
                  PSP = user.PSP;
                });
                progressDialog?.dismiss();
               /* final snackBar = SnackBar(content: Text(" Data Found"));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
                */
              }

              else {

              String errormessage = user.message;
              if (errormessage.isNotEmpty) {
                progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(errormessage));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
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




















  void DoAPICallForSearch() {

    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {

        print(searchEditTextController.text);

        if(searchEditTextController.text == "" || searchEditTextController.text == null){
          final snackBar = SnackBar(content: Text("Please Enter Case/Patient Id"), backgroundColor: Colors.red,);
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }

        else if(searchEditTextController.text.length <= 4){
          final snackBar = SnackBar(content: Text("Please Enter Valid  Case/Patient Id"), backgroundColor: Colors.red,);
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
        else {


          progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");

          var user = await apiService.getMedcoPatientVistMainDetailsSearch(_selectcardtypevaluesend, searchEditTextController.text , myspecialitytypeval);


          if (user.hospId != null) {
            setState(() {
              hospId = user.hospId;
              hospName = user.hospName;
              patientId = user.PatientId;

              OB_Status = user.OB_Status;
              IOP_Status = user.IOP_Status;
              ICUP_Status = user.ICUP_Status;
              SDW_Status = user.SDW_Status;
              WP_Status = user.WP_Status;
              DIP_Status = user.DIP_Status;
              DP_Status = user.DP_Status;
              PSP_Status = user.PSP_Status;
              OB = user.OB;
              IOP = user.IOP;
              ICUP = user.ICUP;
              SDW = user.SDW;
              WP = user.WP;
              DIP = user.DIP;
              DP = user.DP;
              PSP = user.PSP;
            });
            progressDialog?.dismiss();
            /* final snackBar = SnackBar(content: Text(" Data Found"));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
                */

          }

          else {
            String errormessage = user.message;
            if (errormessage.isNotEmpty) {
              progressDialog?.dismiss();
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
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





}
