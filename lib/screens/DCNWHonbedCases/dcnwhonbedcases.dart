import 'dart:io';
import 'package:flutter/services.dart';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as path;
import 'package:permission_handler/permission_handler.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';
import 'package:ysr_mithra/models/dcnwhcountsbyhospital.dart';
import 'package:ysr_mithra/models/dcnwhdrophospitallist.dart';
import 'package:ysr_mithra/models/dcnwhonbedcasesmodelmain.dart';
import 'package:ysr_mithra/models/dcnwhonbedcountbytype.dart';
import 'package:ysr_mithra/models/dconbedcaseslist2b.dart';
import 'package:ysr_mithra/models/dconbewnwhlist2a.dart';
import 'package:ysr_mithra/screens/DCNWHonbedCases/dcnwhonbedcases2A.dart';
import 'package:ysr_mithra/screens/DCNWHonbedCases/dcnwhonbedcases2B.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:ysr_mithra/utils/user_secure_storage.dart';

class DCNWHonbedCasesScreen extends StatefulWidget {
  @override
  _DCNWHonbedCasesScreenState createState() => _DCNWHonbedCasesScreenState();
}

class _DCNWHonbedCasesScreenState extends State<DCNWHonbedCasesScreen> {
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
  String Selecteddistid = "";
  String patientavailable = "";
  String patientnotavailable = "";

  List<DCNWHdrophospitallistList>? dcnewhdrophospitallistmain;

  List<DCNWHonbedCasesList>? dcnwhonbedcaseslistval;

  List<DCNWHcountsbyhosp>? dcnewhcountsbyhospval;

  List<DCNWHlist2A>? dcnwh2ahosplist;

  List<DCNWHCaseslist2B>? dcnwhcases2blist;
 
  List<DCNWHonbedcountbytype>? dconbedcountbytype = [];
   

  CustomAlert customalert = new CustomAlert();

  String SelectedHospitalName = "";

  String OnBedNWHSVisited = "";
  static const platform = MethodChannel('com.sritindiapvtltd.ysr_mithra/notifications');

  @override
  void initState() {
    doInitialApiCall();
    super.initState();
  }

  Future doInitialApiCall() async {
    DoAPICallForInitialData();
  }

