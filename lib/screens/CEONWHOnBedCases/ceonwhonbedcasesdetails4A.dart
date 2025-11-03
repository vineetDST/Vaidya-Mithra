import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/services.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';
import 'package:ysr_mithra/models/dcnwhonbedsubmit.dart';
import 'package:ysr_mithra/models/dconbednwhcasedetails.dart';
import 'package:ysr_mithra/models/getcardfinallist.dart';
import 'package:ysr_mithra/models/getdistricts.dart';
import 'package:ysr_mithra/screens/CEONWHOnBedCases/ceonwhonbedcases3A.dart';
import 'package:ysr_mithra/screens/DCNWHonbedCases/dcnwhonbedcases3A.dart';
import 'package:ysr_mithra/screens/DischargedPatients/discharge_patient2nd.dart';
import 'package:ysr_mithra/screens/Navigation/navigation_home_screen.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:intl/intl.dart';


class CEONWHonbedCaseDetails extends StatefulWidget {


  String districtidval;
  String hospitaltypeval;
  String myselectedNwhHospital;
  String hospitalidval;
  String caseidval;
  String specialitycodeval;

  CEONWHonbedCaseDetails(this.districtidval,this.hospitaltypeval,
      this.myselectedNwhHospital,this.hospitalidval,
      this.caseidval, this.specialitycodeval,
      {Key? key})
      : super(key: key);



  @override
  _CEONWHonbedCaseDetailsScreenState createState() =>
      _CEONWHonbedCaseDetailsScreenState();
}

