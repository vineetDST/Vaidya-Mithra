import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/services.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';
import 'package:ysr_mithra/Providers/Download/download_service.dart';
import 'package:ysr_mithra/models/CeoDistrictListNwh.dart';
import 'package:ysr_mithra/models/MedcoPatientsList.dart';
import 'package:ysr_mithra/models/dcnwhcountsbyhospital.dart';
import 'package:ysr_mithra/models/dcnwhdrophospitallist.dart';
import 'package:ysr_mithra/models/dcnwhonbedcasesmodelmain.dart';
import 'package:ysr_mithra/models/dcnwhonbedcountbytype.dart';
import 'package:ysr_mithra/models/dconbedcaseslist2b.dart';
import 'package:ysr_mithra/models/dconbewnwhlist2a.dart';
import 'package:ysr_mithra/models/getcardfinallist.dart';
import 'package:ysr_mithra/models/getdistricts.dart';
import 'package:ysr_mithra/screens/CEONWHOnBedCases/ceonwhonbedcases2A.dart';
import 'package:ysr_mithra/screens/CEONWHOnBedCases/ceonwhonbedcases2B.dart';
import 'package:ysr_mithra/screens/DCNWHonbedCases/dcnwhonbedcases2A.dart';
import 'package:ysr_mithra/screens/DCNWHonbedCases/dcnwhonbedcases2B.dart';
import 'package:ysr_mithra/screens/DischargedPatients/discharge_patient2nd.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/testing/testsearch.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/user_secure_storage.dart';
import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import 'package:universal_html/html.dart' as html;
import 'package:path/path.dart' as path;
import 'dart:typed_data';
// import 'package:document_file_save_plus/document_file_save_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:file_picker/file_picker.dart';


import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as path;
import 'package:flutter/services.dart';
import 'dart:io';

import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/services.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';
import 'package:ysr_mithra/models/MedcoPatientsList.dart';
import 'package:ysr_mithra/models/dcnwhcountsbyhospital.dart';
import 'package:ysr_mithra/models/dcnwhdrophospitallist.dart';
import 'package:ysr_mithra/models/dcnwhonbedcasesmodelmain.dart';
import 'package:ysr_mithra/models/dcnwhonbedcountbytype.dart';
import 'package:ysr_mithra/models/dconbedcaseslist2b.dart';
import 'package:ysr_mithra/models/dconbewnwhlist2a.dart';
import 'package:ysr_mithra/models/getcardfinallist.dart';
import 'package:ysr_mithra/models/getdistricts.dart';
import 'package:ysr_mithra/screens/DCNWHonbedCases/dcnwhonbedcases2A.dart';
import 'package:ysr_mithra/screens/DCNWHonbedCases/dcnwhonbedcases2B.dart';
import 'package:ysr_mithra/screens/DCNWHonbedCases/dcnwhonbedcases3C.dart';
import 'package:ysr_mithra/screens/DischargedPatients/discharge_patient2nd.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/user_secure_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:device_info_plus/device_info_plus.dart';

import 'package:dio/dio.dart';
import 'dart:typed_data';
import 'dart:io';

class CEONWHonbedCasesScreen extends StatefulWidget {
  @override
  _CEONWHonbedCasesScreenState createState() => _CEONWHonbedCasesScreenState();
}

