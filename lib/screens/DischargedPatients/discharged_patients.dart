




import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysr_mithra/NamBedPatientVisit/nam_bed_patientvisitnew2nd.dart';
import 'package:ysr_mithra/models/dischargedpatientslistmain.dart';
import 'package:ysr_mithra/models/onbed_patient_visit_details_main.dart';
import 'package:ysr_mithra/models/onbed_patientdetails_list_main.dart';
import 'package:ysr_mithra/models/onbedpatients_detailsmain.dart';
import 'package:ysr_mithra/models/patientsdischarge_detailmain.dart';
import 'package:ysr_mithra/screens/DischargedPatients/discharge_patient2nd.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';


class DischargedPatientsScreen extends StatefulWidget {
  int selectedIndex = 0;

  @override
  _DischargedPatientsScreenState createState() => _DischargedPatientsScreenState();
}

class _DischargedPatientsScreenState extends State<DischargedPatientsScreen> {
  int _selectedIndex = 0;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();

  APIService apiService = new APIService();
  CustomAlert customalert = new CustomAlert();
  ExceptionHandle excep = ExceptionHandle();
  ConnectivityService connectivityservice = new ConnectivityService();
  List<OnBedPatientVisitDetails> onBedPatientvisitdetails = [];
  OnBedPatientVisitDetails _onBedPatientVisitDetailssub = new OnBedPatientVisitDetails();
  DischargePatientDetailsMain? dischargePtientMain;

  String? dischargeDateval;
  String? dischargeDatevalsend;
  String? dischargeLettertobeGivenval;
  String? dischargePatientval;
  String? dischargeLetterGivenval;
  String bannerclicked = "";

  String? ErrorMessage;

  ProgressDialog? progressDialog;


  List<DischargedPatientDetailsList> getdischargedpatientdetaillistwithoutstas = [];
  List<DischargedPatientDetailsList> dischargedPtientListaftersearch = [];
  DateTime selectedreferrralDate = DateTime.now();

  int loadmoreval = 0;




  @override
  void initState() {
    getSharedPrefs();
    super.initState();
  }


  Future getSharedPrefs() async {
    DoAPICallForDischargedPatients();
  }


  Future getDischargedpatentsdetailswithdate(String seldateval) async {
    DoAPICallForDischargedPatientswithdate(seldateval);
  }