class _CEONWHonbedCaseDetailsScreenState
    extends State<CEONWHonbedCaseDetails> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  APIService apiService = new APIService();
  ConnectivityService connectivityservice = new ConnectivityService();
  ExceptionHandle excep = ExceptionHandle();
  ProgressDialog? progressDialog;

  String myhospitaltype = "All";
  List hospitaltypeList = ["All", "Corp", "Govt"];

  String? myselectedNwhHospital;
  List<GetDistricts> districtlistmain = [];

  String? _1questionvaluesend;
  int _1questionvalue = -1;

  String? _2questionvaluesend;
  int _2questionvalue = -1;

  List<DCNWHonbedCaseDetails> displayfinallistmain = [];
  TextEditingController patientadmitTextController = TextEditingController();

  String caseidval = "";
  String patnameval = "";
  String healthcardval = "";
  String hospnameval = "";
  String statusval = "";
  String specialityval = "";
  String procedureval = "";
  String lastupdatedval = "";
  String casestatusval = "";

  String hosptalidval = "";
  String userUidval = "";

  DateFormat formatter = DateFormat('yyyy-MM-dd');

  CustomAlert customalert = new CustomAlert();

  DcNwhonbedSubmit? user;



  @override
  void initState() {
    doInitialApiCall();
    super.initState();
  }

  Future doInitialApiCall() async {
    DoAPIforData();
  }

  void _handle1questionchanges(int value) {
    setState(() {
      _1questionvalue = value;
      switch (_1questionvalue) {
        case 0:
          _1questionvaluesend = "Y";
/*          Fluttertoast.showToast(
              msg: 'Correct !', toastLength: Toast.LENGTH_SHORT);*/
          break;

        case 1:
          _1questionvaluesend = "N";
/*         Fluttertoast.showToast(
              msg: 'Try again !', toastLength: Toast.LENGTH_SHORT);*/
          break;
      }
    });
  }

  void _handle2questionchanges(int value2) {
    setState(() {
      _2questionvalue = value2;
      switch (_2questionvalue) {
        case 5:
          _2questionvaluesend = "Y";
          break;

        case 0:
          _2questionvaluesend = "N";
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    // FocusScope.of(context).requestFocus(new FocusNode());
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);

    return

     /* WillPopScope(
        onWillPop: () async {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (BuildContext context) => CEONWHonbedCases3A(
                widget.districtidval,
                widget.hospitaltypeval,
                widget.myselectedNwhHospital,
                widget.hospitalidval,
                widget.specialitycodeval,


              ),
            ),
                (Route route) => false,
          );
          return false;
        },
        child:*/

        Scaffold(
          // resizeToAvoidBottomInset: false,
          key: scaffoldKey,
          backgroundColor: Colors.white,
          appBar: AppBar(title: Text("Onbed Case Details"), centerTitle: true,
              // leading: Icon(Icons.menu),
              // backgroundColor: Colors.redAccent,
              actions: <Widget>[
                IconButton(
                    icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
              ]),
          body:


          Material(
            child:Scrollbar(
              child: Form(
                child:


                ListView(
                  children: <Widget>[
                    Container(
                      margin:
                      EdgeInsets.all(MediaQuery.of(context).size.height * 0.002),

                      /*    decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            stops: [0.5, 0.9],
            colors: [Colors.green[400], Colors.green[300]])),*/
                      child: Card(
                        color: Colors.green[500],
                        // color: Colors.blueGrey[50],
                        // color:    [Colors.green[400], Colors.green[300]],
                        child: Container(
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.003,
                              right: MediaQuery.of(context).size.height * 0.003,
                              bottom: MediaQuery.of(context).size.height * 0.003,
                              top: MediaQuery.of(context).size.height * 0.003),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height * 0.005,
                                      right: MediaQuery.of(context).size.height * 0.005,
                                      top: MediaQuery.of(context).size.height * 0.015,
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
                                              left: MediaQuery.of(context).size.height *
                                                  0.00,
                                              right: 0,
                                              top: MediaQuery.of(context).size.height *
                                                  0.0,
                                              bottom:
                                              MediaQuery.of(context).size.height *
                                                  0.010),
                                          child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Expanded(
                                                  flex: 5,
                                                  child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005),
                                                          child: Text(
                                                            "Case Id",
                                                            style: TextStyle(
                                                              // color: Colors.blue[600],
                                                                color: Colors.white,
                                                                fontSize: MediaQuery.of(
                                                                    context)
                                                                    .size
                                                                    .height *
                                                                    0.022),
                                                          ),
                                                        ),
                                                      ]),
                                                ),
                                                Expanded(
                                                  flex: 8,
                                                  child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              right:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              bottom:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0),
                                                          width: double.infinity,
                                                          child: Column(
                                                              crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                              mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                              children: <Widget>[
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00,
                                                                      right: 0,
                                                                      top: MediaQuery.of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.0,
                                                                      bottom: MediaQuery.of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00),
                                                                  child: Row(
                                                                      mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                      mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .start,
                                                                      crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                      children: <
                                                                          Widget>[
                                                                        Expanded(
                                                                          flex: 1,
                                                                          child: Column(
                                                                              mainAxisAlignment:
                                                                              MainAxisAlignment
                                                                                  .start,
                                                                              crossAxisAlignment:
                                                                              CrossAxisAlignment
                                                                                  .start,
                                                                              children: <
                                                                                  Widget>[
                                                                                Container(
                                                                                  padding: EdgeInsets.only(
                                                                                      left: MediaQuery.of(context).size.height * 0.00,
                                                                                      right: MediaQuery.of(context).size.height * 0.005,
                                                                                      top: MediaQuery.of(context).size.height * 0.0,
                                                                                      bottom: MediaQuery.of(context).size.height * 0.005),
                                                                                  child:
                                                                                  Text(
                                                                                    ":",
                                                                                    style: TextStyle(
                                                                                        color: Colors.black,
                                                                                        fontWeight: FontWeight.bold,
                                                                                        fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  ),
                                                                                ),
                                                                              ]),
                                                                        ),
                                                                        Expanded(
                                                                          flex: 30,
                                                                          child: Column(
                                                                              mainAxisAlignment:
                                                                              MainAxisAlignment
                                                                                  .start,
                                                                              crossAxisAlignment:
                                                                              CrossAxisAlignment
                                                                                  .start,
                                                                              children: <
                                                                                  Widget>[
                                                                                Text(
                                                                                  caseidval,
                                                                                  style: TextStyle(
                                                                                      color: Colors.black,
                                                                                      // fontWeight: FontWeight.bold,
                                                                                      fontSize: MediaQuery.of(context).size.height * 0.024),
                                                                                ),
                                                                              ]),
                                                                        ),
                                                                      ]),
                                                                ),
                                                              ]),
                                                        ),
                                                      ]),
                                                ),
                                              ]),
                                        ),
                                      ]),
                                ),

                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height * 0.005,
                                      right: MediaQuery.of(context).size.height * 0.005,
                                      top: MediaQuery.of(context).size.height * 0.015,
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
                                              left: MediaQuery.of(context).size.height *
                                                  0.00,
                                              right: 0,
                                              top: MediaQuery.of(context).size.height *
                                                  0.0,
                                              bottom:
                                              MediaQuery.of(context).size.height *
                                                  0.010),
                                          child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Expanded(
                                                  flex: 5,
                                                  child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005),
                                                          child: Text(
                                                            "Name",
                                                            style: TextStyle(
                                                              // color: Colors.blue[600],
                                                                color: Colors.white,
                                                                fontSize: MediaQuery.of(
                                                                    context)
                                                                    .size
                                                                    .height *
                                                                    0.022),
                                                          ),
                                                        ),
                                                      ]),
                                                ),
                                                Expanded(
                                                  flex: 8,
                                                  child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              right:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              bottom:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0),
                                                          width: double.infinity,
                                                          child: Column(
                                                              crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                              mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                              children: <Widget>[
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00,
                                                                      right: 0,
                                                                      top: MediaQuery.of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.0,
                                                                      bottom: MediaQuery.of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00),
                                                                  child: Row(
                                                                      mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                      mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .start,
                                                                      crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                      children: <
                                                                          Widget>[
                                                                        Expanded(
                                                                          flex: 1,
                                                                          child: Column(
                                                                              mainAxisAlignment:
                                                                              MainAxisAlignment
                                                                                  .start,
                                                                              crossAxisAlignment:
                                                                              CrossAxisAlignment
                                                                                  .start,
                                                                              children: <
                                                                                  Widget>[
                                                                                Container(
                                                                                  padding: EdgeInsets.only(
                                                                                      left: MediaQuery.of(context).size.height * 0.00,
                                                                                      right: MediaQuery.of(context).size.height * 0.005,
                                                                                      top: MediaQuery.of(context).size.height * 0.0,
                                                                                      bottom: MediaQuery.of(context).size.height * 0.005),
                                                                                  child:
                                                                                  Text(
                                                                                    ":",
                                                                                    style: TextStyle(
                                                                                        color: Colors.black,
                                                                                        fontWeight: FontWeight.bold,
                                                                                        fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  ),
                                                                                ),
                                                                              ]),
                                                                        ),
                                                                        Expanded(
                                                                          flex: 30,
                                                                          child: Column(
                                                                              mainAxisAlignment:
                                                                              MainAxisAlignment
                                                                                  .start,
                                                                              crossAxisAlignment:
                                                                              CrossAxisAlignment
                                                                                  .start,
                                                                              children: <
                                                                                  Widget>[
                                                                                Text(
                                                                                  patnameval,
                                                                                  style: TextStyle(
                                                                                      color: Colors.black,
                                                                                      // fontWeight: FontWeight.bold,
                                                                                      fontSize: MediaQuery.of(context).size.height * 0.024),
                                                                                ),
                                                                              ]),
                                                                        ),
                                                                      ]),
                                                                ),
                                                              ]),
                                                        ),
                                                      ]),
                                                ),
                                              ]),
                                        ),
                                      ]),
                                ),

                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height * 0.005,
                                      right: MediaQuery.of(context).size.height * 0.005,
                                      top: MediaQuery.of(context).size.height * 0.015,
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
                                              left: MediaQuery.of(context).size.height *
                                                  0.00,
                                              right: 0,
                                              top: MediaQuery.of(context).size.height *
                                                  0.0,
                                              bottom:
                                              MediaQuery.of(context).size.height *
                                                  0.010),
                                          child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Expanded(
                                                  flex: 5,
                                                  child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005),
                                                          child: Text(
                                                            "Health Card Number",
                                                            style: TextStyle(
                                                              // color: Colors.blue[600],
                                                                color: Colors.white,
                                                                fontSize: MediaQuery.of(
                                                                    context)
                                                                    .size
                                                                    .height *
                                                                    0.022),
                                                          ),
                                                        ),
                                                      ]),
                                                ),
                                                Expanded(
                                                  flex: 8,
                                                  child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              right:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              bottom:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0),
                                                          width: double.infinity,
                                                          child: Column(
                                                              crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                              mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                              children: <Widget>[
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00,
                                                                      right: 0,
                                                                      top: MediaQuery.of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.0,
                                                                      bottom: MediaQuery.of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00),
                                                                  child: Row(
                                                                      mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                      mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .start,
                                                                      crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                      children: <
                                                                          Widget>[
                                                                        Expanded(
                                                                          flex: 1,
                                                                          child: Column(
                                                                              mainAxisAlignment:
                                                                              MainAxisAlignment
                                                                                  .start,
                                                                              crossAxisAlignment:
                                                                              CrossAxisAlignment
                                                                                  .start,
                                                                              children: <
                                                                                  Widget>[
                                                                                Container(
                                                                                  padding: EdgeInsets.only(
                                                                                      left: MediaQuery.of(context).size.height * 0.00,
                                                                                      right: MediaQuery.of(context).size.height * 0.005,
                                                                                      top: MediaQuery.of(context).size.height * 0.0,
                                                                                      bottom: MediaQuery.of(context).size.height * 0.005),
                                                                                  child:
                                                                                  Text(
                                                                                    ":",
                                                                                    style: TextStyle(
                                                                                        color: Colors.black,
                                                                                        fontWeight: FontWeight.bold,
                                                                                        fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  ),
                                                                                ),
                                                                              ]),
                                                                        ),
                                                                        Expanded(
                                                                          flex: 30,
                                                                          child: Column(
                                                                              mainAxisAlignment:
                                                                              MainAxisAlignment
                                                                                  .start,
                                                                              crossAxisAlignment:
                                                                              CrossAxisAlignment
                                                                                  .start,
                                                                              children: <
                                                                                  Widget>[
                                                                                Text(
                                                                                  healthcardval,
                                                                                  style: TextStyle(
                                                                                      color: Colors.black,
                                                                                      // fontWeight: FontWeight.bold,
                                                                                      fontSize: MediaQuery.of(context).size.height * 0.024),
                                                                                ),
                                                                              ]),
                                                                        ),
                                                                      ]),
                                                                ),
                                                              ]),
                                                        ),
                                                      ]),
                                                ),
                                              ]),
                                        ),
                                      ]),
                                ),

                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height * 0.005,
                                      right: MediaQuery.of(context).size.height * 0.005,
                                      top: MediaQuery.of(context).size.height * 0.015,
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
                                              left: MediaQuery.of(context).size.height *
                                                  0.00,
                                              right: 0,
                                              top: MediaQuery.of(context).size.height *
                                                  0.0,
                                              bottom:
                                              MediaQuery.of(context).size.height *
                                                  0.010),
                                          child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Expanded(
                                                  flex: 5,
                                                  child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005),
                                                          child: Text(
                                                            "Hospital Name",
                                                            style: TextStyle(
                                                              // color: Colors.blue[600],
                                                                color: Colors.white,
                                                                fontSize: MediaQuery.of(
                                                                    context)
                                                                    .size
                                                                    .height *
                                                                    0.022),
                                                          ),
                                                        ),
                                                      ]),
                                                ),
                                                Expanded(
                                                  flex: 8,
                                                  child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              right:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              bottom:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0),
                                                          width: double.infinity,
                                                          child: Column(
                                                              crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                              mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                              children: <Widget>[
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00,
                                                                      right: 0,
                                                                      top: MediaQuery.of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.0,
                                                                      bottom: MediaQuery.of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00),
                                                                  child: Row(
                                                                      mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                      mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .start,
                                                                      crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                      children: <
                                                                          Widget>[
                                                                        Expanded(
                                                                          flex: 1,
                                                                          child: Column(
                                                                              mainAxisAlignment:
                                                                              MainAxisAlignment
                                                                                  .start,
                                                                              crossAxisAlignment:
                                                                              CrossAxisAlignment
                                                                                  .start,
                                                                              children: <
                                                                                  Widget>[
                                                                                Container(
                                                                                  padding: EdgeInsets.only(
                                                                                      left: MediaQuery.of(context).size.height * 0.00,
                                                                                      right: MediaQuery.of(context).size.height * 0.005,
                                                                                      top: MediaQuery.of(context).size.height * 0.0,
                                                                                      bottom: MediaQuery.of(context).size.height * 0.005),
                                                                                  child:
                                                                                  Text(
                                                                                    ":",
                                                                                    style: TextStyle(
                                                                                        color: Colors.black,
                                                                                        fontWeight: FontWeight.bold,
                                                                                        fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  ),
                                                                                ),
                                                                              ]),
                                                                        ),
                                                                        Expanded(
                                                                          flex: 30,
                                                                          child: Column(
                                                                              mainAxisAlignment:
                                                                              MainAxisAlignment
                                                                                  .start,
                                                                              crossAxisAlignment:
                                                                              CrossAxisAlignment
                                                                                  .start,
                                                                              children: <
                                                                                  Widget>[
                                                                                Text(
                                                                                  hospnameval,
                                                                                  style: TextStyle(
                                                                                      color: Colors.black,
                                                                                      // fontWeight: FontWeight.bold,
                                                                                      fontSize: MediaQuery.of(context).size.height * 0.024),
                                                                                ),
                                                                              ]),
                                                                        ),
                                                                      ]),
                                                                ),
                                                              ]),
                                                        ),
                                                      ]),
                                                ),
                                              ]),
                                        ),
                                      ]),
                                ),

                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height * 0.005,
                                      right: MediaQuery.of(context).size.height * 0.005,
                                      top: MediaQuery.of(context).size.height * 0.015,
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
                                              left: MediaQuery.of(context).size.height *
                                                  0.00,
                                              right: 0,
                                              top: MediaQuery.of(context).size.height *
                                                  0.0,
                                              bottom:
                                              MediaQuery.of(context).size.height *
                                                  0.010),
                                          child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Expanded(
                                                  flex: 5,
                                                  child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005),
                                                          child: Text(
                                                            "Status",
                                                            style: TextStyle(
                                                              // color: Colors.blue[600],
                                                                color: Colors.white,
                                                                fontSize: MediaQuery.of(
                                                                    context)
                                                                    .size
                                                                    .height *
                                                                    0.022),
                                                          ),
                                                        ),
                                                      ]),
                                                ),
                                                Expanded(
                                                  flex: 8,
                                                  child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              right:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              bottom:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0),
                                                          width: double.infinity,
                                                          child: Column(
                                                              crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                              mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                              children: <Widget>[
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00,
                                                                      right: 0,
                                                                      top: MediaQuery.of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.0,
                                                                      bottom: MediaQuery.of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00),
                                                                  child: Row(
                                                                      mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                      mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .start,
                                                                      crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                      children: <
                                                                          Widget>[
                                                                        Expanded(
                                                                          flex: 1,
                                                                          child: Column(
                                                                              mainAxisAlignment:
                                                                              MainAxisAlignment
                                                                                  .start,
                                                                              crossAxisAlignment:
                                                                              CrossAxisAlignment
                                                                                  .start,
                                                                              children: <
                                                                                  Widget>[
                                                                                Container(
                                                                                  padding: EdgeInsets.only(
                                                                                      left: MediaQuery.of(context).size.height * 0.00,
                                                                                      right: MediaQuery.of(context).size.height * 0.005,
                                                                                      top: MediaQuery.of(context).size.height * 0.0,
                                                                                      bottom: MediaQuery.of(context).size.height * 0.005),
                                                                                  child:
                                                                                  Text(
                                                                                    ":",
                                                                                    style: TextStyle(
                                                                                        color: Colors.black,
                                                                                        fontWeight: FontWeight.bold,
                                                                                        fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  ),
                                                                                ),
                                                                              ]),
                                                                        ),
                                                                        Expanded(
                                                                          flex: 30,
                                                                          child: Column(
                                                                              mainAxisAlignment:
                                                                              MainAxisAlignment
                                                                                  .start,
                                                                              crossAxisAlignment:
                                                                              CrossAxisAlignment
                                                                                  .start,
                                                                              children: <
                                                                                  Widget>[
                                                                                Text(
                                                                                  casestatusval ,
                                                                                  style: TextStyle(
                                                                                      color: Colors.black,
                                                                                      // fontWeight: FontWeight.bold,
                                                                                      fontSize: MediaQuery.of(context).size.height * 0.024),
                                                                                ),
                                                                              ]),
                                                                        ),
                                                                      ]),
                                                                ),
                                                              ]),
                                                        ),
                                                      ]),
                                                ),
                                              ]),
                                        ),
                                      ]),
                                ),

                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height * 0.005,
                                      right: MediaQuery.of(context).size.height * 0.005,
                                      top: MediaQuery.of(context).size.height * 0.015,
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
                                              left: MediaQuery.of(context).size.height *
                                                  0.00,
                                              right: 0,
                                              top: MediaQuery.of(context).size.height *
                                                  0.0,
                                              bottom:
                                              MediaQuery.of(context).size.height *
                                                  0.010),
                                          child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Expanded(
                                                  flex: 5,
                                                  child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005),
                                                          child: Text(
                                                            "Speciality",
                                                            style: TextStyle(
                                                              // color: Colors.blue[600],
                                                                color: Colors.white,
                                                                fontSize: MediaQuery.of(
                                                                    context)
                                                                    .size
                                                                    .height *
                                                                    0.022),
                                                          ),
                                                        ),
                                                      ]),
                                                ),
                                                Expanded(
                                                  flex: 8,
                                                  child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              right:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              bottom:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0),
                                                          width: double.infinity,
                                                          child: Column(
                                                              crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                              mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                              children: <Widget>[
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00,
                                                                      right: 0,
                                                                      top: MediaQuery.of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.0,
                                                                      bottom: MediaQuery.of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00),
                                                                  child: Row(
                                                                      mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                      mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .start,
                                                                      crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                      children: <
                                                                          Widget>[
                                                                        Expanded(
                                                                          flex: 1,
                                                                          child: Column(
                                                                              mainAxisAlignment:
                                                                              MainAxisAlignment
                                                                                  .start,
                                                                              crossAxisAlignment:
                                                                              CrossAxisAlignment
                                                                                  .start,
                                                                              children: <
                                                                                  Widget>[
                                                                                Container(
                                                                                  padding: EdgeInsets.only(
                                                                                      left: MediaQuery.of(context).size.height * 0.00,
                                                                                      right: MediaQuery.of(context).size.height * 0.005,
                                                                                      top: MediaQuery.of(context).size.height * 0.0,
                                                                                      bottom: MediaQuery.of(context).size.height * 0.005),
                                                                                  child:
                                                                                  Text(
                                                                                    ":",
                                                                                    style: TextStyle(
                                                                                        color: Colors.black,
                                                                                        fontWeight: FontWeight.bold,
                                                                                        fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  ),
                                                                                ),
                                                                              ]),
                                                                        ),
                                                                        Expanded(
                                                                          flex: 30,
                                                                          child: Column(
                                                                              mainAxisAlignment:
                                                                              MainAxisAlignment
                                                                                  .start,
                                                                              crossAxisAlignment:
                                                                              CrossAxisAlignment
                                                                                  .start,
                                                                              children: <
                                                                                  Widget>[
                                                                                Text(
                                                                                  specialityval ,
                                                                                  style: TextStyle(
                                                                                      color: Colors.black,
                                                                                      // fontWeight: FontWeight.bold,
                                                                                      fontSize: MediaQuery.of(context).size.height * 0.024),
                                                                                ),
                                                                              ]),
                                                                        ),
                                                                      ]),
                                                                ),
                                                              ]),
                                                        ),
                                                      ]),
                                                ),
                                              ]),
                                        ),
                                      ]),
                                ),

                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height * 0.005,
                                      right: MediaQuery.of(context).size.height * 0.005,
                                      top: MediaQuery.of(context).size.height * 0.015,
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
                                              left: MediaQuery.of(context).size.height *
                                                  0.00,
                                              right: 0,
                                              top: MediaQuery.of(context).size.height *
                                                  0.0,
                                              bottom:
                                              MediaQuery.of(context).size.height *
                                                  0.010),
                                          child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Expanded(
                                                  flex: 5,
                                                  child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005),
                                                          child: Text(
                                                            "Procedure",
                                                            style: TextStyle(
                                                              // color: Colors.blue[600],
                                                                color: Colors.white,
                                                                fontSize: MediaQuery.of(
                                                                    context)
                                                                    .size
                                                                    .height *
                                                                    0.022),
                                                          ),
                                                        ),
                                                      ]),
                                                ),
                                                Expanded(
                                                  flex: 8,
                                                  child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              right:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              bottom:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0),
                                                          width: double.infinity,
                                                          child: Column(
                                                              crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                              mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                              children: <Widget>[
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00,
                                                                      right: 0,
                                                                      top: MediaQuery.of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.0,
                                                                      bottom: MediaQuery.of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00),
                                                                  child: Row(
                                                                      mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                      mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .start,
                                                                      crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                      children: <
                                                                          Widget>[
                                                                        Expanded(
                                                                          flex: 1,
                                                                          child: Column(
                                                                              mainAxisAlignment:
                                                                              MainAxisAlignment
                                                                                  .start,
                                                                              crossAxisAlignment:
                                                                              CrossAxisAlignment
                                                                                  .start,
                                                                              children: <
                                                                                  Widget>[
                                                                                Container(
                                                                                  padding: EdgeInsets.only(
                                                                                      left: MediaQuery.of(context).size.height * 0.00,
                                                                                      right: MediaQuery.of(context).size.height * 0.005,
                                                                                      top: MediaQuery.of(context).size.height * 0.0,
                                                                                      bottom: MediaQuery.of(context).size.height * 0.005),
                                                                                  child:
                                                                                  Text(
                                                                                    ":",
                                                                                    style: TextStyle(
                                                                                        color: Colors.black,
                                                                                        fontWeight: FontWeight.bold,
                                                                                        fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  ),
                                                                                ),
                                                                              ]),
                                                                        ),
                                                                        Expanded(
                                                                          flex: 30,
                                                                          child: Column(
                                                                              mainAxisAlignment:
                                                                              MainAxisAlignment
                                                                                  .start,
                                                                              crossAxisAlignment:
                                                                              CrossAxisAlignment
                                                                                  .start,
                                                                              children: <
                                                                                  Widget>[
                                                                                Text(
                                                                                  procedureval,
                                                                                  style: TextStyle(
                                                                                      color: Colors.black,
                                                                                      // fontWeight: FontWeight.bold,
                                                                                      fontSize: MediaQuery.of(context).size.height * 0.024),
                                                                                ),
                                                                              ]),
                                                                        ),
                                                                      ]),
                                                                ),
                                                              ]),
                                                        ),
                                                      ]),
                                                ),
                                              ]),
                                        ),
                                      ]),
                                ),


                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height * 0.005,
                                      right: MediaQuery.of(context).size.height * 0.005,
                                      top: MediaQuery.of(context).size.height * 0.015,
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
                                              left: MediaQuery.of(context).size.height *
                                                  0.00,
                                              right: 0,
                                              top: MediaQuery.of(context).size.height *
                                                  0.0,
                                              bottom:
                                              MediaQuery.of(context).size.height *
                                                  0.010),
                                          child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Expanded(
                                                  flex: 5,
                                                  child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005),
                                                          child: Text(
                                                            "Last Updated On",
                                                            style: TextStyle(
                                                              // color: Colors.blue[600],
                                                                color: Colors.white,
                                                                fontSize: MediaQuery.of(
                                                                    context)
                                                                    .size
                                                                    .height *
                                                                    0.022),
                                                          ),
                                                        ),
                                                      ]),
                                                ),
                                                Expanded(
                                                  flex: 8,
                                                  child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: <Widget>[
                                                        Container(
                                                          padding: EdgeInsets.only(
                                                              left:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              right:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              bottom:
                                                              MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0),
                                                          width: double.infinity,
                                                          child: Column(
                                                              crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                              mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                              children: <Widget>[
                                                                Container(
                                                                  padding: EdgeInsets.only(
                                                                      left: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00,
                                                                      right: 0,
                                                                      top: MediaQuery.of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.0,
                                                                      bottom: MediaQuery.of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00),
                                                                  child: Row(
                                                                      mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                      mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .start,
                                                                      crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                      children: <
                                                                          Widget>[
                                                                        Expanded(
                                                                          flex: 1,
                                                                          child: Column(
                                                                              mainAxisAlignment:
                                                                              MainAxisAlignment
                                                                                  .start,
                                                                              crossAxisAlignment:
                                                                              CrossAxisAlignment
                                                                                  .start,
                                                                              children: <
                                                                                  Widget>[
                                                                                Container(
                                                                                  padding: EdgeInsets.only(
                                                                                      left: MediaQuery.of(context).size.height * 0.00,
                                                                                      right: MediaQuery.of(context).size.height * 0.005,
                                                                                      top: MediaQuery.of(context).size.height * 0.0,
                                                                                      bottom: MediaQuery.of(context).size.height * 0.005),
                                                                                  child:
                                                                                  Text(
                                                                                    ":",
                                                                                    style: TextStyle(
                                                                                        color: Colors.black,
                                                                                        fontWeight: FontWeight.bold,
                                                                                        fontSize: MediaQuery.of(context).size.height * 0.022),
                                                                                  ),
                                                                                ),
                                                                              ]),
                                                                        ),
                                                                        Expanded(
                                                                          flex: 30,
                                                                          child: Column(
                                                                              mainAxisAlignment:
                                                                              MainAxisAlignment
                                                                                  .start,
                                                                              crossAxisAlignment:
                                                                              CrossAxisAlignment
                                                                                  .start,
                                                                              children: <
                                                                                  Widget>[
                                                                                Text(
                                                                                  lastupdatedval,
                                                                                  style: TextStyle(
                                                                                      color: Colors.black,
                                                                                      // fontWeight: FontWeight.bold,
                                                                                      fontSize: MediaQuery.of(context).size.height * 0.024),
                                                                                ),
                                                                              ]),
                                                                        ),
                                                                      ]),
                                                                ),
                                                              ]),
                                                        ),
                                                      ]),
                                                ),
                                              ]),
                                        ),
                                      ]),
                                ),














                              ]),
                        ),
                      ),
                    ),





                    //question 1
                    Visibility(
                      visible: statusval == "N" ? true : false,
                      child:
                      Container(

                        margin: EdgeInsets.all(
                            MediaQuery
                                .of(context)
                                .size
                                .height * 0.012),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[

                            // Question 1
                            Container(
                                padding: EdgeInsets.only(
                                    top: MediaQuery
                                        .of(context)
                                        .size
                                        .height *
                                        0.006,
                                    bottom: MediaQuery
                                        .of(context)
                                        .size
                                        .height *
                                        0.006,
                                    left: MediaQuery
                                        .of(context)
                                        .size
                                        .height *
                                        0.008),
                                child: Text(
                                    "1. Is patient under treatment in the hospital?",
                                    style: TextStyle(inherit: true,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 17.0, color: Colors.blue[900]))),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: <Widget>[
                                ActionChip(
                                  shape: StadiumBorder(side: BorderSide()),
                                  label: Text("YES",
                                      style: TextStyle(
                                        color: _1questionvaluesend == "Y"
                                            ? Colors.white
                                            : Colors.black,

                                      )
                                  ),
                                  labelStyle: TextStyle(
                                      color: Colors.black, fontSize: MediaQuery
                                      .of(context)
                                      .size
                                      .height * 0.023),
                                  backgroundColor: _1questionvaluesend == "Y"
                                      ? Colors.green
                                      : Colors.white,
                                  onPressed: () => _handle1questionchanges(0),
                                ),

                                ActionChip(
                                  shape: StadiumBorder(side: BorderSide()),
                                  label: Text("NO",
                                      style: TextStyle(
                                        color: _1questionvaluesend == "N"
                                            ? Colors.white
                                            : Colors.black,

                                      )
                                  ),
                                  labelStyle: TextStyle(
                                      color: Colors.black, fontSize: MediaQuery
                                      .of(context)
                                      .size
                                      .height * 0.023),
                                  backgroundColor: _1questionvaluesend == "N"
                                      ? Colors.red
                                      : Colors.white,
                                  onPressed: () {
                                    _handle1questionchanges(1);


                                  },
                                ),






                              ],
                            ),


                          ],
                        ),
                      ),
                    ),






                    //question 2
                    Visibility(
                      visible: statusval == "N" ? true : false,
                      child:
                      Container(
                        margin: EdgeInsets.only(left: 10, right: 10, bottom: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                              padding: EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "2. Is the patient admitted for the above-mentioned procedure? ",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 17.0,
                                        color: Colors.blue[900], // Blue color for the first part
                                      ),
                                    ),
                                    TextSpan(
                                      text: "(Talk to the patient and confirm)",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 17.0,
                                        color: Colors.red, // Red color for the second part
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: <Widget>[
                                ActionChip(
                                  shape: StadiumBorder(side: BorderSide()),
                                  label: Text("YES",
                                      style: TextStyle(
                                        color: _2questionvaluesend == "Y"
                                            ? Colors.white
                                            : Colors.black,

                                      )
                                  ),
                                  labelStyle: TextStyle(
                                      color: Colors.black, fontSize: MediaQuery
                                      .of(context)
                                      .size
                                      .height * 0.023),
                                  backgroundColor: _2questionvaluesend == "Y"
                                      ? Colors.green
                                      : Colors.white,
                                  onPressed: () => _handle2questionchanges(5),
                                ),

                                ActionChip(
                                  shape: StadiumBorder(side: BorderSide()),
                                  label: Text("NO",
                                      style: TextStyle(
                                        color: _2questionvaluesend == "N"
                                            ? Colors.white
                                            : Colors.black,

                                      )
                                  ),
                                  labelStyle: TextStyle(
                                      color: Colors.black, fontSize: MediaQuery
                                      .of(context)
                                      .size
                                      .height * 0.023),
                                  backgroundColor: _2questionvaluesend == "N"
                                      ? Colors.red
                                      : Colors.white,
                                  onPressed: () => _handle2questionchanges(0),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),



                    //question 2 Remarks

                    Visibility(
                      visible: _2questionvaluesend == "N"
                          ? true
                          : false,
                      child:
                      Container(
                        padding: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.020,
                            right: MediaQuery.of(context).size.height * 0.00,
                            top: MediaQuery.of(context).size.height * 0.00,
                            bottom: MediaQuery.of(context).size.height * 0.010),
                        width: double.infinity,
                        // height: SizeConfig.blockSizeVertical * 15,
                        /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                padding: EdgeInsets.only(
                                    left: MediaQuery.of(context).size.height * 0.00,
                                    right: 0,
                                    top: MediaQuery.of(context).size.height * 0.0,
                                    bottom: MediaQuery.of(context).size.height * 0.005),
                                child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: <Widget>[





                                      Expanded(
                                        flex: 2,
                                        child:
                                        Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.only(
                                                    left: MediaQuery.of(context).size.height * 0.00,
                                                    right: MediaQuery.of(context).size.height * 0.00,
                                                    top: MediaQuery.of(context).size.height * 0.0,
                                                    bottom: MediaQuery.of(context).size.height * 0.00),
                                                child:
                                                Text( "Write patient reply:",
                                                  style: TextStyle(
                                                    // color: Colors.blue[600],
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
                                        flex: 3,
                                        child:
                                        Column(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: <Widget>[


                                              Container(
                                                padding: new EdgeInsets.only(
                                                    left: MediaQuery.of(context).size.height * 0.025,
                                                    right: MediaQuery.of(context).size.height * 0.025,
                                                    top: MediaQuery.of(context).size.height * 0.005,
                                                    bottom: MediaQuery.of(context).size.height * 0.00),
                                                child: new TextFormField(
                                                  textInputAction: TextInputAction.done,
                                                  autofocus: false,
                                                  keyboardType: TextInputType.multiline,
                                                  maxLines: 2,
                                                  controller: patientadmitTextController,
                                                  textCapitalization: TextCapitalization.characters,
                                                  style: TextStyle(color: Colors.black),
                                                  decoration: new InputDecoration(
                                                    isDense: true,
                                                    contentPadding: EdgeInsets.fromLTRB(
                                                      MediaQuery.of(context).size.height * 0.025,
                                                      MediaQuery.of(context).size.height * 0.015,
                                                      MediaQuery.of(context).size.height * 0.025,
                                                      MediaQuery.of(context).size.height * 0.015,
                                                    ),
                                                    filled: true,
                                                    fillColor: Colors.white10,
                                                    hintText: "Enter Reply",
                                                    hintStyle: TextStyle(color: Colors.black26),
                                                    focusedBorder: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(5.0),
                                                      borderSide: BorderSide(color: Colors.lightBlue),
                                                    ),
                                                    enabledBorder: OutlineInputBorder(
                                                      borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                                      borderSide: BorderSide(color: Colors.grey),
                                                    ),
                                                    // prefixIcon: Icon(Icons.person, color: Colors.black45,),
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
                    ),






                    Visibility(
                      visible: statusval == "N" ? true : false,
                      child:
                      Container(

                          margin: EdgeInsets.only(
                              top: MediaQuery
                                  .of(context)
                                  .size
                                  .height *
                                  0.02,
                              bottom: MediaQuery
                                  .of(context)
                                  .size
                                  .height *
                                  0.02,
                              left: MediaQuery
                                  .of(context)
                                  .size
                                  .height *
                                  0.00),
                          alignment: Alignment.center,
                          padding: const EdgeInsets.only(left: 0.0),
                          child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: <Widget>[


                                Container(

                                  width:MediaQuery.of(context).size.height * 0.160 ,

                                  decoration: BoxDecoration(
                                      borderRadius:
                                      BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                      gradient: LinearGradient(
                                          begin: Alignment.centerRight,
                                          end: Alignment.center,
                                          stops: [
                                            0.5,
                                            0.9
                                          ],
                                          colors: [
                                            Color(0xff025877),
                                            Color(0xff025877),
                                          ])),
                                  alignment: Alignment.center,
                                  padding: EdgeInsets.only(left: 0.0),
                                  // child: FlatButton(
                                  //   onPressed: () async {
                                  //
                                  //     DoAPItosubmitdata();
                                  //
                                  //     /* setState(() {
                                  //     });*/
                                  //
                                  //   },
                                  //   child: Text("Submit",
                                  //       textAlign: TextAlign.center,
                                  //       style: TextStyle(
                                  //           color: Colors.white,
                                  //           fontSize: MediaQuery.of(context).size.height * 0.026)),
                                  // ),
                                  child: TextButton(
                                    onPressed: () async {
                                      DoAPItosubmitdata();

                                      /* setState(() {
                                       }); */
                                    },

                                    child: Text(
                                      "Submit",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: MediaQuery.of(context).size.height * 0.026,
                                      ),
                                    ),
                                  ),

                                ),
                              ])),
                    ),





                  ],
                ),
              ),
            ),


          ),
        );
      // );
  }




  void DoAPIforData() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        progressDialog?.showMaterial(
            title: "Loading Data", message: "Please wait");

        var user = await apiService.getOnBedCasedetails(widget.caseidval);

        try {
          if (user.getdcnwhcasedetails.isEmpty) {
            setState(() {
              displayfinallistmain = user.getdcnwhcasedetails;

              caseidval = displayfinallistmain[0].caseId  ?? "NA" ;
              patnameval =  displayfinallistmain[0].patientName ?? "NA" ;
              healthcardval = displayfinallistmain[0].healthCardNo ?? "NA" ;
              hospnameval = displayfinallistmain[0].hospitalName ?? "NA" ;
              statusval = displayfinallistmain[0].questionaryFlag ?? "NA" ;
              casestatusval = displayfinallistmain[0].caseStatus ?? "NA" ;
              specialityval = displayfinallistmain[0].specialty ?? "NA";
              procedureval = displayfinallistmain[0].procedure  ?? "NA" ;
              lastupdatedval = displayfinallistmain[0].lstUpdDt ?? "NA" ;

              hosptalidval = displayfinallistmain[0].hospId  ?? "NA" ;
              userUidval = displayfinallistmain[0].userId  ?? "NA" ;





            });
            progressDialog?.dismiss();

            /*final snackBar = SnackBar(content: Text(" Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
            */
          }
        } catch (_) {
          excep = user;
          String errormessage = excep.message ?? '';
          if (errormessage != null) {
            progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            customalert.showError(context);
          }
        }
        progressDialog?.dismiss();
        setState(() {
          displayfinallistmain = user.getdcnwhcasedetails;
          caseidval = displayfinallistmain[0].caseId  ??  "NA" ;
          patnameval =  displayfinallistmain[0].patientName ??  "NA" ;
          healthcardval = displayfinallistmain[0].healthCardNo ??  "NA" ;
          hospnameval = displayfinallistmain[0].hospitalName ??  "NA" ;
          statusval = displayfinallistmain[0].questionaryFlag ??  "NA" ;
          casestatusval = displayfinallistmain[0].caseStatus ??  "NA" ;
          specialityval = displayfinallistmain[0].specialty ??  "NA" ;
          procedureval = displayfinallistmain[0].procedure  ??  "NA" ;
          lastupdatedval = displayfinallistmain[0].lstUpdDt  ??  "NA" ;
          hosptalidval = displayfinallistmain[0].hospId  ??  "NA" ;
          userUidval = displayfinallistmain[0].userId  ??  "NA" ;

        });

      } else {
        progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }




  void DoAPItosubmitdata() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {


        if(_1questionvalue == -1)
        {
          final snackBar = SnackBar(
            duration: const Duration(seconds: 3),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            content: Text(" Please Select Patient under treatment Question",  style: TextStyle(
              color: Colors.white,
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.normal,
              fontSize:   MediaQuery.of(context).size.height * 0.024,
            ),),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else if(_2questionvalue == -1 ){
          final snackBar = SnackBar(
            duration: const Duration(seconds: 3),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            content: Text(" Please Select Patient admitted for mentioned Procedure Question",  style: TextStyle(
              color: Colors.white,
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.normal,
              fontSize:   MediaQuery.of(context).size.height * 0.024,
            ),),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);

        }

        else if(_2questionvaluesend == "N" &&  patientadmitTextController.text == ""){
          final snackBar = SnackBar(
            duration: const Duration(seconds: 3),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            content: Text(" Please enter patient reply",  style: TextStyle(
              color: Colors.white,
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.normal,
              fontSize:   MediaQuery.of(context).size.height * 0.024,
            ),),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);

        }



        else {


          // Do Api Call
          progressDialog?.showMaterial(
              title: "Loading Data", message: "Please wait");

           user = await apiService.SubmitDcOnBetNwhData(
              caseidval,
              hosptalidval,
              hospnameval,
              widget.districtidval,
              _1questionvaluesend ?? '',
              userUidval,
              _2questionvaluesend ?? '',
              patientadmitTextController.text


          );

          if (user?.message  != null) {
            progressDialog?.dismiss();

            final snackBar = SnackBar(
              duration: const Duration(seconds: 2),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              content: Text(user!.message!,  style: TextStyle(
                color: Colors.white,
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.normal,
                fontSize:   MediaQuery.of(context).size.height * 0.024,
              ),),
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);


            Future.delayed(Duration(seconds: 3), () {
              Navigator.of(context).pop();
             /* Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (BuildContext context) => CEONWHonbedCases3A(
                    widget.districtidval,
                    widget.hospitaltypeval,
                    widget.myselectedNwhHospital,
                    widget.hospitalidval,
                    widget.specialitycodeval,
                  ),
                ),
                    (Route route) => false,
              );*/
            });


          } else if (user?.status != null) {
            progressDialog?.dismiss();

            final snackBar = SnackBar(
              duration: const Duration(seconds: 2),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              content: Text(user!.status!,  style: TextStyle(
                color: Colors.white,
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.normal,
                fontSize:   MediaQuery.of(context).size.height * 0.024,
              ),),
              /* action: SnackBarAction(
              label:"OK",
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                  builder: (BuildContext context) => NavigationHomeScreen("DCONBedNwh"),), (Route route) => false,);
              },
            ),*/
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);

            Future.delayed(Duration(seconds: 3), () {
              Navigator.of(context).pop();
             /* Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (BuildContext context) => CEONWHonbedCases3A(
                    widget.districtidval,
                    widget.hospitaltypeval,
                    widget.myselectedNwhHospital,
                    widget.hospitalidval,
                    widget.specialitycodeval,

                  ),
                ),
                    (Route route) => false,
              );*/
            });

          } else {
            progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text("No Data Found"));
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

}