  @override
  Widget build(BuildContext context) {
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);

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
                              mainAxisAlignment: MainAxisAlignment.start,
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
                                                    "Hospital District",
                                                    style: TextStyle(
                                                        color: Colors.white,
                                                        // color: Colors.blue[600],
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
                                                Text(
                                                  ": $districtnameval",
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      // fontWeight: FontWeight.bold,
                                                      fontSize:
                                                      MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height *
                                                          0.025),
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

                                                          (dcnewhdrophospitallistmain ?? [])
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
                              myhospitaltype = null;
                              myselectedNwhHospital = null;
                              (dcnewhdrophospitallistmain ?? []).clear();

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


                              // OnBed NWH's To Be Visited
                              GestureDetector(
                                onTap: () {
                                  // DoAPIOnBedNWHList2A();

                                  print(onbednwhcount);
                                  if (onbednwhcount == "" ||
                                      onbednwhcount == "0") {} else {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (BuildContext context) {
                                          return DCNWHonbedhospitalsListScreen(
                                              districtidval,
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


                              // OnBed NWH's Visited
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
                                                child:

                                               /* Stack(
                                                                          children: [
                                                                            // Underline with a different color
                                                                            Positioned(
                                                                              bottom: 0, // Align the underline with the text
                                                                              child: Container(
                                                                                height: 2,
                                                                                color: Colors.blue[900], // Set the underline color here
                                                                                width: 75, // Set the width equal to text width
                                                                              ),
                                                                            ),
                                                                            // Actual clickable text
                                                                            RichText(
                                                                              text: TextSpan(
                                                                                text: onbedsubmittedcasescount !=
                                                                                    null
                                                                                    ? onbedsubmittedcasescount
                                                                                    : "",
                                                                                style: TextStyle(
                                                                                  color: Colors.blue,
                                                                                  fontWeight: FontWeight
                                                                                      .bold,// Set the text color here
                                                                                  fontSize: MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.02,
                                                                                ),

                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),*/
                                                    
                                                    
                                                    
                                                  Text(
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




                                                                     /* Stack(
                                                                          children: [
                                                                            // Underline with a different color
                                                                            Positioned(
                                                                              bottom: 0, // Align the underline with the text
                                                                              child: Container(
                                                                                height: 2,
                                                                                color: Colors.blue[900], // Set the underline color here
                                                                                width: 75, // Set the width equal to text width
                                                                              ),
                                                                            ),
                                                                            // Actual clickable text
                                                                            RichText(
                                                                              text: TextSpan(
                                                                                text:  OnBedNWHSVisited !=
                                                                            null
                                                                            ? OnBedNWHSVisited
                                                                            : "",
                                                                                style: TextStyle(
                                                                                  color: Colors.blue,
                                                                                  fontWeight: FontWeight
                                                                                      .bold,// Set the text color here
                                                                                  fontSize: MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.02,
                                                                                ),

                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),*/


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
                                          return DCNWHonbedcasesListScreen(
                                              districtidval,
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

                              // // OnBed Cases Visited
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


                                                                        /*Stack(
                                                                          children: [
                                                                            // Underline with a different color
                                                                            Positioned(
                                                                              bottom: 0, // Align the underline with the text
                                                                              child: Container(
                                                                                height: 2,
                                                                                color: Colors.blue[900], // Set the underline color here
                                                                                width: 75, // Set the width equal to text width
                                                                              ),
                                                                            ),
                                                                            // Actual clickable text
                                                                            RichText(
                                                                              text: TextSpan(
                                                                                text: onbedsubmittedcasescount !=
                                                                                    null
                                                                                    ? onbedsubmittedcasescount
                                                                                    : "",
                                                                                style: TextStyle(
                                                                                  color: Colors.blue,
                                                                                  fontWeight: FontWeight
                                                                                      .bold,// Set the text color here
                                                                                  fontSize: MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.02,
                                                                                ),

                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),*/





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
                                onTap: () {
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




                                                                        /*Stack(
                                                                          children: [
                                                                            // Underline with a different color
                                                                            Positioned(
                                                                              bottom: 0, // Align the underline with the text
                                                                              child: Container(
                                                                                height: 2,
                                                                                color: Colors.blue[900], // Set the underline color here
                                                                                width: 75, // Set the width equal to text width
                                                                              ),
                                                                            ),
                                                                            // Actual clickable text
                                                                            RichText(
                                                                              text: TextSpan(
                                                                                text:  patientavailable !=
                                                                                    null
                                                                                    ? patientavailable
                                                                                    : "",
                                                                                style: TextStyle(
                                                                                  color: Colors.blue,
                                                                                  fontWeight: FontWeight
                                                                                      .bold,// Set the text color here
                                                                                  fontSize: MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.02,
                                                                                ),

                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ), */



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
                                onTap: () {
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


                                                                        /*Stack(
                                                                          children: [
                                                                            // Underline with a different color
                                                                            Positioned(
                                                                              bottom: 0, // Align the underline with the text
                                                                              child: Container(
                                                                                height: 2,
                                                                                color: Colors.blue[900], // Set the underline color here
                                                                                width: 75, // Set the width equal to text width
                                                                              ),
                                                                            ),
                                                                            // Actual clickable text
                                                                            RichText(
                                                                              text: TextSpan(
                                                                                text: patientnotavailable !=
                                                                                    null
                                                                                    ? patientnotavailable
                                                                                    : "",
                                                                                style: TextStyle(
                                                                                  color: Colors.blue,
                                                                                  fontWeight: FontWeight
                                                                                      .bold,// Set the text color here
                                                                                  fontSize: MediaQuery
                                                                                      .of(
                                                                                      context)
                                                                                      .size
                                                                                      .height *
                                                                                      0.02,
                                                                                ),

                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),*/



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
                                return DCNWHonbedCases3C(
                                    districtidval,
                                    myhospitaltypesendval,
                                    myselectedNwhHospital == null
                                        ? ""
                                        : myselectedNwhHospital);
                              },
                            ),
                          );*/ /*


                          Navigator.of(
                              context)
                              .pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (BuildContext context) => DCNWHonbedCases3C(
                                  districtidval,
                                  myhospitaltypesendval,
                                  myselectedNwhHospital == null
                                      ? ""
                                      : myselectedNwhHospital),
                            ),
                                (Route route) =>
                            false,
                          );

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

        var user = await apiService.getDCOnbedDetails();

        try {
          if (user.getdcnwhonbedcaseslist.isNotEmpty) {
            setState(() {
              dcnwhonbedcaseslistval = user.getdcnwhonbedcaseslist;
              districtnameval = (dcnwhonbedcaseslistval?[0])?.districtName ?? '';
              districtidval = dcnwhonbedcaseslistval?[0]?.districtId ?? '' ;
              onbednwhcount = dcnwhonbedcaseslistval?[0]?.onBedNwhCount ?? '' ;
              onbedcasescount = dcnwhonbedcaseslistval?[0]?.onBedCasesCount ?? '' ;
              onbedsubmittedcasescount = dcnwhonbedcaseslistval?[0]?.submitCasesCount ?? '' ;
              patientavailable = dcnwhonbedcaseslistval?[0]?.patAvailable ?? '' ;
              patientnotavailable = dcnwhonbedcaseslistval?[0]?.patNotAvailable ?? '' ;
              OnBedNWHSVisited = dcnwhonbedcaseslistval?[0]?.submitHospCount ?? '' ;
            });
            progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(" Data  Found"));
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
        // setState(() {
        //   dcnwhonbedcaseslistval = user.getdcnwhonbedcaseslist;
        //   districtnameval = dcnwhonbedcaseslistval?[0]?.districtName ?? '' ;
        //   districtidval = dcnwhonbedcaseslistval?[0]?.districtId ?? '';
        //   onbednwhcount = dcnwhonbedcaseslistval?[0]?.onBedNwhCount ?? '';
        //   onbedcasescount = dcnwhonbedcaseslistval?[0]?.onBedCasesCount ?? '';
        //   onbedsubmittedcasescount = dcnwhonbedcaseslistval?[0]?.submitCasesCount ?? '';
        //   patientavailable = dcnwhonbedcaseslistval?[0]?.patAvailable ?? '';
        //   patientnotavailable = dcnwhonbedcaseslistval?[0]?.patNotAvailable ?? '';
        //   OnBedNWHSVisited = dcnwhonbedcaseslistval?[0]?.submitHospCount ?? '';
        // });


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
            districtidval, myhospitaltypesendval);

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
            districtidval, myhospitaltypesendval);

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
          if (user.getdcnewhcountsbyhosp.isNotEmpty) {
            setState(() {
              dcnewhcountsbyhospval = user.getdcnewhcountsbyhosp;
              onbednwhcount = "1";
              onbedcasescount = dcnewhcountsbyhospval?[0]?.onBedCasesCount ?? '';
              onbedsubmittedcasescount = dcnewhcountsbyhospval?[0]?.submitCasesCount ?? '';
              SelectedHospitalName = dcnewhcountsbyhospval?[0]?.hospName ?? '';
              onbedsubmittedcasescount = dcnewhcountsbyhospval?[0]?.submitCasesCount ?? '';
              patientavailable = dcnewhcountsbyhospval?[0]?.patAvailable ?? '';
              patientnotavailable = dcnewhcountsbyhospval?[0]?.patNotAvailable ?? '';
              OnBedNWHSVisited = dcnewhcountsbyhospval?[0]?.submitHospCount ?? '';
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
              onbedsubmittedcasescount = "0";
              OnBedNWHSVisited = "0";
            });
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            // customalert.showError(context);
          }
        }
        // setState(() {
        //   dcnewhcountsbyhospval = user.getdcnewhcountsbyhosp;
        //   onbednwhcount = "1";
        //   onbedcasescount = dcnewhcountsbyhospval?[0]?.onBedCasesCount ?? '';
        //   onbedsubmittedcasescount = dcnewhcountsbyhospval?[0]?.submitCasesCount ?? '';
        //   SelectedHospitalName = dcnewhcountsbyhospval?[0]?.hospName ?? '';
        //   onbedsubmittedcasescount = dcnewhcountsbyhospval?[0]?.submitCasesCount ?? '';
        //   patientavailable = dcnewhcountsbyhospval?[0]?.patAvailable ?? '';
        //   patientnotavailable = dcnewhcountsbyhospval?[0]?.patNotAvailable ?? '';
        //   OnBedNWHSVisited = dcnewhcountsbyhospval?[0]?.submitHospCount ?? '';
        // });

        // progressDialog?.dismiss();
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
            myhospitaltypesendval, Selecteddistid);

        try {
          if (user.getnehcountbytype.isEmpty) {
            setState(() {
              dconbedcountbytype = user.getnehcountbytype;
              onbednwhcount = dconbedcountbytype?[0]?.onBedNwhCount ?? '';
              onbedcasescount = dconbedcountbytype?[0]?.onBedCasesCount ?? '';
              onbedsubmittedcasescount = dconbedcountbytype?[0]?.submitCasesCount ?? '';
              onbedsubmittedcasescount = dconbedcountbytype?[0]?.submitCasesCount ?? '';
              patientavailable = dconbedcountbytype?[0]?.patAvailable ?? '';
              patientnotavailable = dconbedcountbytype?[0]?.patNotAvailable ?? '';
              OnBedNWHSVisited = dconbedcountbytype?[0]?.submitHospCount ?? '';
            });


            /*final snackBar = SnackBar(content: Text(" Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
            */
          }
        } catch (_) {
          excep = user;
          String errormessage = excep.message ?? '';
          if (errormessage == "No Records Found") {

            setState(() {
              onbednwhcount = "0";
              onbedcasescount = "0";
              onbedsubmittedcasescount = "0";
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
          onbednwhcount = dconbedcountbytype?[0]?.onBedNwhCount ?? '';
          onbedcasescount = dconbedcountbytype?[0]?.onBedCasesCount ?? '';
          onbedsubmittedcasescount = dconbedcountbytype?[0]?.submitCasesCount ?? '';
          onbedsubmittedcasescount = dconbedcountbytype?[0]?.submitCasesCount ?? '';
          patientavailable = dconbedcountbytype?[0]?.patAvailable ?? '';
          patientnotavailable = dconbedcountbytype?[0]?.patNotAvailable ?? '';
          OnBedNWHSVisited = dconbedcountbytype?[0]?.submitHospCount ?? '';
        });


      } else {

        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }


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

    // Get the current timestamp and format it
    String timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    String filename = useridValue + '_OnBedNwhsVisited_$timestamp.xlsx';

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
  /*Future<void> _downloadFileNew() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';
    var requestUrl = apiService.BaseUrl + 'miscellaneous/getHospWiseSubmitCaseDetails';
    var postData = {
      "hospId": myselectedNwhHospital ?? "",
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    Dio dio = Dio();

    String timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    String filename = useridValue + 'OnBedNwhsVisited$timestamp.xlsx';


    progressDialog.showMaterial(title: "Downloading Excel", message: "Please wait");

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

        await platform.invokeMethod('showNotification', {
          'title': 'File Downloaded!',
          'body': 'Your file has been downloaded.',
          'filePath': filePath,
        });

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

        await platform.invokeMethod('showNotification', {
          'title': 'File Downloaded!',
          'body': 'Your file has been downloaded.',
          'filePath': filePath,
        });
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
  }*/

  // Method channels for Notifications
  /*Future<void> _downloadFileNew() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    var requestUrl = apiService.BaseUrl + 'miscellaneous/getCaseWiseSubmitCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": districtidval,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    bool hasPermission = await _requestWritePermission();
    if (!hasPermission) return;

    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited';

    progressDialog.showMaterial(title: "Downloading Excel", message: "Please wait");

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
  /*Future<void> _downloadOnBedCasesVisited() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // https://uat.drntrvaidyaseva.ap.gov.in/vaidyamithra/miscellaneous/getCaseWiseSubmitCaseDetails
    var requestUrl = apiService.BaseUrl +
        'miscellaneous/getCaseWiseSubmitCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": districtidval,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    bool hasPermission = await _requestWritePermission();
    if (!hasPermission) return;
    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited';

    progressDialog.showMaterial(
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

    String timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    String filename = useridValue + 'OnBedCasesVisited$timestamp.xlsx';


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
    var requestUrl = apiService.BaseUrl +
        'miscellaneous/getPatientAvailCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": districtidval,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    bool hasPermission = await _requestWritePermission();
    if (!hasPermission) return;
    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited';

    progressDialog.showMaterial(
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

    var requestUrl = apiService.BaseUrl + 'miscellaneous/getPatientAvailCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital ?? "",
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      // 'userName': useridValue
    };

    Dio dio = Dio();

    String timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    String filename = useridValue + 'OnBedCasesPatientAvailable$timestamp.xlsx';


    progressDialog?.showMaterial(title: "Downloading Excel", message: "Please wait");

    try {
      if (await _isAndroid14OrHigher()) {
        // Use Downloads directory for Android 14 or higher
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


  // Patient Not Available in NWH
  /*Future<void> _downloadPatientNotAvailable() async {
    final accesstokenValue = await UserSecureStorage.getTokenvalue() ?? '';
    final useridValue = await UserSecureStorage.getUsername() ?? '';

    // https://uat.drntrvaidyaseva.ap.gov.in/vaidyamithra/miscellaneous/getPatientNotAvailCaseDetails
    var requestUrl = apiService.BaseUrl +
        'miscellaneous/getPatientNotAvailCaseDetails';

    var postData = {
      "hospId": myselectedNwhHospital == null ? "" : myselectedNwhHospital,
      "districtId": districtidval,
      "hospType": myhospitaltypesendval,
      'userName': useridValue
    };

    bool hasPermission = await _requestWritePermission();
    if (!hasPermission) return;
    Dio dio = Dio();
    String filename = useridValue + 'OnBedNwhsVisited';

    progressDialog.showMaterial(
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

    var requestUrl = apiService.BaseUrl + 'miscellaneous/getPatientNotAvailCaseDetails';
    var postData = {
      "hospId": myselectedNwhHospital ?? "",
      "districtId": Selecteddistid,
      "hospType": myhospitaltypesendval,
      // 'userName': useridValue
    };

    Dio dio = Dio();

    String timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    String filename = useridValue + 'OnBedCasesPatientNotAvailable$timestamp.xlsx';


    progressDialog?.showMaterial(title: "Downloading Excel", message: "Please wait");

    try {
      if (await _isAndroid14OrHigher()) {
        // Use Downloads directory for Android 14 or higher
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