  Future<void> _selectreportingDate(BuildContext context) async {

    DateTime selectedDateforreport = DateTime.now();

    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedreferrralDate,
        // firstDate: DateTime(yearintforreport, monthintforreport, dayintforreport),
         firstDate: DateTime(1947, 8, 15),
        // lastDate: DateTime(2101));
       lastDate: selectedDateforreport

    );
    if (picked != null && picked != selectedreferrralDate)
      setState(() {

        selectedreferrralDate = picked;
        // String formattedDate = DateFormat('yyyy-MM-dd').format(picked);
        String formattedDate = DateFormat('dd-MM-yyyy').format(picked);
        dischargeDateval = formattedDate;



        String formattedDatesend = DateFormat('dd/MM/yyyy').format(picked);
        dischargeDatevalsend = formattedDatesend;


        getDischargedpatentsdetailswithdate(dischargeDateval ?? '');

      });
  }



  @override
  Widget build(BuildContext context) {

    progressDialog = ProgressDialog(context: context, barrierDismissible: false);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("Discharged Patients"), centerTitle: true,
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
          ]
        /*actions: <Widget>[
            IconButton(
                icon: Icon(
                  Icons.logout,
                ),
                onPressed: () async {
                  prefs = await SharedPreferences.getInstance();
                  prefs.setString('check_loggedin', "NO");
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (BuildContext context) => LoginScreen(),
                    ),
                        (Route route) => false,
                  );
                }),
          ]*/
      ),
      body:


      Material(
          child:









          /*
          FutureBuilder<dynamic>(
            future: apiService.getDischargedPatientsMainDetails(),
            builder: (context, snapshot) {
              if (snapshot.hasData) {

                try {
                  if (snapshot.data.dischargeDate != null ) {

                    // if (snapshot.data.OnBedPatient.isEmpty) {

                    dischargePtientMain = snapshot.data;
                    dischargeDateval = dischargePtientMain.dischargeDate;
                    dischargeLettertobeGivenval = dischargePtientMain.dischargeLettertobeGiven;
                    dischargePatientval = dischargePtientMain.dischargePatient;
                    dischargeLetterGivenval = dischargePtientMain.dischargeLetterGiven;

                    *//* onbedPtientListMain = snapshot.data;
                      onbedPtientList = onbedPtientListMain.onBedList;*//*

                    *//*  onbedPtientListMain = snapshot.data;
                  onbedPtientList = onbedPtientListMain.getonbedpatientdetaillist;*//*
                  }
                } catch (_) {

                  if (snapshot.data.message != null) {
                    ErrorMessage = snapshot.data.message;
                    Fluttertoast.showToast(msg: ErrorMessage, toastLength: Toast.LENGTH_LONG);

                    *//* final snackBar = SnackBar(content: Text(excep.message));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                  *//*
                    return Container();
                  } else {
                    customalert.showError(context);
                    return Container();
                  }
                }

                dischargePtientMain = snapshot.data;
                dischargeDateval = dischargePtientMain.dischargeDate;
                dischargeLettertobeGivenval = dischargePtientMain.dischargeLettertobeGiven;
                dischargePatientval = dischargePtientMain.dischargePatient;
                dischargeLetterGivenval = dischargePtientMain.dischargeLetterGiven;

                *//* onbedPtientListMain = snapshot.data;
                  onbedPtientList = onbedPtientListMain.onBedList;*//*

                *//* onbedPtientListMain = snapshot.data;
              onbedPtientList = onbedPtientListMain.getonbedpatientdetaillist;*//*




                return */













                  Container(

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
                          "assets/patientsdischarge.png",
                          fit: BoxFit
                              .fill, // I thought this would fill up my Container but it doesn't
                        ),
                      ),
























                  GestureDetector(
                    onTap: () async {
                      setState(() {
                        bannerclicked = "clicked";
                        progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                        DoAPICallForFullDischargedPatientDetailsList();
                      });

                      // Fluttertoast.showToast(msg: "Selected ", toastLength: Toast.LENGTH_SHORT);

                    },
                    child:

                      Container(

                        margin: EdgeInsets.all(MediaQuery.of(context).size.height * 0.012),

                          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),

                             /* boxShadow: [
                                BoxShadow(color: Colors.green, spreadRadius: .1),
                              ],*/



           gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            stops: [0.1, 0.1],
            colors: [Colors.black26, Colors.black26  ])


                          ),
                        child:


                        Card(



                          // color: Colors.green[500],
                          // color: Colors.blueGrey[50],
                          // color:    [Colors.green[400], Colors.green[300]],
                          child:

                          Container(

                            padding: EdgeInsets.only(
                                left: MediaQuery.of(context).size.height * 0.013,
                                right: MediaQuery.of(context).size.height * 0.003,
                                bottom: MediaQuery.of(context).size.height * 0.013,
                                top: MediaQuery.of(context).size.height * 0.023),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[



                                  Container(

                                    padding: EdgeInsets.only(
                                        left: MediaQuery.of(context).size.height * 0.005,
                                        right: MediaQuery.of(context).size.height * 0.005,
                                        top: MediaQuery.of(context).size.height * 0.005,
                                        bottom: MediaQuery.of(context).size.height * 0.0),
                                    width: double.infinity,
                                    // height: SizeConfig.blockSizeVertical * 15,

                                    /*  margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/
                                    child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[

                                          Container(
                                            padding: EdgeInsets.only(
                                                left: MediaQuery.of(context).size.height * 0.00,
                                                right: 0,
                                                top: MediaQuery.of(context).size.height * 0.0,
                                                bottom: MediaQuery.of(context).size.height * 0.010),
                                            child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: <Widget>[


                                                  Expanded(
                                                    flex: 4,
                                                    child:
                                                    Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: <Widget>[
                                                          Container(
                                                            padding: EdgeInsets.only(
                                                                left: MediaQuery.of(context).size.height * 0.00,
                                                                right: MediaQuery.of(context).size.height * 0.005,
                                                                top: MediaQuery.of(context).size.height * 0.016,
                                                                bottom: MediaQuery.of(context).size.height * 0.005),
                                                            child:
                                                            Text( "Discharge Date",
                                                              style: TextStyle(
                                                                // color: Colors.blue[600],
                                                                  color: Colors.black,
                                                                  fontSize: MediaQuery.of(context)
                                                                      .size
                                                                      .height *
                                                                      0.022),
                                                            ),

                                                          ),
                                                        ]
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 8,
                                                    child:
                                                    Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: <Widget>[


                                                          Container(
                                                            padding: EdgeInsets.only(
                                                                left: MediaQuery.of(context).size.height * 0.005,
                                                                right: MediaQuery.of(context).size.height * 0.005,
                                                                top: MediaQuery.of(context).size.height * 0.00,
                                                                bottom: MediaQuery.of(context).size.height * 0.0),
                                                            width: double.infinity,
                                                            child: Column(
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                mainAxisAlignment: MainAxisAlignment.start,
                                                                children: <Widget>[

                                                                  Container(
                                                                    padding: EdgeInsets.only(
                                                                        left: MediaQuery.of(context).size.height * 0.00,
                                                                        right: 0,
                                                                        top: MediaQuery.of(context).size.height * 0.0,
                                                                        bottom: MediaQuery.of(context).size.height * 0.00),
                                                                    child: Row(
                                                                        mainAxisSize: MainAxisSize.max,
                                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                                        children: <Widget>[


                                                                          Expanded(
                                                                            flex: 1,
                                                                            child:
                                                                            Column(
                                                                                mainAxisAlignment: MainAxisAlignment.start,
                                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                                children: <Widget>[
                                                                                  Container(
                                                                                    padding: EdgeInsets.only(
                                                                                        left: MediaQuery.of(context).size.height * 0.00,
                                                                                        right: MediaQuery.of(context).size.height * 0.005,
                                                                                        top: MediaQuery.of(context).size.height * 0.016,
                                                                                        bottom: MediaQuery.of(context).size.height * 0.005),
                                                                                    child:
                                                                                    Text( ":",
                                                                                      style: TextStyle(
                                                                                          color: Colors.black,
                                                                                          fontWeight: FontWeight.bold,
                                                                                          fontSize: MediaQuery.of(context)
                                                                                              .size
                                                                                              .height *
                                                                                              0.022),
                                                                                    ),

                                                                                  ),
                                                                                ]
                                                                            ),
                                                                          ),
                                                                          Expanded(
                                                                            flex: 30,
                                                                            child:
                                                                            Column(
                                                                                mainAxisAlignment: MainAxisAlignment.start,
                                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                                children: <Widget>[


                                                                                  Container(
                                                                                    margin: EdgeInsets.only(bottom: MediaQuery.of(context).size.height * 0.013,
                                                                                      left: MediaQuery.of(context).size.height * 0.023,

                                                                                    ),
                                                                                    decoration: BoxDecoration(

                                                                                      borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.005),
                                                                                      boxShadow: [
                                                                                        BoxShadow(spreadRadius: 1),
                                                                                      ],
                                                                                      // color: Colors.grey[200],
                                                                                    ),
                                                                                    alignment: Alignment.centerLeft,
                                                                                    padding: const EdgeInsets.only(left: 0.0),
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
                                                                                      //   child: Text(dischargeDateval != null
                                                                                      //       ? "${dischargeDateval}"
                                                                                      //       : "     NA",
                                                                                      //       style: TextStyle(
                                                                                      //           color: Colors.black54,
                                                                                      //           fontSize: MediaQuery.of(context).size.height * 0.025)),
                                                                                      // ),
                                                                                      child: TextButton(
                                                                                        onPressed: () => _selectreportingDate(context),
                                                                                        style: TextButton.styleFrom(
                                                                                          backgroundColor: Colors.grey[200],
                                                                                        ),
                                                                                        child: Text(
                                                                                          dischargeDateval != null ? "$dischargeDateval" : "     NA",
                                                                                          style: TextStyle(
                                                                                            color: Colors.black54,
                                                                                            fontSize: MediaQuery.of(context).size.height * 0.025,
                                                                                          ),
                                                                                        ),
                                                                                      ),

                                                                                    ),
                                                                                  ),





                                                                                ]
                                                                            ),
                                                                          ),

                                                                        ]),
                                                                  ),
                                                                ]),
                                                          ),



                                                        ]
                                                    ),
                                                  ),

                                                ]),
                                          ),
                                        ]),
                                  ),



                                  Container(
                                    padding: EdgeInsets.only(
                                        left: MediaQuery.of(context).size.height * 0.005,
                                        right: MediaQuery.of(context).size.height * 0.005,
                                        top: MediaQuery.of(context).size.height * 0.005,
                                        bottom: MediaQuery.of(context).size.height * 0.0),
                                    width: double.infinity,
                                    // height: SizeConfig.blockSizeVertical * 15,

                                    /*  margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/
                                    child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: <Widget>[

                                          Container(
                                            padding: EdgeInsets.only(
                                                left: MediaQuery.of(context).size.height * 0.00,
                                                right: 0,
                                                top: MediaQuery.of(context).size.height * 0.0,
                                                bottom: MediaQuery.of(context).size.height * 0.010),
                                            child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: <Widget>[


                                                  Expanded(
                                                    flex: 12,
                                                    child:
                                                    Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: <Widget>[
                                                          Container(
                                                            padding: EdgeInsets.only(
                                                                left: MediaQuery.of(context).size.height * 0.00,
                                                                right: MediaQuery.of(context).size.height * 0.005,
                                                                top: MediaQuery.of(context).size.height * 0.0,
                                                                bottom: MediaQuery.of(context).size.height * 0.005),
                                                            child:
                                                            Text( "Discharge Patients",
                                                              style: TextStyle(
                                                                  color: Colors.black,
                                                                  // color: Colors.blue[600],
                                                                  fontSize: MediaQuery.of(context)
                                                                      .size
                                                                      .height *
                                                                      0.022),
                                                            ),

                                                          ),
                                                        ]
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 8,
                                                    child:
                                                    Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: <Widget>[
                                                          Text(
                                                            dischargePatientval != null
                                                                ? ":     ${dischargePatientval}"
                                                                : ":     NA",
                                                            style: TextStyle(
                                                                color: Colors.black,
                                                                // fontWeight: FontWeight.bold,
                                                                fontSize: MediaQuery.of(context)
                                                                    .size
                                                                    .height *
                                                                    0.025),
                                                          ),


                                                        ]
                                                    ),
                                                  ),

                                                ]),
                                          ),
                                        ]),
                                  ),


                                  Container(
                                    padding: EdgeInsets.only(
                                        left: MediaQuery.of(context).size.height * 0.005,
                                        right: MediaQuery.of(context).size.height * 0.005,
                                        top: MediaQuery.of(context).size.height * 0.005,
                                        bottom: MediaQuery.of(context).size.height * 0.0),
                                    width: double.infinity,
                                    // height: SizeConfig.blockSizeVertical * 15,

                                    /*  margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/
                                    child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[

                                          Container(
                                            padding: EdgeInsets.only(
                                                left: MediaQuery.of(context).size.height * 0.00,
                                                right: 0,
                                                top: MediaQuery.of(context).size.height * 0.0,
                                                bottom: MediaQuery.of(context).size.height * 0.010),
                                            child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: <Widget>[


                                                  Expanded(
                                                    flex: 12,
                                                    child:
                                                    Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: <Widget>[
                                                          Container(
                                                            padding: EdgeInsets.only(
                                                                left: MediaQuery.of(context).size.height * 0.00,
                                                                right: MediaQuery.of(context).size.height * 0.005,
                                                                top: MediaQuery.of(context).size.height * 0.0,
                                                                bottom: MediaQuery.of(context).size.height * 0.005),
                                                            child:
                                                            Text( "Discharge Doc. Uploaded",
                                                              style: TextStyle(
                                                                  color: Colors.black,
                                                                  // color: Colors.blue[600],
                                                                  fontSize: MediaQuery.of(context)
                                                                      .size
                                                                      .height *
                                                                      0.022),
                                                            ),

                                                          ),
                                                        ]
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 8,
                                                    child:
                                                    Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: <Widget>[
                                                          Text(
                                                            dischargeLetterGivenval != null
                                                                ? ":     ${dischargeLetterGivenval}"
                                                                : ":     NA",
                                                            style: TextStyle(
                                                                color: Colors.black,
                                                                // fontWeight: FontWeight.bold,
                                                                fontSize: MediaQuery.of(context)
                                                                    .size
                                                                    .height *
                                                                    0.025),
                                                          ),


                                                        ]
                                                    ),
                                                  ),

                                                ]),
                                          ),
                                        ]),
                                  ),





                                  Container(
                                    padding: EdgeInsets.only(
                                        left: MediaQuery.of(context).size.height * 0.005,
                                        right: MediaQuery.of(context).size.height * 0.005,
                                        top: MediaQuery.of(context).size.height * 0.005,
                                        bottom: MediaQuery.of(context).size.height * 0.0),
                                    width: double.infinity,
                                    // height: SizeConfig.blockSizeVertical * 15,

                                    /*  margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/
                                    child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[

                                          Container(
                                            padding: EdgeInsets.only(
                                                left: MediaQuery.of(context).size.height * 0.00,
                                                right: 0,
                                                top: MediaQuery.of(context).size.height * 0.0,
                                                bottom: MediaQuery.of(context).size.height * 0.010),
                                            child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: <Widget>[


                                                  Expanded(
                                                    flex:12,
                                                    child:
                                                    Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: <Widget>[
                                                          Container(
                                                            padding: EdgeInsets.only(
                                                                left: MediaQuery.of(context).size.height * 0.00,
                                                                right: MediaQuery.of(context).size.height * 0.005,
                                                                top: MediaQuery.of(context).size.height * 0.0,
                                                                bottom: MediaQuery.of(context).size.height * 0.005),
                                                            child:
                                                            Text( "Discharge Doc. to be Upload",
                                                              style: TextStyle(
                                                                  // color: Colors.black,
                                                                   color: Colors.blue[600],
                                                                  fontSize: MediaQuery.of(context)
                                                                      .size
                                                                      .height *
                                                                      0.022),
                                                            ),

                                                          ),
                                                        ]
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 8,
                                                    child:
                                                    Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: <Widget>[
                                                          Text(
                                                            dischargeLettertobeGivenval != null
                                                                ? ":     ${dischargeLettertobeGivenval}"
                                                                : ":     NA",
                                                            style: TextStyle(
                                                                // color: Colors.black,
                                                                color: Colors.blue[600],
                                                                // fontWeight: FontWeight.bold,
                                                                fontSize: MediaQuery.of(context)
                                                                    .size
                                                                    .height *
                                                                    0.025),
                                                          ),


                                                        ]
                                                    ),
                                                  ),

                                                ]),
                                          ),
                                        ]),
                                  ),










                                ]),
                          ),
                        ),
                      ),

                  ),





























                    ],

                  ),
                ),






         /*
              }

              else {
                return Center(child: CircularProgressIndicator());
              }

            },
          )*/







      )

    );
  }


















  void DoAPICallForFullDischargedPatientDetailsList() {

    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {

        var user = await apiService.getDischargedPatientsListDetails("$loadmoreval", dischargeDateval ?? '');

        // print("user.message: ${user.message}");
        try {
          if (user.getDischargedpatientdetaillist.isNotEmpty) {
            setState(() {

              getdischargedpatientdetaillistwithoutstas = user.getDischargedpatientdetaillist;

              //for searc
              for (int i = 0; i < getdischargedpatientdetaillistwithoutstas.length; i++) {
                setState(() {
                  dischargedPtientListaftersearch.add(getdischargedpatientdetaillistwithoutstas[i]);
                });
              }

            });
            progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(" Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
            // progressDialog?.dismiss();

            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (BuildContext context) {
                  return DischargedPatientsScreen2nd(user.getDischargedpatientdetaillist, dischargeDateval ?? '');
                },
              ),
            );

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
        //   getdischargedpatientdetaillistwithoutstas = user.getDischargedpatientdetaillist;
        //
        //   //for search
        //   for (int i = 0; i < getdischargedpatientdetaillistwithoutstas.length; i++) {
        //     setState(() {
        //       dischargedPtientListaftersearch.add(getdischargedpatientdetaillistwithoutstas[i]);
        //     });
        //   }
        //
        // });
        // progressDialog?.dismiss();
        //
        // Navigator.of(context).push(
        //   MaterialPageRoute(
        //     builder: (BuildContext context) {
        //       return DischargedPatientsScreen2nd(user.getDischargedpatientdetaillist, dischargeDateval ?? '');
        //     },
        //   ),
        // );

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

























  void DoAPICallForDischargedPatients() {

    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {

        // progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
        var user = await apiService.getDischargedPatientsMainDetails();

        dischargePtientMain = user;

        if (dischargePtientMain?.dischargeDate != null) {


          setState(() {
            dischargeDateval = dischargePtientMain?.dischargeDate;
            dischargeLettertobeGivenval = dischargePtientMain?.dischargeLettertobeGiven;
            dischargePatientval = dischargePtientMain?.dischargePatient;
            dischargeLetterGivenval = dischargePtientMain?.dischargeLetterGiven;
          });

        }
        else if(dischargePtientMain?.message != null){
          final snackBar = SnackBar(content: Text(dischargePtientMain!.message!), backgroundColor: Colors.deepOrange );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else {
          final snackBar = SnackBar(content: Text("Server Error"), backgroundColor: Colors.deepOrange );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }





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














  void DoAPICallForDischargedPatientswithdate(String seldateval) {

    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {


        var user = await apiService.getDischargedPatientsMainDetailswithdate(seldateval);

        dischargePtientMain = user;

        if (dischargePtientMain?.dischargeDate != null) {


          setState(() {
            dischargeDateval = dischargePtientMain?.dischargeDate ;
            dischargeLettertobeGivenval = dischargePtientMain?.dischargeLettertobeGiven;
            dischargePatientval = dischargePtientMain?.dischargePatient;
            dischargeLetterGivenval = dischargePtientMain?.dischargeLetterGiven;
          });


        }
        else if(dischargePtientMain?.message != null){


          setState(() {

            dischargeDateval = "NA";
            dischargeLettertobeGivenval = "NA";
            dischargePatientval = "NA";
            dischargeLetterGivenval = "NA";

          });
          final snackBar = SnackBar(content: Text(dischargePtientMain?.message ?? ''), backgroundColor: Colors.deepOrange );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);

        } else {

          final snackBar = SnackBar(content: Text("Server Error"), backgroundColor: Colors.deepOrange );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }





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






}