class _CEONWHonbedCasesScreenState extends State<CEONWHonbedCasesScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  APIService apiService = new APIService();
  ConnectivityService connectivityservice = new ConnectivityService();
  ExceptionHandle excep = ExceptionHandle();
  ProgressDialog? progressDialog;

  String? myhospitaltype = "All";
  String myhospitaltypesendval = "";
  List hospitaltypeList = ["All", "Corp", "Govt"];

  String districtnameval = "";
  String districtidval = "";
  String onbednwhcount = "";
  String onbedcasescount = "";
  String onbedsubmittedcasescount = "";
  String? myselectedNwhHospital;
  String? Selecteddistid = "25";
  String SelectedHospitalName = "";

  String patientavailable = "";
  String patientnotavailable = "";


  String OnBedNWHSVisited = "";




  String? savefileval;

  List<DCNWHdrophospitallistList> dcnewhdrophospitallistmain = [];

  List<CEONWHDistrictList> ceonwhdropDistlistmain = [];

  List<DCNWHonbedCasesList> dcnwhonbedcaseslistval = [];

  List<DCNWHcountsbyhosp> dcnewhcountsbyhospval = [];

  List<DCNWHlist2A> dcnwh2ahosplist = [];

  List<DCNWHCaseslist2B> dcnwhcases2blist = [];

  List<DCNWHonbedcountbytype> dconbedcountbytype = [];
   

  CustomAlert customalert = new CustomAlert();
  static const platform = MethodChannel('com.example.download/notifications');

  @override
  void initState() {
    doInitialApiCall();
    super.initState();
  }

  Future doInitialApiCall() async {
    DoAPICallForInitialData();
    GetDistrictsList();
  }

  @override
  Widget build(BuildContext context) {
    /* SizeConfig().init(context);
    FocusScope.of(context).requestFocus(new FocusNode());*/
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);

    /*if (Selecteddistid == null) {
      hospitaltypeList = [];
    } else {
      hospitaltypeList = ["All", "Corp", "Govt"];
    }*/

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("NWH Onbed Cases"), centerTitle: true,
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
          ]),
      body: Scrollbar(
        child: ListView(
          children: <Widget>[
            Container(
              margin:
              EdgeInsets.all(MediaQuery
                  .of(context)
                  .size
                  .height * 0.002),

              /*    decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            stops: [0.5, 0.9],
            colors: [Colors.green[400], Colors.green[300]])),*/
              child: Card(
                color: Colors.green[700],
                // color: Colors.blueGrey[50],
                // color:    [Colors.green[400], Colors.green[300]],
                child: Container(
                  padding: EdgeInsets.only(
                      left: MediaQuery
                          .of(context)
                          .size
                          .height * 0.003,
                      right: MediaQuery
                          .of(context)
                          .size
                          .height * 0.003,
                      bottom: MediaQuery
                          .of(context)
                          .size
                          .height * 0.003,
                      top: MediaQuery
                          .of(context)
                          .size
                          .height * 0.003),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          padding: EdgeInsets.only(
                              left: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.005,
                              right: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.005,
                              top: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.015,
                              bottom: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.0),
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
                                      left: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00,
                                      right: 0,
                                      top: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.0,
                                      bottom:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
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
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.00,
                                                      right:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005,
                                                      top:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.0,
                                                      bottom:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005),
                                                  child: Text(
                                                    "Hospital State",
                                                    style: TextStyle(
                                                      // color: Colors.blue[600],
                                                        color: Colors.white,
                                                        fontSize: MediaQuery
                                                            .of(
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
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005,
                                                      right:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005,
                                                      top:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.00,
                                                      bottom:
                                                      MediaQuery
                                                          .of(context)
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
                                                          padding: EdgeInsets
                                                              .only(
                                                              left: MediaQuery
                                                                  .of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery
                                                                  .of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom: MediaQuery
                                                                  .of(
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
                                                                          padding: EdgeInsets
                                                                              .only(
                                                                              left: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.00,
                                                                              right: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.005,
                                                                              top: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.0,
                                                                              bottom: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.005),
                                                                          child:
                                                                          Text(
                                                                            ":",
                                                                            style: TextStyle(
                                                                                color: Colors
                                                                                    .black,
                                                                                fontWeight: FontWeight
                                                                                    .bold,
                                                                                fontSize: MediaQuery
                                                                                    .of(
                                                                                    context)
                                                                                    .size
                                                                                    .height *
                                                                                    0.022),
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
                                                                          "Andhra Pradesh",
                                                                          style: TextStyle(
                                                                              color: Colors
                                                                                  .black,
                                                                              // fontWeight: FontWeight.bold,
                                                                              fontSize: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.024),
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
                              left: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.005,
                              right: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.005,
                              top: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.015,
                              bottom:
                              MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.015),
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
                                      left: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00,
                                      right: 0,
                                      top: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.0,
                                      bottom:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00),
                                  child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                      MainAxisAlignment.start,
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Container(
                                          padding: EdgeInsets.only(
                                              left: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.00,
                                              right: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.005,
                                              top: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.0,
                                              bottom: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.005),
                                          child: Text(
                                            "Hospital District",
                                            style: TextStyle(
                                                color: Colors.white,
                                                // color: Colors.blue[600],
                                                fontSize: MediaQuery
                                                    .of(context)
                                                    .size
                                                    .height *
                                                    0.022),
                                          ),
                                        ),
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                                MediaQuery
                                                    .of(context)
                                                    .size
                                                    .height *
                                                    0.012),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(spreadRadius: 1),
                                            ],
                                          ),
                                          padding: EdgeInsets.only(
                                              left: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.0,
                                              right: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.0,
                                              top: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.00),
                                          // color: Colors.white,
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
                                                      value: Selecteddistid,
                                                      iconSize:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.040,
                                                      // icon: (null),
                                                      style: TextStyle(
                                                        color: Colors.black54,
                                                        fontSize: MediaQuery
                                                            .of(
                                                            context)
                                                            .size
                                                            .height *
                                                            0.022,
                                                      ),
                                                      hint: Text(
                                                        'Select District',
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                      onChanged:
                                                          (String? newValue) {
                                                        setState(() {
                                                          Selecteddistid =
                                                              newValue ?? '';
                                                          SelectedHospitalName =
                                                          "";
                                                          myselectedNwhHospital =
                                                          null;
                                                          dcnewhdrophospitallistmain
                                                              .clear();
                                                          print(Selecteddistid);
                                                        });

                                                        DoAPICallForInitialData();
                                                      },
                                                      items: ceonwhdropDistlistmain
                                                          ?.map(
                                                              (
                                                              getceonwhdistricts) {
                                                            String slocname =
                                                                getceonwhdistricts
                                                                    .distId ?? '';
                                                            // print(slocname);
                                                            return new DropdownMenuItem(
                                                              child: new Text(
                                                                getceonwhdistricts
                                                                    .distName !=
                                                                    null
                                                                    ? "${getceonwhdistricts
                                                                    .distName}"
                                                                    : "District Name",
                                                                overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                              ),
                                                              value:
                                                              getceonwhdistricts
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
                              ]),
                        ),

                        // Hospital Type
                        Container(
                          padding: EdgeInsets.only(
                              left: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.005,
                              right: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.005,
                              top: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.015,
                              bottom: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.0),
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
                                      left: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00,
                                      right: 0,
                                      top: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.0,
                                      bottom:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.010),
                                  child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                      MainAxisAlignment.start,
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Container(
                                          padding: EdgeInsets.only(
                                              left: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.00,
                                              right: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.005,
                                              top: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.0,
                                              bottom: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.005),
                                          child: Text(
                                            "Hospital Type",
                                            style: TextStyle(
                                                color: Colors.white,
                                                // color: Colors.blue[600],
                                                fontSize: MediaQuery
                                                    .of(context)
                                                    .size
                                                    .height *
                                                    0.022),
                                          ),
                                        ),
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                                MediaQuery
                                                    .of(context)
                                                    .size
                                                    .height *
                                                    0.012),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(spreadRadius: 1),
                                            ],
                                          ),
                                          padding: EdgeInsets.only(
                                              left: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.00,
                                              right: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.00,
                                              top: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.00),
                                          // color: Colors.white,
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
                                                      value: myhospitaltype,
                                                      iconSize:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.040,
                                                      icon: (null),
                                                      style: TextStyle(
                                                        color: Colors.black54,
                                                        fontSize: MediaQuery
                                                            .of(
                                                            context)
                                                            .size
                                                            .height *
                                                            0.022,
                                                      ),
                                                      hint: Text(
                                                        'Select Type',
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                      onChanged:
                                                          (String? newValue) {
                                                        setState(() {
                                                          myhospitaltype =
                                                              newValue ?? '';
                                                          myselectedNwhHospital =
                                                          null;
                                                          SelectedHospitalName =
                                                          "";

                                                          dcnewhdrophospitallistmain
                                                              .clear();

                                                          if (myhospitaltype ==
                                                              "All") {
                                                            myhospitaltypesendval =
                                                            "";
                                                          } else
                                                          if (myhospitaltype ==
                                                              "Corp") {
                                                            myhospitaltypesendval =
                                                            "C";
                                                          } else {
                                                            myhospitaltypesendval =
                                                            "G";
                                                          }
                                                          DoAPICallForNWHDropDownProg();
                                                          DoAPIOnBedcountbytype();
                                                          print(myhospitaltype);
                                                        });
                                                      },
                                                      items: hospitaltypeList
                                                          ?.map((item) {
                                                        return new DropdownMenuItem(
                                                          child: new Text(
                                                            item,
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
                              ]),
                        ),

                        // NWH Hospital List
                        Container(
                          padding: EdgeInsets.only(
                              left: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.005,
                              right: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.005,
                              top: MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.015,
                              bottom:
                              MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.015),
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
                                      left: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00,
                                      right: 0,
                                      top: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.0,
                                      bottom:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.010),
                                  child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                      MainAxisAlignment.start,
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Container(
                                          padding: EdgeInsets.only(
                                              left: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.00,
                                              right: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.005,
                                              top: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.0,
                                              bottom: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.005),
                                          child: Text(
                                            "NWH Name",
                                            style: TextStyle(
                                                color: Colors.white,
                                                // color: Colors.blue[600],
                                                fontSize: MediaQuery
                                                    .of(context)
                                                    .size
                                                    .height *
                                                    0.022),
                                          ),
                                        ),
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                                MediaQuery
                                                    .of(context)
                                                    .size
                                                    .height *
                                                    0.012),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(spreadRadius: 1),
                                            ],
                                          ),
                                          padding: EdgeInsets.only(
                                              left: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.0,
                                              right: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.0,
                                              top: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.00),
                                          // color: Colors.white,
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
                                                      myselectedNwhHospital,
                                                      iconSize:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.040,
                                                      // icon: (null),
                                                      style: TextStyle(
                                                        color: Colors.black54,
                                                        fontSize: MediaQuery
                                                            .of(
                                                            context)
                                                            .size
                                                            .height *
                                                            0.022,
                                                      ),
                                                      hint: Text(
                                                        'Select NWH',
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                      onChanged:
                                                          (String? newValue) {
                                                        setState(() {
                                                          myselectedNwhHospital =
                                                              newValue;
                                                          DoAPICallForCountsByNWH();
                                                          print(
                                                              myselectedNwhHospital);
                                                        });
                                                      },
                                                      items: dcnewhdrophospitallistmain
                                                          ?.map(
                                                              (
                                                              getdcnewhdrophospitallist) {
                                                            String slocname =
                                                                getdcnewhdrophospitallist
                                                                    .hospId ?? '';
                                                            // print(slocname);
                                                            return new DropdownMenuItem(
                                                              child: new Text(
                                                                getdcnewhdrophospitallist
                                                                    .hospName !=
                                                                    null
                                                                    ? "${getdcnewhdrophospitallist
                                                                    .hospName}"
                                                                    : "Hospital Name",
                                                                overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                              ),
                                                              value:
                                                              getdcnewhdrophospitallist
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
                              ]),
                        ),

                        // Clear
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              Selecteddistid = null;
                              myhospitaltype = null;
                              myselectedNwhHospital = null;
                              dcnewhdrophospitallistmain.clear();

                              onbednwhcount = "0";
                              onbedcasescount = "0";
                              SelectedHospitalName = "";

                              /* procsubcategorylistMain
                                  .clear();
                              categoryselectedvalue =
                              null;
                              _1questionvalue =
                              -1;
                              _1questionvaluesend =
                              "";
                              ipboolval =
                              false;
                              shorttermboolval =
                              false;
                              daycareboolval =
                              false;*/
                            });
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(
                                vertical:
                                MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.010,
                                horizontal:
                                MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.0),
                            alignment: Alignment.center,
                            padding: const EdgeInsets.only(left: 0.0),
                            child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: <Widget>[
                                  Container(
                                    width: MediaQuery
                                        .of(context)
                                        .size
                                        .height *
                                        0.160,
                                    height: MediaQuery
                                        .of(context)
                                        .size
                                        .height *
                                        0.060,
                                    margin: EdgeInsets.only(
                                        left:
                                        MediaQuery
                                            .of(context)
                                            .size
                                            .height *
                                            0.020,
                                        right:
                                        MediaQuery
                                            .of(context)
                                            .size
                                            .height *
                                            0.020,
                                        bottom:
                                        MediaQuery
                                            .of(context)
                                            .size
                                            .height *
                                            0.00,
                                        top:
                                        MediaQuery
                                            .of(context)
                                            .size
                                            .height *
                                            0.00),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                            MediaQuery
                                                .of(context)
                                                .size
                                                .height *
                                                0.028),
                                        gradient: LinearGradient(
                                            begin: Alignment.centerLeft,
                                            end: Alignment.centerRight,
                                            stops: [
                                              0.5,
                                              0.9
                                            ],
                                            colors: [
                                              Colors.white,
                                              Colors.white
                                            ])),
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.only(left: 0.0),
                                    // height:
                                    // MediaQuery.of(context).size.height * 0.070,
                                    child: Text("Reset",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: MediaQuery
                                                .of(context)
                                                .size
                                                .height *
                                                0.026)),
                                  ),
                                ]),
                          ),
                        ),
                      ]),
                ),
              ),
            ),


            Container(
              padding: EdgeInsets.only(
                  left: MediaQuery
                      .of(context)
                      .size
                      .height * 0.00,
                  right: MediaQuery
                      .of(context)
                      .size
                      .height * 0.00,
                  bottom: MediaQuery
                      .of(context)
                      .size
                      .height * 0.00,
                  top: MediaQuery
                      .of(context)
                      .size
                      .height * 0.015),
              child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      flex: 1,
                      child:
                      Container(
                        margin: EdgeInsets.only(
                            left: MediaQuery
                                .of(context)
                                .size
                                .height * 0.010,
                            right: MediaQuery
                                .of(context)
                                .size
                                .height * 0.010,
                            top: MediaQuery
                                .of(context)
                                .size
                                .height * 0.01,
                            bottom: MediaQuery
                                .of(context)
                                .size
                                .height * 0.0),
                        padding: EdgeInsets.only(
                            left: MediaQuery
                                .of(context)
                                .size
                                .height * 0.008,
                            right: MediaQuery
                                .of(context)
                                .size
                                .height * 0.008,
                            top: MediaQuery
                                .of(context)
                                .size
                                .height * 0.015,
                            bottom: MediaQuery
                                .of(context)
                                .size
                                .height * 0.0),
                        width: double.infinity,
                        // height: SizeConfig.blockSizeVertical * 15,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.005),
                          color: Color(0xffFFEFEF),
                          border: Border.all(
                            color: Color(0xffFFC8C8),
                            width: MediaQuery
                                .of(context)
                                .size
                                .height * 0.001,
                          ),
                        ),

                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                padding: EdgeInsets.only(
                                    left: MediaQuery
                                        .of(context)
                                        .size
                                        .height *
                                        0.00,
                                    right:
                                    MediaQuery
                                        .of(context)
                                        .size
                                        .height *
                                        0.00,
                                    bottom:
                                    MediaQuery
                                        .of(context)
                                        .size
                                        .height *
                                        0.010,
                                    top: MediaQuery
                                        .of(context)
                                        .size
                                        .height *
                                        0.00),
                                child: Text(
                                  "OnBed NWH's",
                                  style: TextStyle(
                                      color: Color(0xffCB0000),
                                      fontWeight: FontWeight.bold,
                                      fontSize:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.022),
                                ),
                              ),


                              // To Be Visited
                              GestureDetector(
                                onTap: () {
                                  print(onbednwhcount);
                                  if (onbednwhcount == "" ||
                                      onbednwhcount == "0") {} else {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (BuildContext context) {
                                          return CEONWHonbedhospitalsListScreen(
                                              Selecteddistid ?? '',
                                              myhospitaltypesendval,
                                              myselectedNwhHospital == null
                                                  ? ""
                                                  : myselectedNwhHospital!,
                                              SelectedHospitalName);
                                        },
                                      ),
                                    );
                                  }
                                },
                                child:
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00,
                                      right:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00,
                                      bottom:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.010,
                                      top: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00),
                                  child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                      MainAxisAlignment.start,
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: <Widget>[


                                        Expanded(
                                          flex: 6,
                                          child: Column(
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.00,
                                                      right:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005,
                                                      top:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.0,
                                                      bottom:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005),
                                                  child: Text(
                                                    "Total hospital count",
                                                    style: TextStyle(
                                                      // color: Colors.blue[600],
                                                        color: Colors.black87,
                                                        fontSize: MediaQuery
                                                            .of(
                                                            context)
                                                            .size
                                                            .height *
                                                            0.020),
                                                  ),
                                                ),
                                              ]),
                                        ),
                                        Expanded(
                                          flex: 3,
                                          child: Column(
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005,
                                                      right:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005,
                                                      top:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.00,
                                                      bottom:
                                                      MediaQuery
                                                          .of(context)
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
                                                          padding: EdgeInsets
                                                              .only(
                                                              left: MediaQuery
                                                                  .of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery
                                                                  .of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom: MediaQuery
                                                                  .of(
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
                                                                          padding: EdgeInsets
                                                                              .only(
                                                                              left: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.00,
                                                                              right: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.005,
                                                                              top: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.0,
                                                                              bottom: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.005),
                                                                          child:
                                                                          Text(
                                                                            ":",
                                                                            style: TextStyle(
                                                                                color: Colors
                                                                                    .black,
                                                                                fontWeight: FontWeight
                                                                                    .bold,
                                                                                fontSize: MediaQuery
                                                                                    .of(
                                                                                    context)
                                                                                    .size
                                                                                    .height *
                                                                                    0.02),
                                                                          ),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Expanded(
                                                                  flex: 8,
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
                                                                          onbednwhcount !=
                                                                              null
                                                                              ? onbednwhcount
                                                                              : "",
                                                                          style: TextStyle(
                                                                              color: Colors
                                                                                  .black,
                                                                              fontWeight: FontWeight
                                                                                  .bold,
                                                                              fontSize: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.02),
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


                              // Visited
                              GestureDetector(
                                onTap: () async {
                                  if (OnBedNWHSVisited == "" ||
                                      OnBedNWHSVisited == "0") {} else {
                                    _downloadFileNew();


                                    /* final provider = Provider.of<DownloadService>(context, listen: false);
                                        if (await provider.checkPermission()) {
                                        provider.downloadFile(
                                        context: context,
                                        //Prod using Domain Name -- After TDP Govt
                                        url: apiService.BaseUrl + 'miscellaneous/getCaseWiseSubmitCaseDetails',
                                        fileExtension: "xlsx",
                                        filename: "CEOExcel",
                                        );
                                        }*/

                                  }
                                }, child:
                              Container(
                                padding: EdgeInsets.only(
                                    left: MediaQuery
                                        .of(context)
                                        .size
                                        .height *
                                        0.00,
                                    right:
                                    MediaQuery
                                        .of(context)
                                        .size
                                        .height *
                                        0.00,
                                    bottom:
                                    MediaQuery
                                        .of(context)
                                        .size
                                        .height *
                                        0.010,
                                    top: MediaQuery
                                        .of(context)
                                        .size
                                        .height *
                                        0.00),
                                child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                    MainAxisAlignment.start,
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: <Widget>[


                                      Expanded(
                                        flex: 6,
                                        child: Column(
                                            mainAxisAlignment:
                                            MainAxisAlignment.start,
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.only(
                                                    left:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.00,
                                                    right:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.005,
                                                    top:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.0,
                                                    bottom:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.005),
                                                child: Text(
                                                  "Visited",
                                                  style: TextStyle(
                                                    // color: Colors.blue[600],
                                                      color: Colors.black87,
                                                      fontSize: MediaQuery
                                                          .of(
                                                          context)
                                                          .size
                                                          .height *
                                                          0.020),
                                                ),
                                              ),
                                            ]),
                                      ),
                                      Expanded(
                                        flex: 3,
                                        child: Column(
                                            mainAxisAlignment:
                                            MainAxisAlignment.start,
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.only(
                                                    left:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.005,
                                                    right:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.005,
                                                    top:
                                                    MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height *
                                                        0.00,
                                                    bottom:
                                                    MediaQuery
                                                        .of(context)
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
                                                        padding: EdgeInsets
                                                            .only(
                                                            left: MediaQuery
                                                                .of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.00,
                                                            right: 0,
                                                            top: MediaQuery
                                                                .of(
                                                                context)
                                                                .size
                                                                .height *
                                                                0.0,
                                                            bottom: MediaQuery
                                                                .of(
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
                                                                        padding: EdgeInsets
                                                                            .only(
                                                                            left: MediaQuery
                                                                                .of(
                                                                                context)
                                                                                .size
                                                                                .height *
                                                                                0.00,
                                                                            right: MediaQuery
                                                                                .of(
                                                                                context)
                                                                                .size
                                                                                .height *
                                                                                0.005,
                                                                            top: MediaQuery
                                                                                .of(
                                                                                context)
                                                                                .size
                                                                                .height *
                                                                                0.0,
                                                                            bottom: MediaQuery
                                                                                .of(
                                                                                context)
                                                                                .size
                                                                                .height *
                                                                                0.005),
                                                                        child:
                                                                        Text(
                                                                          ":",
                                                                          style: TextStyle(
                                                                              color: Colors
                                                                                  .black,
                                                                              fontWeight: FontWeight
                                                                                  .bold,
                                                                              fontSize: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.02),
                                                                        ),
                                                                      ),
                                                                    ]),
                                                              ),
                                                              Expanded(
                                                                flex: 8,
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
                                                                        OnBedNWHSVisited !=
                                                                            null
                                                                            ? OnBedNWHSVisited
                                                                            : "",
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontWeight: FontWeight
                                                                                .bold,
                                                                            fontSize: MediaQuery
                                                                                .of(
                                                                                context)
                                                                                .size
                                                                                .height *
                                                                                0.02),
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
                            ]),
                      ),

                    ),
                    Expanded(
                      flex: 1,
                      child:


                      Container(
                        margin: EdgeInsets.only(
                            left: MediaQuery
                                .of(context)
                                .size
                                .height * 0.010,
                            right: MediaQuery
                                .of(context)
                                .size
                                .height * 0.010,
                            top: MediaQuery
                                .of(context)
                                .size
                                .height * 0.010,
                            bottom: MediaQuery
                                .of(context)
                                .size
                                .height * 0.0),
                        padding: EdgeInsets.only(
                            left: MediaQuery
                                .of(context)
                                .size
                                .height * 0.008,
                            right: MediaQuery
                                .of(context)
                                .size
                                .height * 0.008,
                            top: MediaQuery
                                .of(context)
                                .size
                                .height * 0.015,
                            bottom: MediaQuery
                                .of(context)
                                .size
                                .height * 0.0),
                        width: double.infinity,
                        // height: SizeConfig.blockSizeVertical * 15,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.005),
                          color: Color(0xffEEFFEF),
                          border: Border.all(
                            color: Color(0xff89BC8B),
                            width: MediaQuery
                                .of(context)
                                .size
                                .height * 0.001,
                          ),
                        ),

                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                padding: EdgeInsets.only(
                                    left: MediaQuery
                                        .of(context)
                                        .size
                                        .height *
                                        0.00,
                                    right:
                                    MediaQuery
                                        .of(context)
                                        .size
                                        .height *
                                        0.00,
                                    bottom:
                                    MediaQuery
                                        .of(context)
                                        .size
                                        .height *
                                        0.010,
                                    top: MediaQuery
                                        .of(context)
                                        .size
                                        .height *
                                        0.00),
                                child: Text(
                                  "OnBed Cases",
                                  style: TextStyle(
                                      color: Color(0xff149019),
                                      fontWeight: FontWeight.bold,
                                      fontSize:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.022),
                                ),
                              ),


                              // OnBed Cases To Be Visited
                              GestureDetector(
                                onTap: () {
                                  print(onbedcasescount);
                                  if (onbedcasescount == "" ||
                                      onbedcasescount == "0") {} else {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (BuildContext context) {
                                          return CEONWHonbedcasesListScreen(
                                              Selecteddistid ?? '',
                                              myhospitaltypesendval,
                                              myselectedNwhHospital == null
                                                  ? ""
                                                  : myselectedNwhHospital!,
                                              SelectedHospitalName);
                                        },
                                      ),
                                    );
                                  }
                                },
                                child:
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00,
                                      right:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00,
                                      bottom:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.010,
                                      top: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00),
                                  child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                      MainAxisAlignment.start,
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: <Widget>[


                                        Expanded(
                                          flex: 6,
                                          child: Column(
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.00,
                                                      right:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005,
                                                      top:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.0,
                                                      bottom:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005),
                                                  child: Text(
                                                    "To Be Visited",
                                                    style: TextStyle(
                                                      // color: Colors.blue[600],
                                                        color: Colors.black87,
                                                        fontSize: MediaQuery
                                                            .of(
                                                            context)
                                                            .size
                                                            .height *
                                                            0.020),
                                                  ),
                                                ),
                                              ]),
                                        ),
                                        Expanded(
                                          flex: 3,
                                          child: Column(
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005,
                                                      right:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005,
                                                      top:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.00,
                                                      bottom:
                                                      MediaQuery
                                                          .of(context)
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
                                                          padding: EdgeInsets
                                                              .only(
                                                              left: MediaQuery
                                                                  .of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery
                                                                  .of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom: MediaQuery
                                                                  .of(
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
                                                                          padding: EdgeInsets
                                                                              .only(
                                                                              left: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.00,
                                                                              right: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.005,
                                                                              top: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.0,
                                                                              bottom: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.005),
                                                                          child:
                                                                          Text(
                                                                            ":",
                                                                            style: TextStyle(
                                                                                color: Colors
                                                                                    .black,
                                                                                fontWeight: FontWeight
                                                                                    .bold,
                                                                                fontSize: MediaQuery
                                                                                    .of(
                                                                                    context)
                                                                                    .size
                                                                                    .height *
                                                                                    0.02),
                                                                          ),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Expanded(
                                                                  flex: 8,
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
                                                                          onbedcasescount !=
                                                                              null
                                                                              ? onbedcasescount
                                                                              : "",
                                                                          style: TextStyle(
                                                                              color: Colors
                                                                                  .black,
                                                                              fontWeight: FontWeight
                                                                                  .bold,
                                                                              fontSize: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.02),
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


                              // OnBed Cases Visited
                              GestureDetector(
                                onTap: () {
                                  if (onbedsubmittedcasescount == "" ||
                                      onbedsubmittedcasescount == "0") {} else {
                                    _downloadOnBedCasesVisited();
                                  }
                                },
                                child:
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00,
                                      right:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00,
                                      bottom:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.010,
                                      top: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00),
                                  child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                      MainAxisAlignment.start,
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: <Widget>[


                                        Expanded(
                                          flex: 6,
                                          child: Column(
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.00,
                                                      right:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005,
                                                      top:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.0,
                                                      bottom:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005),
                                                  child: Text(
                                                    "Visited",
                                                    style: TextStyle(
                                                      // color: Colors.blue[600],
                                                        color: Colors.black87,
                                                        fontSize: MediaQuery
                                                            .of(
                                                            context)
                                                            .size
                                                            .height *
                                                            0.020),
                                                  ),
                                                ),
                                              ]),
                                        ),
                                        Expanded(
                                          flex: 3,
                                          child: Column(
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005,
                                                      right:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005,
                                                      top:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.00,
                                                      bottom:
                                                      MediaQuery
                                                          .of(context)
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
                                                          padding: EdgeInsets
                                                              .only(
                                                              left: MediaQuery
                                                                  .of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery
                                                                  .of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom: MediaQuery
                                                                  .of(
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
                                                                          padding: EdgeInsets
                                                                              .only(
                                                                              left: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.00,
                                                                              right: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.005,
                                                                              top: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.0,
                                                                              bottom: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.005),
                                                                          child:
                                                                          Text(
                                                                            ":",
                                                                            style: TextStyle(
                                                                                color: Colors
                                                                                    .black,
                                                                                fontWeight: FontWeight
                                                                                    .bold,
                                                                                fontSize: MediaQuery
                                                                                    .of(
                                                                                    context)
                                                                                    .size
                                                                                    .height *
                                                                                    0.02),
                                                                          ),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Expanded(
                                                                  flex: 8,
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
                                                                          onbedsubmittedcasescount !=
                                                                              null
                                                                              ? onbedsubmittedcasescount
                                                                              : "",
                                                                          style: TextStyle(
                                                                              color: Colors
                                                                                  .black,
                                                                              fontWeight: FontWeight
                                                                                  .bold,
                                                                              fontSize: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.02),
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


                              // Patient Available in NWH
                              GestureDetector(
                                onTap: () async{
                                  if (patientavailable == "" ||
                                      patientavailable == "0") {} else {
                                    _downloadPatientAvailable();
                                  }
                                },
                                child:
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00,
                                      right:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00,
                                      bottom:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.010,
                                      top: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00),
                                  child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                      MainAxisAlignment.start,
                                      crossAxisAlignment:
                                      CrossAxisAlignment.center,
                                      children: <Widget>[


                                        Expanded(
                                          flex: 6,
                                          child: Column(
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.00,
                                                      right:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005,
                                                      top:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.0,
                                                      bottom:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005),
                                                  child: Text(
                                                    "Patient Available in NWH",
                                                    style: TextStyle(
                                                      // color: Colors.blue[600],
                                                        color: Colors.black87,
                                                        fontSize: MediaQuery
                                                            .of(
                                                            context)
                                                            .size
                                                            .height *
                                                            0.020),
                                                  ),
                                                ),
                                              ]),
                                        ),
                                        Expanded(
                                          flex: 3,
                                          child: Column(
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005,
                                                      right:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005,
                                                      top:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.00,
                                                      bottom:
                                                      MediaQuery
                                                          .of(context)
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
                                                          padding: EdgeInsets
                                                              .only(
                                                              left: MediaQuery
                                                                  .of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery
                                                                  .of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom: MediaQuery
                                                                  .of(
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
                                                                          padding: EdgeInsets
                                                                              .only(
                                                                              left: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.00,
                                                                              right: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.005,
                                                                              top: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.0,
                                                                              bottom: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.005),
                                                                          child:
                                                                          Text(
                                                                            ":",
                                                                            style: TextStyle(
                                                                                color: Colors
                                                                                    .black,
                                                                                fontWeight: FontWeight
                                                                                    .bold,
                                                                                fontSize: MediaQuery
                                                                                    .of(
                                                                                    context)
                                                                                    .size
                                                                                    .height *
                                                                                    0.02),
                                                                          ),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Expanded(
                                                                  flex: 8,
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
                                                                          patientavailable !=
                                                                              null
                                                                              ? patientavailable
                                                                              : "",
                                                                          style: TextStyle(
                                                                              color: Colors
                                                                                  .black,
                                                                              fontWeight: FontWeight
                                                                                  .bold,
                                                                              fontSize: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.02),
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


                              // Patient Not Available in NWH
                              GestureDetector(
                                onTap: () async{
                                  if (patientnotavailable == "" ||
                                      patientnotavailable == "0") {} else {
                                    _downloadPatientNotAvailable();
                                  }
                                },
                                child:
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00,
                                      right:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00,
                                      bottom:
                                      MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.010,
                                      top: MediaQuery
                                          .of(context)
                                          .size
                                          .height *
                                          0.00),
                                  child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                      MainAxisAlignment.start,
                                      crossAxisAlignment:
                                      CrossAxisAlignment.center,
                                      children: <Widget>[


                                        Expanded(
                                          flex: 6,
                                          child: Column(
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.00,
                                                      right:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005,
                                                      top:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.0,
                                                      bottom:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005),
                                                  child: Text(
                                                    "Patient Not Available in NWH",
                                                    style: TextStyle(
                                                      // color: Colors.blue[600],
                                                        color: Colors.black87,
                                                        fontSize: MediaQuery
                                                            .of(
                                                            context)
                                                            .size
                                                            .height *
                                                            0.020),
                                                  ),
                                                ),
                                              ]),
                                        ),
                                        Expanded(
                                          flex: 3,
                                          child: Column(
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Container(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005,
                                                      right:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.005,
                                                      top:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.00,
                                                      bottom:
                                                      MediaQuery
                                                          .of(context)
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
                                                          padding: EdgeInsets
                                                              .only(
                                                              left: MediaQuery
                                                                  .of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              right: 0,
                                                              top: MediaQuery
                                                                  .of(
                                                                  context)
                                                                  .size
                                                                  .height *
                                                                  0.0,
                                                              bottom: MediaQuery
                                                                  .of(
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
                                                                          padding: EdgeInsets
                                                                              .only(
                                                                              left: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.00,
                                                                              right: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.005,
                                                                              top: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.0,
                                                                              bottom: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.005),
                                                                          child:
                                                                          Text(
                                                                            ":",
                                                                            style: TextStyle(
                                                                                color: Colors
                                                                                    .black,
                                                                                fontWeight: FontWeight
                                                                                    .bold,
                                                                                fontSize: MediaQuery
                                                                                    .of(
                                                                                    context)
                                                                                    .size
                                                                                    .height *
                                                                                    0.02),
                                                                          ),
                                                                        ),
                                                                      ]),
                                                                ),
                                                                Expanded(
                                                                  flex: 8,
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
                                                                          patientnotavailable !=
                                                                              null
                                                                              ? patientnotavailable
                                                                              : "",
                                                                          style: TextStyle(
                                                                              color: Colors
                                                                                  .black,
                                                                              fontWeight: FontWeight
                                                                                  .bold,
                                                                              fontSize: MediaQuery
                                                                                  .of(
                                                                                  context)
                                                                                  .size
                                                                                  .height *
                                                                                  0.02),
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

                            ]),
                      ),

                    ),
                  ]),
            ),

            // Submitted Cases
            /*Container(
              padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.00,
                  right: MediaQuery.of(context).size.height * 0.00,
                  bottom: MediaQuery.of(context).size.height * 0.00,
                  top: MediaQuery.of(context).size.height * 0.015),
              child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      flex: 1,
                      child: GestureDetector(
                        onTap: () {
                          // DoAPIOnBedNWHList2A();

                         */ /* Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (BuildContext context) {
                                return CEONWHonbedhospitalsListScreen(
                                    districtidval,
                                    myhospitaltypesendval,
                                    myselectedNwhHospital == null
                                        ? ""
                                        : myselectedNwhHospital);
                              },
                            ),
                          );*/ /*
                        },
                        child: Container(
                          margin: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.010,
                              right: MediaQuery.of(context).size.height * 0.010,
                              top: MediaQuery.of(context).size.height * 0.01,
                              bottom: MediaQuery.of(context).size.height * 0.0),
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.008,
                              right: MediaQuery.of(context).size.height * 0.008,
                              top: MediaQuery.of(context).size.height * 0.015,
                              bottom: MediaQuery.of(context).size.height * 0.0),
                          width: double.infinity,
                          // height: SizeConfig.blockSizeVertical * 15,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                                MediaQuery.of(context).size.height * 0.005),
                            color: Colors.indigo[50],
                            border: Border.all(
                              color: Colors.indigo[300],
                              width: MediaQuery.of(context).size.height * 0.001,
                            ),
                          ),

                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.00,
                                      right:
                                      MediaQuery.of(context).size.height *
                                          0.00,
                                      bottom:
                                      MediaQuery.of(context).size.height *
                                          0.010,
                                      top: MediaQuery.of(context).size.height *
                                          0.00),
                                  child: Text(
                                    "Submitted Cases",
                                    style: TextStyle(
                                        color: Colors.indigo,
                                        fontWeight: FontWeight.bold,
                                        fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.022),
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.00,
                                      right:
                                      MediaQuery.of(context).size.height *
                                          0.00,
                                      bottom:
                                      MediaQuery.of(context).size.height *
                                          0.010,
                                      top: MediaQuery.of(context).size.height *
                                          0.00),
                                  child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                      MainAxisAlignment.start,
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text(
                                          onbedsubmittedcasescount,
                                          style: TextStyle(
                                              color: Color(0xff445063),
                                              fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                                  0.022),
                                        ),
                                        Text(
                                          "",
                                          style: TextStyle(
                                              color: Color(0xff445063),
                                              fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                                  0.022),
                                        ),
                                      ]),
                                ),
                              ]),
                        ),
                      ),
                    ),



                    Expanded(
                      flex: 1,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (BuildContext context) {
                                return DCNWHonbedcasesListScreen(
                                    districtidval,
                                    myhospitaltypesendval,
                                    myselectedNwhHospital == null
                                        ? ""
                                        : myselectedNwhHospital);
                              },
                            ),
                          );

                          // DoAPIOnBedCasesList2B();
                          */ /* Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (BuildContext context) {
                                return DCNWHonbedcasesListScreen();
                              },
                            ),
                          );*/ /*

                          */ /* Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (BuildContext context) {
                                return DCNWHonbedCases3rd();
                              },
                            ),
                          );*/ /*
                        },
                        child: Container(
                          */ /*margin: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.010,
                              right: MediaQuery.of(context).size.height * 0.010,
                              top: MediaQuery.of(context).size.height * 0.010,
                              bottom: MediaQuery.of(context).size.height * 0.0),
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.008,
                              right: MediaQuery.of(context).size.height * 0.008,
                              top: MediaQuery.of(context).size.height * 0.015,
                              bottom: MediaQuery.of(context).size.height * 0.0),
                          width: double.infinity,
                          // height: SizeConfig.blockSizeVertical * 15,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                                MediaQuery.of(context).size.height * 0.005),
                            color: Color(0xffEEFFEF),
                            border: Border.all(
                              color: Color(0xff89BC8B),
                              width: MediaQuery.of(context).size.height * 0.001,
                            ),
                          ),*/ /*

                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                */ /*Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.00,
                                      right:
                                      MediaQuery.of(context).size.height *
                                          0.00,
                                      bottom:
                                      MediaQuery.of(context).size.height *
                                          0.010,
                                      top: MediaQuery.of(context).size.height *
                                          0.00),
                                  child: Text(
                                    "OnBed Cases",
                                    style: TextStyle(
                                        color: Color(0xff149019),
                                        fontWeight: FontWeight.bold,
                                        fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.022),
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.00,
                                      right:
                                      MediaQuery.of(context).size.height *
                                          0.00,
                                      bottom:
                                      MediaQuery.of(context).size.height *
                                          0.010,
                                      top: MediaQuery.of(context).size.height *
                                          0.00),
                                  child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.start,
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text(
                                          onbedcasescount,
                                          style: TextStyle(
                                              color: Color(0xff445063),
                                              fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                                  0.022),
                                        ),
                                        Text(
                                          "",
                                          style: TextStyle(
                                              color: Color(0xff445063),
                                              fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                                  0.022),
                                        ),
                                      ]),
                                ),*/ /*
                              ]),
                        ),
                      ),
                    ),

                  ]),
            ),*/
          ],
        ),
      ),
    );
  }

  void DoAPICallForInitialData() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        progressDialog?.showMaterial(
            title: "Loading Data", message: "Please wait");

        var user = await apiService.getCeoDCOnbedDetails(Selecteddistid ?? '');

        try {
          if (user.getdcnwhonbedcaseslist.isEmpty) {
            setState(() {
              dcnwhonbedcaseslistval = user.getdcnwhonbedcaseslist;
              /*districtnameval = dcnwhonbedcaseslistval[0].districtName;
              districtidval = dcnwhonbedcaseslistval[0].districtId;*/
              onbednwhcount = dcnwhonbedcaseslistval[0].onBedNwhCount ?? '';
              onbedcasescount = dcnwhonbedcaseslistval[0].onBedCasesCount ?? '';
              onbedsubmittedcasescount = dcnwhonbedcaseslistval[0].submitCasesCount ?? '';
              patientavailable = dcnwhonbedcaseslistval[0].patAvailable ?? '';
              patientnotavailable = dcnwhonbedcaseslistval[0].patNotAvailable ?? '';
              OnBedNWHSVisited = dcnwhonbedcaseslistval[0].submitHospCount ?? '';
            });
            progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(" Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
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
        setState(() {
          dcnwhonbedcaseslistval = user.getdcnwhonbedcaseslist;
          /*districtnameval = dcnwhonbedcaseslistval[0].districtName;
          districtidval = dcnwhonbedcaseslistval[0].districtId;*/
          onbednwhcount = dcnwhonbedcaseslistval[0].onBedNwhCount ?? '';
          onbedcasescount = dcnwhonbedcaseslistval[0].onBedCasesCount ?? '';
          onbedsubmittedcasescount = dcnwhonbedcaseslistval[0].submitCasesCount ?? '';
          patientavailable = dcnwhonbedcaseslistval[0].patAvailable ?? '';
          patientnotavailable = dcnwhonbedcaseslistval[0].patNotAvailable ?? '';
          OnBedNWHSVisited = dcnwhonbedcaseslistval[0].submitHospCount ?? '';
        });


        DoAPICallForNWHDropDown();
      } else {
        progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallForNWHDropDown() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.getNWHhospListDrop(
            Selecteddistid ?? '', myhospitaltypesendval);

        try {
          if (user.getdcnewhdrophospitallist.isEmpty) {
            setState(() {
              dcnewhdrophospitallistmain = user.getdcnewhdrophospitallist;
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
            // customalert.showError(context);
          }
        }
        setState(() {
          dcnewhdrophospitallistmain = user.getdcnewhdrophospitallist;
        });
        progressDialog?.dismiss();
      } else {

        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallForNWHDropDownProg() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        progressDialog?.showMaterial(
            title: "Loading Data", message: "Please wait");

        var user = await apiService.getNWHhospListDrop(
            Selecteddistid ?? '', myhospitaltypesendval);

        try {
          if (user.getdcnewhdrophospitallist.isEmpty) {
            setState(() {
              dcnewhdrophospitallistmain = user.getdcnewhdrophospitallist;
            });
            progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(" Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } catch (_) {
          excep = user;
          String errormessage = excep.message ?? '';
          if (errormessage != null) {
            progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            // customalert.showError(context);
          }
        }
        setState(() {
          dcnewhdrophospitallistmain = user.getdcnewhdrophospitallist;
        });
        progressDialog?.dismiss();
      } else {
        progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallForCountsByNWH() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        progressDialog?.showMaterial(
            title: "Loading Data", message: "Please wait");

        var user = await apiService.getcountsbyNWH(myselectedNwhHospital ?? '');

        try {
          if (user.getdcnewhcountsbyhosp.isEmpty) {
            setState(() {
              dcnewhcountsbyhospval = user.getdcnewhcountsbyhosp;
              onbedcasescount = dcnewhcountsbyhospval[0].onBedCasesCount ?? '';
              onbednwhcount = "1";
              SelectedHospitalName = dcnewhcountsbyhospval[0].hospName ?? '';
              onbedsubmittedcasescount = dcnewhcountsbyhospval[0].submitCasesCount ?? '';
              patientavailable = dcnewhcountsbyhospval[0].patAvailable ?? '';
              patientnotavailable = dcnewhcountsbyhospval[0].patNotAvailable ?? '';
              OnBedNWHSVisited = dcnewhcountsbyhospval[0].submitHospCount ?? '';
            });
            progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(" Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } catch (_) {
          excep = user;
          String errormessage = excep.message ?? '';
          if (errormessage != null) {
            progressDialog?.dismiss();
            setState(() {
              onbedcasescount = "0";
              onbednwhcount = "1";
              OnBedNWHSVisited = "0";
            });
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            // customalert.showError(context);
          }
        }
        setState(() {
          dcnewhcountsbyhospval = user.getdcnewhcountsbyhosp;
          onbedcasescount = dcnewhcountsbyhospval[0].onBedCasesCount ?? '';
          onbednwhcount = "1";
          SelectedHospitalName = dcnewhcountsbyhospval[0].hospName ?? '';
          onbedsubmittedcasescount = dcnewhcountsbyhospval[0].submitCasesCount ?? '';
          patientavailable = dcnewhcountsbyhospval[0].patAvailable ?? '';
          patientnotavailable = dcnewhcountsbyhospval[0].patNotAvailable ?? '';
          OnBedNWHSVisited = dcnewhcountsbyhospval[0].submitHospCount ?? '';
        });

        progressDialog?.dismiss();
      } else {
        progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPIOnBedcountbytype() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.getOnBedcountsonHtype(
            myhospitaltypesendval, Selecteddistid ?? '');

        try {
          if (user.getnehcountbytype.isEmpty) {
            setState(() {
              dconbedcountbytype = user.getnehcountbytype;
              onbednwhcount = dconbedcountbytype[0].onBedNwhCount ?? '';
              onbedcasescount = dconbedcountbytype[0].onBedCasesCount ?? '';

              onbedsubmittedcasescount = dconbedcountbytype[0].submitCasesCount ?? '';
              patientavailable = dconbedcountbytype[0].patAvailable ?? '';
              patientnotavailable = dconbedcountbytype[0].patNotAvailable ?? '';
              OnBedNWHSVisited =dconbedcountbytype[0].submitHospCount ?? '';
            });
            // progressDialog?.dismiss();

            /*final snackBar = SnackBar(content: Text(" Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
            */
          }
        } catch (_) {
          excep = user;
          String errormessage = excep.message ?? '';
          if (errormessage == "No Records Found") {
            // progressDialog?.dismiss();
            setState(() {
              onbednwhcount = "0";
              onbedcasescount = "0";
              OnBedNWHSVisited = "0";
            });
            /*final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
            */
          } else {
            // customalert.showError(context);
          }
        }
        setState(() {
          dconbedcountbytype = user.getnehcountbytype;
          onbednwhcount = dconbedcountbytype[0].onBedNwhCount ?? '';
          onbedcasescount = dconbedcountbytype[0].onBedCasesCount ?? '';
          onbedsubmittedcasescount = dconbedcountbytype[0].submitCasesCount ?? '';
          patientavailable = dconbedcountbytype[0].patAvailable ?? '';
          patientnotavailable = dconbedcountbytype[0].patNotAvailable ?? '';
          OnBedNWHSVisited = dconbedcountbytype[0].submitHospCount ?? '';
        });

        // progressDialog?.dismiss();
      } else {
        // progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void GetDistrictsList() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.getDistrictListDrop();

        try {
          if (user.getceonwhdistricts.isEmpty) {
            setState(() {
              ceonwhdropDistlistmain = user.getceonwhdistricts;
            });
            // progressDialog?.dismiss();
            /*final snackBar = SnackBar(content: Text(" Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
            */
          }
        } catch (_) {
          excep = user;
          String errormessage = excep.message ?? '' ?? '';
          if (errormessage != null) {
            // progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            // customalert.showError(context);
          }
        }
        setState(() {
          ceonwhdropDistlistmain = user.getceonwhdistricts;
        });
        // progressDialog?.dismiss();
      } else {
        // progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  /*Future<void> _downloadFileNew() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // https://uat.drntrvaidyaseva.ap.gov.in/vaidyamithra/miscellaneous/getHospWiseSubmitCaseDetails
    var requestUrl = apiService.BaseUrl + 'miscellaneous/getHospWiseSubmitCaseDetails';


    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    bool hasPermission = await _requestWritePermission();
    if (!hasPermission) return;
    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited';

    progressDialog?.showMaterial(
        title: "Downloading Excel", message: "Please wait");
    try {
      var externalDir = await getExternalStorageDirectory();
      var downloadDir = "${externalDir.path}/VaidyaMithra/";


      // This will only work on Android. --> for creating folder
      // Use path_provider when platform is iOS.
      Directory downloadDirwithfolder = Directory(
          "/storage/emulated/0/VaidyaMithra/");


      // Ensure the download directory exists
      // await Directory(downloadDir).create(recursive: true);
      var filePath = "$downloadDir$filename.xlsx";
      await dio.download(
        requestUrl,
        filePath,
        data: postData,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print((received / total * 100).toStringAsFixed(0) + "%");
          }
        },
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $accesstokenValue',
          },
          method: 'POST',
        ),
      );

      File file = File(filePath);
      Uint8List pdfBytes = await file.readAsBytes();

      try {
        await file.writeAsBytes(pdfBytes);
      } on FileSystemException catch (e) {
        // print(e.message);
        return;
      }
      progressDialog?.dismiss();

      final snackBar = SnackBar(
        content: Text("File Downloaded!"),
        backgroundColor: Colors.green,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);

      print('Download complete. File saved at: $filePath');
    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading PDF: $e');
    }
  }*/


  // In side default storage
  /* Future<void> _downloadFileNew() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = apiService.BaseUrl + 'miscellaneous/getHospWiseSubmitCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited.xlsx';

    progressDialog?.showMaterial(title: "Downloading Excel", message: "Please wait");

    try {
      // Get the application's private directory for external storage
      Directory directory = await getExternalStorageDirectory();

      if (directory == null) {
        throw Exception("Unable to access external storage directory");
      }

      // Ensure the directory exists
      if (!await directory.exists()) {
        await directory.create(recursive: true);
      }

      // Construct the file path
      String filePath = path.join(directory.path, filename);

      // Download the file
      await dio.download(
        requestUrl,
        filePath,
        data: postData,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print((received / total * 100).toStringAsFixed(0) + "%");
          }
        },
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $accesstokenValue',
          },
          method: 'POST',
        ),
      );

      File file = File(filePath);
      Uint8List fileBytes = await file.readAsBytes();

      try {
        await file.writeAsBytes(fileBytes);
      } on FileSystemException catch (e) {
        print('FileSystemException: $e');
        return;
      }

      progressDialog?.dismiss();

      final snackBar = SnackBar(
        content: Text("File Downloaded! into ${directory.path}"),
        backgroundColor: Colors.green,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);

      print('Download complete. File saved at: $filePath');
    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading file: $e');
      final snackBar = SnackBar(
        content: Text("Error downloading file"),
        backgroundColor: Colors.red,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }*/



  // In Download Folder ---> Filed because of permissions

  /*Future<void> _downloadFileNew() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = apiService.BaseUrl + 'miscellaneous/getHospWiseSubmitCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited.xlsx';

    progressDialog?.showMaterial(title: "Downloading Excel", message: "Please wait");

    try {
      // Get the directory for downloads
      Directory downloadsDirectory;
      if (Platform.isAndroid) {
        downloadsDirectory = Directory('/storage/emulated/0/Download');
      } else if (Platform.isIOS) {
        downloadsDirectory = await getDownloadsDirectory();
      } else {
        throw Exception('Unsupported platform');
      }

      // Ensure the directory exists
      if (!await downloadsDirectory.exists()) {
        await downloadsDirectory.create(recursive: true);
      }

      // Construct the file path
      String filePath = path.join(downloadsDirectory.path, filename);

      // Download the file
      await dio.download(
        requestUrl,
        filePath,
        data: postData,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print((received / total * 100).toStringAsFixed(0) + "%");
          }
        },
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $accesstokenValue',
          },
          method: 'POST',
        ),
      );

      File file = File(filePath);
      Uint8List fileBytes = await file.readAsBytes();

      try {
        await file.writeAsBytes(fileBytes);
      } on FileSystemException catch (e) {
        print('FileSystemException: $e');
        return;
      }

      progressDialog?.dismiss();

      final snackBar = SnackBar(
        content: Text("File Downloaded! into Downloads Folder"),
        backgroundColor: Colors.green,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);

      print('Download complete. File saved at: $filePath');
    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading file: $e');
      final snackBar = SnackBar(
        content: Text("Error downloading file"),
        backgroundColor: Colors.red,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }*/



  // did not work 13 >

  /* Future<void> _downloadFileNew() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = apiService.BaseUrl + 'miscellaneous/getHospWiseSubmitCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited.xlsx';

    progressDialog?.showMaterial(title: "Downloading Excel", message: "Please wait");

    try {
      // Request permission to access storage
      var status = await Permission.storage.request();
      if (!status.isGranted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Storage permission is required to download the file'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Get app-specific directory
      Directory directory = await getExternalStorageDirectory();
      String appSpecificPath = directory.path;
      String filePath = path.join(appSpecificPath, filename);

      // Download the file
      await dio.download(
        requestUrl,
        filePath,
        data: postData,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print((received / total * 100).toStringAsFixed(0) + "%");
          }
        },
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $accesstokenValue',
          },
          method: 'POST',
        ),
      );

      // Move the file to the Downloads directory
      Directory downloadsDirectory = Directory('/storage/emulated/0/Download');
      String newFilePath = path.join(downloadsDirectory.path, filename);

      if (await File(filePath).exists()) {
        await File(filePath).copy(newFilePath);
        await File(filePath).delete(); // Delete from app-specific directory
      }

      progressDialog?.dismiss();

      final snackBar = SnackBar(
        content: Text("File Downloaded to Downloads Folder"),
        backgroundColor: Colors.green,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);

      print('Download complete. File saved at: $newFilePath');
    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading file: $e');
      final snackBar = SnackBar(
        content: Text("Error downloading file"),
        backgroundColor: Colors.red,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }*/




  /* Future<void> _downloadFileNew() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = apiService.BaseUrl + 'miscellaneous/getHospWiseSubmitCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited.xlsx';

    progressDialog?.showMaterial(title: "Downloading Excel", message: "Please wait");

    try {
      // Get app-specific directory
      Directory directory = await getApplicationDocumentsDirectory();
      String filePath = path.join(directory.path, filename);

      // Download the file
      await dio.download(
        requestUrl,
        filePath,
        data: postData,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print((received / total * 100).toStringAsFixed(0) + "%");
          }
        },
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $accesstokenValue',
          },
          method: 'POST',
        ),
      );

      // Request permission to access Downloads directory
      var status = await Permission.manageExternalStorage.request();
      if (!status.isGranted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Permission to access external storage is required to save the file'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Get the Downloads directory
      Directory downloadsDirectory = await getExternalStorageDirectory(); // This gets the primary external directory, but consider using MediaStore API for broader compatibility

      if (downloadsDirectory != null) {
        String newFilePath = path.join(downloadsDirectory.path, filename);

        // Move the file to the Downloads directory
        if (await File(filePath).exists()) {
          await File(filePath).copy(newFilePath);
          await File(filePath).delete(); // Delete from app-specific directory
        }

        progressDialog?.dismiss();

        final snackBar = SnackBar(
          content: Text("File Downloaded to Downloads Folder"),
          backgroundColor: Colors.green,
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);

        print('Download complete. File saved at: $newFilePath');
      } else {
        throw Exception('Downloads directory not found');
      }
    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading file: $e');
      final snackBar = SnackBar(
        content: Text("Error downloading file"),
        backgroundColor: Colors.red,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }*/



  /* Future<void> _downloadFileNew() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = apiService.BaseUrl + 'miscellaneous/getHospWiseSubmitCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited.xlsx';



    try {
      // Get app-specific directory
      Directory directory = await getApplicationDocumentsDirectory();
      String filePath = path.join(directory.path, filename);

      // Download the file
      await dio.download(
        requestUrl,
        filePath,
        data: postData,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print((received / total * 100).toStringAsFixed(0) + "%");
          }
        },
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $accesstokenValue',
          },
          method: 'POST',
        ),
      );

      // Request permission to access Downloads directory
      if (await Permission.manageExternalStorage.request().isGranted) {
        final result = await _saveFileToDownloads(filePath, filename);

        progressDialog?.dismiss();

        final snackBar = SnackBar(
          content: Text(result ? "File Downloaded to Downloads Folder" : "Failed to Save File"),
          backgroundColor: result ? Colors.green : Colors.red,
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);

        print('Download complete. File saved to Downloads folder.');
      } else {
        progressDialog?.dismiss();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Permission to access external storage is required'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading file: $e');
      final snackBar = SnackBar(
        content: Text("Error downloading file"),
        backgroundColor: Colors.red,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  Future<bool> _saveFileToDownloads(String filePath, String filename) async {
    try {
      // Request permission to write to external storage (if needed)
      if (!await Permission.manageExternalStorage.isGranted) {
        await Permission.manageExternalStorage.request();
      }

      final downloadsDirectory = await getExternalStorageDirectory();
      if (downloadsDirectory == null) {
        throw Exception('Downloads directory not found');
      }

      final newFilePath = path.join(downloadsDirectory.path, filename);
      final file = File(filePath);
      await file.copy(newFilePath);

      return true;
    } catch (e) {
      print('Error saving file to Downloads: $e');
      return false;
    }
  }*/





  /*Future<void> _downloadFileNew() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = apiService.BaseUrl + 'miscellaneous/getHospWiseSubmitCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited.xlsx';

    progressDialog?.showMaterial(title: "Downloading Excel", message: "Please wait");

    try {
      if (Platform.isAndroid) {
        if (await Permission.storage.request().isGranted) {
          await downloadFileToMediaStore(context, dio, requestUrl, postData, filename, accesstokenValue);
        } else {
          final snackBar = SnackBar(
            content: Text("Storage permission is required to download the file"),
            backgroundColor: Colors.red,
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else {
        // Handle other platforms (iOS, etc.) here
      }
    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading file: $e');
      final snackBar = SnackBar(
        content: Text("Error downloading file"),
        backgroundColor: Colors.red,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  Future<void> downloadFileToMediaStore(BuildContext context, Dio dio, String url, Map<String, dynamic> data, String filename, String token) async {
    try {
      // Get the directory for media files using MediaStore
      String dir = '/storage/emulated/0/Download/';
      String filePath = '$dir$filename';

      // Download the file using Dio
      await dio.download(
        url,
        filePath,
        data: data,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print((received / total * 100).toStringAsFixed(0) + "%");
          }
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $token',
          },
          method: 'POST',
        ),
      );

      progressDialog?.dismiss();
      final snackBar = SnackBar(
        content: Text("File downloaded successfully to Downloads folder."),
        backgroundColor: Colors.green,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);

      print('Download complete. File saved at: $filePath');
    } catch (e) {
      final snackBar = SnackBar(
        content: Text("Error downloading file"),
        backgroundColor: Colors.red,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }
*/


  // SAF

  /* Future<void> _downloadFileNew() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = apiService.BaseUrl + 'miscellaneous/getHospWiseSubmitCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited.xlsx';

    progressDialog?.showMaterial(title: "Downloading Excel", message: "Please wait");

    try {
      // Use Storage Access Framework (SAF) to let the user pick a location
      final directory = await pickDirectory();
      if (directory == null) {
        throw Exception("No directory selected");
      }

      final filePath = '${directory.path}/$filename';

      await dio.download(
        requestUrl,
        filePath,
        data: postData,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print((received / total * 100).toStringAsFixed(0) + "%");
          }
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $accesstokenValue',
          },
          method: 'POST',
        ),
      );

      final snackBar = SnackBar(
        content: Text("File downloaded successfully to selected folder."),
        backgroundColor: Colors.green,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);

      print('Download complete. File saved at: $filePath');
    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading file: $e');
      final snackBar = SnackBar(
        content: Text("Error downloading file"),
        backgroundColor: Colors.red,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  Future<Directory> pickDirectory() async {
    try {
      final result = await FilePicker.platform.getDirectoryPath();
      if (result != null) {
        return Directory(result);
      }
    } on PlatformException catch (e) {
      print('Failed to pick directory: $e');
    }
    return null;
  }


  Future<void> downloadFileToMediaStore(BuildContext context, Dio dio, String url, Map<String, dynamic> data, String filename, String token) async {
    try {
      // Get the directory for media files using MediaStore
      String dir = '/storage/emulated/0/Download/';
      String filePath = '$dir$filename';

      // Download the file using Dio
      await dio.download(
        url,
        filePath,
        data: data,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print((received / total * 100).toStringAsFixed(0) + "%");
          }
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $token',
          },
          method: 'POST',
        ),
      );

      progressDialog?.dismiss();
      final snackBar = SnackBar(
        content: Text("File downloaded successfully to Downloads folder."),
        backgroundColor: Colors.green,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);

      print('Download complete. File saved at: $filePath');
    } catch (e) {
      final snackBar = SnackBar(
        content: Text("Error downloading file"),
        backgroundColor: Colors.red,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }
*/



  /*Future<void> _downloadFileNew() async {
    // Request necessary permissions first
    bool hasPermission = await _requestWritePermission();
    if (!hasPermission) {
      final snackBar = SnackBar(
        content: Text("Permission denied. Cannot download the file."),
        backgroundColor: Colors.red,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      return;
    }

    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = apiService.BaseUrl + 'miscellaneous/getHospWiseSubmitCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited.xlsx';

    progressDialog?.showMaterial(title: "Downloading Excel", message: "Please wait");

    try {
      // Download the file to a temporary directory first
      Directory tempDir = await getTemporaryDirectory();
      String tempPath = '${tempDir.path}/$filename';

      await dio.download(
        requestUrl,
        tempPath,
        data: postData,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print((received / total * 100).toStringAsFixed(0) + "%");
          }
        },
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $accesstokenValue',
          },
          method: 'POST',
        ),
      );

      File file = File(tempPath);

      // Use File Picker to let the user choose the save location
      String savePath = await FilePicker.platform.saveFile(
        dialogTitle: 'Save Excel File',
        fileName: filename,
        type: FileType.custom,
        allowedExtensions: ['xlsx'],
      );

      if (savePath != null) {
        await file.copy(savePath);

        progressDialog?.dismiss();

        final snackBar = SnackBar(
          content: Text("File Downloaded!"),
          backgroundColor: Colors.green,
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);

        print('Download complete. File saved at: $savePath');
      } else {
        progressDialog?.dismiss();

        final snackBar = SnackBar(
          content: Text("File saving was cancelled."),
          backgroundColor: Colors.red,
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);

        print('File saving was cancelled by the user.');
      }
    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading file: $e');

      final snackBar = SnackBar(
        content: Text("Failed to download the file."),
        backgroundColor: Colors.red,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }*/

  /*Future<bool> _requestWritePermission() async {
    if (Platform.isAndroid) {
      var androidInfo = await DeviceInfoPlugin().androidInfo;
      var sdkInt = androidInfo.version.sdkInt;

      if (sdkInt >= 21 && sdkInt <= 33) {
        // For Android 11 to 13, manageExternalStorage is still applicable
        var status = await Permission.manageExternalStorage.status;
        if (!status.isGranted) {
          status = await Permission.manageExternalStorage.request();
        }
        return status.isGranted;
      } else if (sdkInt >= 34) {
        // For Android 14 and above, guide the user to use SAF for file saving
        return true; // No need to request manageExternalStorage, as we're using SAF
      }
    }
    return true; // For non-Android platforms
  }*/



//  14 Android Intent ---> Not working

  /*Future<void> _downloadFileNew() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = apiService.BaseUrl + 'miscellaneous/getHospWiseSubmitCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited.xlsx';

    progressDialog?.showMaterial(title: "Downloading Excel", message: "Please wait");

    try {
      // Android 14: Use Storage Access Framework (SAF) to save the file
      if (await _isAndroid14OrHigher()) {
        // Implement the file picker logic to get the Uri for the file using SAF


        final AndroidIntent intent = AndroidIntent(
          action: 'android.intent.action.CREATE_DOCUMENT',
          type: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
          data: 'content://com.android.externalstorage.documents/document/primary%3ADownload%2F$filename',
          package: 'com.android.documentsui',
        );
        await intent.launch();

        // Assume you handle the returned Uri here, then download the file using that Uri

        // Move the file to the selected path
        // Uri? fileUri = await your logic to get the returned Uri from SAF;
        // Use dio or a different method to save the file directly to this Uri

      } else {
        // For Android versions below 14, proceed with the regular storage access
        var status = await Permission.storage.request();
        if (!status.isGranted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Storage permission is required to download the file'),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }

        // Get app-specific directory
        Directory directory = await getExternalStorageDirectory();
        String appSpecificPath = directory.path;
        String filePath = path.join(appSpecificPath, filename);

        // Download the file
        await dio.download(
          requestUrl,
          filePath,
          data: postData,
          onReceiveProgress: (received, total) {
            if (total != -1) {
              print((received / total * 100).toStringAsFixed(0) + "%");
            }
          },
          options: Options(
            followRedirects: false,
            validateStatus: (status) => true,
            headers: {
              'Content-Type': 'application/json; charset=UTF-8',
              'Authorization': 'Bearer $accesstokenValue',
            },
            method: 'POST',
          ),
        );

        // Move the file to the Downloads directory
        Directory downloadsDirectory = Directory('/storage/emulated/0/Download');
        String newFilePath = path.join(downloadsDirectory.path, filename);

        if (await File(filePath).exists()) {
          await File(filePath).copy(newFilePath);
          await File(filePath).delete(); // Delete from app-specific directory
        }

        progressDialog?.dismiss();

        final snackBar = SnackBar(
          content: Text("File Downloaded to Downloads Folder"),
          backgroundColor: Colors.green,
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);

        print('Download complete. File saved at: $newFilePath');
      }
    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading file: $e');
      final snackBar = SnackBar(
        content: Text("Error downloading file"),
        backgroundColor: Colors.red,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  Future<bool> _isAndroid14OrHigher() async {
    var androidInfo = await DeviceInfoPlugin().androidInfo;
    return androidInfo.version.sdkInt >= 34; // SDK 34 corresponds to Android 14
  }*/




  Future<void> _downloadFileNew() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    var requestUrl = apiService.BaseUrl + 'miscellaneous/getHospWiseSubmitCaseDetails';
    var postData = {
      "hospId": myselectedNwhHospital ?? "",
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      // 'userName': useridValue
    };

    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited.xlsx';

    progressDialog?.showMaterial(title: "Downloading Excel", message: "Please wait");

    try {
      if (await _isAndroid14OrHigher()) {
        // Use Downloads directory
        Directory directory = Directory('/storage/emulated/0/Download');
        String filePath = path.join(directory.path, filename);

        await dio.download(
          requestUrl,
          filePath,
          data: postData,
          onReceiveProgress: (received, total) {
            if (total != -1) {
              print((received / total * 100).toStringAsFixed(0) + "%");
            }
          },
          options: Options(
            followRedirects: false,
            validateStatus: (status) => true,
            headers: {
              'Content-Type': 'application/json; charset=UTF-8',
              'Authorization': 'Bearer $accesstokenValue',
            },
            method: 'POST',
          ),
        );

        progressDialog?.dismiss();

        final snackBar = SnackBar(
          // content: Text("File Downloaded to $filePath"),
          content: Text("File Downloaded Successfully"),
          backgroundColor: Colors.green,
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
        print('Download complete. File saved at: $filePath');
      } else {
        var status = await Permission.storage.request();
        if (!status.isGranted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Storage permission is required to download the file'),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }

        Directory directory = Directory('/storage/emulated/0/Download');
        String filePath = path.join(directory.path, filename);

        await dio.download(
          requestUrl,
          filePath,
          data: postData,
          onReceiveProgress: (received, total) {
            if (total != -1) {
              print((received / total * 100).toStringAsFixed(0) + "%");
            }
          },
          options: Options(
            followRedirects: false,
            validateStatus: (status) => true,
            headers: {
              'Content-Type': 'application/json; charset=UTF-8',
              'Authorization': 'Bearer $accesstokenValue',
            },
            method: 'POST',
          ),
        );

        progressDialog?.dismiss();

        final snackBar = SnackBar(
          content: Text("File Downloaded to Downloads Folder"),
          backgroundColor: Colors.green,
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);

        print('Download complete. File saved at: $filePath');
      }
    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading file: $e');
      final snackBar = SnackBar(
        content: Text("Error downloading file"),
        backgroundColor: Colors.red,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }






  // Folder Creation
/*  Future<void> _downloadFileNew() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // https://uat.drntrvaidyaseva.ap.gov.in/vaidyamithra/miscellaneous/getHospWiseSubmitCaseDetails
    var requestUrl = apiService.BaseUrl + 'miscellaneous/getHospWiseSubmitCaseDetails';

     var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    bool hasPermission = await _requestWritePermission();
    if (!hasPermission) return;

    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited';

    progressDialog?.showMaterial(title: "Downloading Excel", message: "Please wait");

    try {
      // Path to the desired directory
      String downloadDir = "/storage/emulated/0/VaidyaMithra/";
      Directory downloadDirWithFolder = Directory(downloadDir);
      // Ensure the download directory exists
      if (!await downloadDirWithFolder.exists()) {
        await downloadDirWithFolder.create(recursive: true);
      }
      var filePath = "$downloadDir$filename.xlsx";

      await dio.download(
        requestUrl,
        filePath,
        data: postData,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print((received / total * 100).toStringAsFixed(0) + "%");
          }
        },
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $accesstokenValue',
          },
          method: 'POST',
        ),
      );

      File file = File(filePath);
      Uint8List fileBytes = await file.readAsBytes();

      try {
        await file.writeAsBytes(fileBytes);
      } on FileSystemException catch (e) {
        print('FileSystemException: $e');
        return;
      }

      progressDialog?.dismiss();

      final snackBar = SnackBar(
        content: Text("File Downloaded! into Vaidya Mithra Folder"),
        backgroundColor: Colors.green,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);

      print('Download complete. File saved at: $filePath');
    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading file: $e');
    }
  }*/


  // Method channels for Notifications
  /*Future<void> _downloadFileNew() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = apiService.BaseUrl + 'miscellaneous/getCaseWiseSubmitCaseDetails';

     var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    bool hasPermission = await _requestWritePermission();
    if (!hasPermission) return;

    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited';

    progressDialog?.showMaterial(title: "Downloading Excel", message: "Please wait");

    try {
      // Path to the desired directory
      String downloadDir = "/storage/emulated/0/VaidyaMithra/";
      Directory downloadDirWithFolder = Directory(downloadDir);
      // Ensure the download directory exists
      if (!await downloadDirWithFolder.exists()) {
        await downloadDirWithFolder.create(recursive: true);
      }
      var filePath = "$downloadDir$filename.xlsx";

      await dio.download(
        requestUrl,
        filePath,
        data: postData,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print((received / total * 100).toStringAsFixed(0) + "%");
          }
        },
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $accesstokenValue',
          },
          method: 'POST',
        ),
      );

      File file = File(filePath);
      Uint8List fileBytes = await file.readAsBytes();

      try {
        await file.writeAsBytes(fileBytes);
      } on FileSystemException catch (e) {
        print('FileSystemException: $e');
        return;
      }

      progressDialog?.dismiss();

      final snackBar = SnackBar(
        content: Text("File Downloaded!"),
        backgroundColor: Colors.green,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);

      print('Download complete. File saved at: $filePath');

      // Show a notification after download
      await platform.invokeMethod('showNotification', {
        'title': 'File Downloaded!',
        'body': 'Your file has been downloaded.',
        'filePath': filePath,
      });

    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading file: $e');
    }
  }*/


  // OnBed Cases Visited
  /* Future<void> _downloadOnBedCasesVisited() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // https://uat.drntrvaidyaseva.ap.gov.in/vaidyamithra/miscellaneous/getCaseWiseSubmitCaseDetails
    var requestUrl = apiService.BaseUrl + 'miscellaneous/getCaseWiseSubmitCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    bool hasPermission = await _requestWritePermission();
    if (!hasPermission) return;
    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited';

    progressDialog?.showMaterial(
        title: "Downloading Excel", message: "Please wait");
    try {
      var externalDir = await getExternalStorageDirectory();
      var downloadDir = "${externalDir.path}/VaidyaMithra/";


      // This will only work on Android. --> for creating folder
      // Use path_provider when platform is iOS.
      Directory downloadDirwithfolder = Directory(
          "/storage/emulated/0/VaidyaMithra/");


      // Ensure the download directory exists
      // await Directory(downloadDir).create(recursive: true);
      var filePath = "$downloadDir$filename.xlsx";
      await dio.download(
        requestUrl,
        filePath,
        data: postData,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print((received / total * 100).toStringAsFixed(0) + "%");
          }
        },
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $accesstokenValue',
          },
          method: 'POST',
        ),
      );

      File file = File(filePath);
      Uint8List pdfBytes = await file.readAsBytes();

      try {
        await file.writeAsBytes(pdfBytes);
      } on FileSystemException catch (e) {
        // print(e.message);
        return;
      }
      progressDialog?.dismiss();

      final snackBar = SnackBar(
        content: Text("File Downloaded!"),
        backgroundColor: Colors.green,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);

      print('Download complete. File saved at: $filePath');
    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading PDF: $e');
    }
  }*/


  Future<void> _downloadOnBedCasesVisited() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = apiService.BaseUrl + 'miscellaneous/getCaseWiseSubmitCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital ?? "",
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      // 'userName': useridValue
    };

    Dio dio = Dio();
    String filename = useridValue + 'OnBedCasesVisited.xlsx';

    progressDialog?.showMaterial(title: "Downloading Excel", message: "Please wait");

    try {
      if (await _isAndroid14OrHigher()) {
        // Use Downloads directory
        Directory directory = Directory('/storage/emulated/0/Download');
        String filePath = path.join(directory.path, filename);

        await dio.download(
          requestUrl,
          filePath,
          data: postData,
          onReceiveProgress: (received, total) {
            if (total != -1) {
              print((received / total * 100).toStringAsFixed(0) + "%");
            }
          },
          options: Options(
            followRedirects: false,
            validateStatus: (status) => true,
            headers: {
              'Content-Type': 'application/json; charset=UTF-8',
              'Authorization': 'Bearer $accesstokenValue',
            },
            method: 'POST',
          ),
        );

        progressDialog?.dismiss();

        final snackBar = SnackBar(
          content: Text("File Downloaded Successfully"),
          backgroundColor: Colors.green,
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
        print('Download complete. File saved at: $filePath');
      } else {
        var status = await Permission.storage.request();
        if (!status.isGranted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Storage permission is required to download the file'),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }

        Directory directory = Directory('/storage/emulated/0/Download');
        String filePath = path.join(directory.path, filename);

        await dio.download(
          requestUrl,
          filePath,
          data: postData,
          onReceiveProgress: (received, total) {
            if (total != -1) {
              print((received / total * 100).toStringAsFixed(0) + "%");
            }
          },
          options: Options(
            followRedirects: false,
            validateStatus: (status) => true,
            headers: {
              'Content-Type': 'application/json; charset=UTF-8',
              'Authorization': 'Bearer $accesstokenValue',
            },
            method: 'POST',
          ),
        );

        progressDialog?.dismiss();

        final snackBar = SnackBar(
          content: Text("File Downloaded to Downloads Folder"),
          backgroundColor: Colors.green,
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);

        print('Download complete. File saved at: $filePath');
      }
    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading file: $e');
      final snackBar = SnackBar(
        content: Text("Error downloading file"),
        backgroundColor: Colors.red,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }


  // Patient Available in NWH
  /*Future<void> _downloadPatientAvailable() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // https://uat.drntrvaidyaseva.ap.gov.in/vaidyamithra/miscellaneous/getPatientAvailCaseDetails
    var requestUrl = apiService.BaseUrl + 'miscellaneous/getPatientAvailCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    bool hasPermission = await _requestWritePermission();
    if (!hasPermission) return;
    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited';

    progressDialog?.showMaterial(
        title: "Downloading Excel", message: "Please wait");
    try {
      var externalDir = await getExternalStorageDirectory();
      var downloadDir = "${externalDir.path}/VaidyaMithra/";


      // This will only work on Android. --> for creating folder
      // Use path_provider when platform is iOS.
      Directory downloadDirwithfolder = Directory(
          "/storage/emulated/0/VaidyaMithra/");


      // Ensure the download directory exists
      // await Directory(downloadDir).create(recursive: true);
      var filePath = "$downloadDir$filename.xlsx";
      await dio.download(
        requestUrl,
        filePath,
        data: postData,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print((received / total * 100).toStringAsFixed(0) + "%");
          }
        },
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $accesstokenValue',
          },
          method: 'POST',
        ),
      );

      File file = File(filePath);
      Uint8List pdfBytes = await file.readAsBytes();

      try {
        await file.writeAsBytes(pdfBytes);
      } on FileSystemException catch (e) {
        // print(e.message);
        return;
      }
      progressDialog?.dismiss();

      final snackBar = SnackBar(
        content: Text("File Downloaded!"),
        backgroundColor: Colors.green,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);

      print('Download complete. File saved at: $filePath');
    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading PDF: $e');
    }
  }*/

  Future<void> _downloadPatientAvailable() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // https://uat.drntrvaidyaseva.ap.gov.in/vaidyamithra/miscellaneous/getPatientAvailCaseDetails
    var requestUrl = apiService.BaseUrl + 'miscellaneous/getPatientAvailCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      // 'userName': useridValue
    };

    bool hasPermission = await _requestWritePermission();
    if (!hasPermission) return;

    Dio dio = Dio();
    String filename = useridValue + 'OnBedCasesPatientAvailable';

    progressDialog?.showMaterial(title: "Downloading Excel", message: "Please wait");

    try {
      // Path to the desired directory
      String downloadDir = "/storage/emulated/0/VaidyaMithra/";
      Directory downloadDirWithFolder = Directory(downloadDir);
      // Ensure the download directory exists
      if (!await downloadDirWithFolder.exists()) {
        await downloadDirWithFolder.create(recursive: true);
      }
      var filePath = "$downloadDir$filename.xlsx";

      await dio.download(
        requestUrl,
        filePath,
        data: postData,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print((received / total * 100).toStringAsFixed(0) + "%");
          }
        },
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $accesstokenValue',
          },
          method: 'POST',
        ),
      );

      File file = File(filePath);
      Uint8List fileBytes = await file.readAsBytes();

      try {
        await file.writeAsBytes(fileBytes);
      } on FileSystemException catch (e) {
        print('FileSystemException: $e');
        return;
      }

      progressDialog?.dismiss();

      final snackBar = SnackBar(
        content: Text("File Downloaded! into Vaidya Mithra Folder"),
        backgroundColor: Colors.green,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);

      print('Download complete. File saved at: $filePath');
    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading file: $e');
    }
  }


  // Patient Not Available in NWH
  /*Future<void> _downloadPatientNotAvailable() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // https://uat.drntrvaidyaseva.ap.gov.in/vaidyamithra/miscellaneous/getPatientNotAvailCaseDetails
    var requestUrl = apiService.BaseUrl + 'miscellaneous/getPatientNotAvailCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    bool hasPermission = await _requestWritePermission();
    if (!hasPermission) return;
    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited';

    progressDialog?.showMaterial(
        title: "Downloading Excel", message: "Please wait");
    try {
      var externalDir = await getExternalStorageDirectory();
      var downloadDir = "${externalDir.path}/VaidyaMithra/";


      // This will only work on Android. --> for creating folder
      // Use path_provider when platform is iOS.
      Directory downloadDirwithfolder = Directory(
          "/storage/emulated/0/VaidyaMithra/");


      // Ensure the download directory exists
      // await Directory(downloadDir).create(recursive: true);
      var filePath = "$downloadDir$filename.xlsx";
      await dio.download(
        requestUrl,
        filePath,
        data: postData,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print((received / total * 100).toStringAsFixed(0) + "%");
          }
        },
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $accesstokenValue',
          },
          method: 'POST',
        ),
      );

      File file = File(filePath);
      Uint8List pdfBytes = await file.readAsBytes();

      try {
        await file.writeAsBytes(pdfBytes);
      } on FileSystemException catch (e) {
        // print(e.message);
        return;
      }
      progressDialog?.dismiss();

      final snackBar = SnackBar(
        content: Text("File Downloaded!"),
        backgroundColor: Colors.green,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);

      print('Download complete. File saved at: $filePath');
    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading PDF: $e');
    }
  }*/

  Future<void> _downloadPatientNotAvailable() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // https://uat.drntrvaidyaseva.ap.gov.in/vaidyamithra/miscellaneous/getPatientNotAvailCaseDetails
    var requestUrl = apiService.BaseUrl + 'miscellaneous/getPatientNotAvailCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      // 'userName': useridValue
    };

    bool hasPermission = await _requestWritePermission();
    if (!hasPermission) return;

    Dio dio = Dio();
    String filename = useridValue + 'OnBedCasesPatientNotAvailable';

    progressDialog?.showMaterial(title: "Downloading Excel", message: "Please wait");

    try {
      // Path to the desired directory
      String downloadDir = "/storage/emulated/0/VaidyaMithra/";
      Directory downloadDirWithFolder = Directory(downloadDir);
      // Ensure the download directory exists
      if (!await downloadDirWithFolder.exists()) {
        await downloadDirWithFolder.create(recursive: true);
      }
      var filePath = "$downloadDir$filename.xlsx";

      await dio.download(
        requestUrl,
        filePath,
        data: postData,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print((received / total * 100).toStringAsFixed(0) + "%");
          }
        },
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $accesstokenValue',
          },
          method: 'POST',
        ),
      );

      File file = File(filePath);
      Uint8List fileBytes = await file.readAsBytes();

      try {
        await file.writeAsBytes(fileBytes);
      } on FileSystemException catch (e) {
        print('FileSystemException: $e');
        return;
      }

      progressDialog?.dismiss();

      final snackBar = SnackBar(
        content: Text("File Downloaded! into Vaidya Mithra Folder"),
        backgroundColor: Colors.green,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);

      print('Download complete. File saved at: $filePath');
    } catch (e) {
      progressDialog?.dismiss();
      print('Error downloading file: $e');
    }
  }


  /* Future<bool> _requestWritePermission() async {
    await Permission.storage.request();
    return await Permission.storage.request().isGranted;
  }*/

  /* Future<bool> _requestWritePermission() async {
    PermissionStatus status = await Permission.storage.request();
    return status.isGranted;
  }*/


  /*Future<bool> _requestWritePermission() async {
    PermissionStatus status = await Permission.storage.status;
    if (status.isDenied) {
      status = await Permission.storage.request();
    }
    return status.isGranted;
  }*/



  /* Future<bool> _requestWritePermission() async {
    var status = await Permission.storage.status;

    if ( status.isDenied) {
      // Don't have permission yet
      if (await Permission.storage.shouldShowRequestRationale) {
        return await Permission.storage.request().isGranted;
      } else {
        return await Permission.storage.request().isGranted;
      }
    } else {
      return status.isGranted;
    }
  }*/

  /*Future<bool> _requestWritePermission() async {
    var status = await Permission.manageExternalStorage.request();
    if ( status.isDenied) {
      // Don't have permission yet
      if (await Permission.storage.shouldShowRequestRationale) {
        return await Permission.storage.request().isGranted;
      }
    } else if (status.isPermanentlyDenied){
      openAppSettings();
    }
    else {
      return await Permission.storage.request().isGranted;
    }
  }*/

  /* Future<bool> _requestWritePermission() async {
    var status = await Permission.manageExternalStorage.request();

    if (status.isDenied) {
      // Permission is denied, check if rationale should be shown
      if (await Permission.manageExternalStorage.shouldShowRequestRationale) {
        // Show rationale and request permission again
        var secondStatus = await Permission.manageExternalStorage.request();
        return secondStatus.isGranted;
      } else {
        // Rationale not needed or user denied permanently
        return false; // Handle as needed
      }
    } else if (status.isPermanentlyDenied) {
      // Permission is permanently denied, open app settings
      openAppSettings();
      return false; // Handle as needed
    } else {
      // Permission is granted
      return true;
    }
  }*/



  // Working For android versions 13 and 14
  /* Future<bool> _requestWritePermission() async {
    var manageExternalStorageStatus = await Permission.manageExternalStorage.status;

    if (manageExternalStorageStatus.isDenied) {
      // Show rationale and request permission again
      if (await Permission.manageExternalStorage.shouldShowRequestRationale) {
        var rationaleStatus = await Permission.manageExternalStorage.request();
        return rationaleStatus.isGranted;
      } else {
        var requestStatus = await Permission.manageExternalStorage.request();
        return requestStatus.isGranted;
      }
    } else if (manageExternalStorageStatus.isPermanentlyDenied) {
      // Permission is permanently denied, open app settings
      openAppSettings();
      return false;
    } else if (manageExternalStorageStatus.isGranted) {
      return true;
    }

    return false; // Default return if no other conditions met
  }*/




  Future<bool> _requestWritePermission() async {
    String androidveriosn = Platform.operatingSystemVersion.split(" ").first;
    print(androidveriosn);

    final plugin = DeviceInfoPlugin();
    final android = await plugin.androidInfo;

    final storagePermission = Platform.isAndroid && android.version.sdkInt >= 33
        ? Permission.manageExternalStorage
        : Permission.storage;

    /*final plugin = DeviceInfoPlugin();
    final android = await plugin.androidInfo;
    final storageStatus = android.version.sdkInt < 33
        ? await Permission.storage.request()
        : await Permission.manageExternalStorage.request();*/

    var status = await storagePermission.status;

    if (status.isDenied) {
      // Show rationale and request permission again
      if (await storagePermission.shouldShowRequestRationale) {
        var rationaleStatus = await storagePermission.request();
        return rationaleStatus.isGranted;
      } else {
        var requestStatus = await storagePermission.request();
        return requestStatus.isGranted;
      }
    } else if (status.isPermanentlyDenied) {
      // Permission is permanently denied, open app settings
      openAppSettings();
      return false;
    } else if (status.isGranted) {
      return true;
    }

    return false; // Default return if no other conditions met
  }





  Future<bool> _isAndroid14OrHigher() async {
    var androidInfo = await DeviceInfoPlugin().androidInfo;
    return androidInfo.version.sdkInt >= 34; // SDK 34 corresponds to Android 14
  }


}
