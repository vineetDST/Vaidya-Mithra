import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/services.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';
import 'package:ysr_mithra/models/dconbewnwhlist2a.dart';
import 'package:ysr_mithra/models/getcardfinallist.dart';
import 'package:ysr_mithra/models/getdistricts.dart';
import 'package:ysr_mithra/screens/CEONWHOnBedCases/ceonwhonbedcases3A.dart';
import 'package:ysr_mithra/screens/DCNWHonbedCases/dcnwhonbedcases3A.dart';
import 'package:ysr_mithra/screens/DischargedPatients/discharge_patient2nd.dart';
import 'package:ysr_mithra/screens/Hospitals/hospitals_screen.dart';
import 'package:ysr_mithra/screens/Navigation/navigation_home_screen.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/testing/testsearch.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';

class CEONWHonbedhospitalsListScreen extends StatefulWidget {
  String districtidval;
  String hospitaltypecal;
  String myselectedNwhHospital;
  String SelectedHospitalName;

  CEONWHonbedhospitalsListScreen(this.districtidval, this.hospitaltypecal,
      this.myselectedNwhHospital, this.SelectedHospitalName,
      {Key? key})
      : super(key: key);

  @override
  _CEONWHonbedhospitalsListScreenState createState() =>
      _CEONWHonbedhospitalsListScreenState();
}

class _CEONWHonbedhospitalsListScreenState
    extends State<CEONWHonbedhospitalsListScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  APIService apiService = new APIService();
  ConnectivityService connectivityservice = new ConnectivityService();
  ExceptionHandle excep = ExceptionHandle();
  ProgressDialog? progressDialog;

  List<DCNWHlist2A> dcnwh2ahosplistfinalval = [];

  @override
  void initState() {
    doInitialApiCall();
    super.initState();
  }

  Future doInitialApiCall() async {
    DoAPIOnBedNWHList2A();
  }

  @override
  Widget build(BuildContext context) {
    /* SizeConfig().init(context);
    FocusScope.of(context).requestFocus(new FocusNode());*/
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);

    return

        /*WillPopScope(
      onWillPop: () async {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) =>
                NavigationHomeScreen("CEOONBedNwh"),
          ),
          (Route route) => false,
        );
        return false;
      },
      child: */

        Scaffold(
      // resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("On Bed NWHs"), centerTitle: true,
          // leading: Icon(Icons.menu),
          /*leading: Builder(
            builder: (BuildContext context) {
              return IconButton(
                icon: Icon(
                  Icons.arrow_back,
                ),
                // Put icon of your preference.
                onPressed: () {
                  Navigator.of(context).pop();

                  */ /*Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (BuildContext context) =>
                            NavigationHomeScreen("CEOONBedNwh"),
                      ),
                      (Route route) => false,
                    );*/ /*
                },
              );
            },
          ),*/
          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
          ]),
      body: Scrollbar(
        child: ListView(
          children: <Widget>[
            Visibility(
              visible: widget.SelectedHospitalName != "" ? true : false,
              child: Container(
                color: Colors.yellow[300],
                margin: EdgeInsets.symmetric(
                    vertical: MediaQuery.of(context).size.height * 0.00,
                    horizontal: MediaQuery.of(context).size.height * 0.0),
                alignment: Alignment.center,
                padding: const EdgeInsets.only(left: 0.0),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Container(
                        /*width: MediaQuery.of(context).size.height * 0.160,
                      height: MediaQuery.of(context).size.height * 0.060,*/
                        margin: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.010,
                            right: MediaQuery.of(context).size.height * 0.010,
                            bottom: MediaQuery.of(context).size.height * 0.00,
                            top: MediaQuery.of(context).size.height * 0.01),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                                MediaQuery.of(context).size.height * 0.028),
                            gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                stops: [
                                  0.5,
                                  0.9
                                ],
                                colors: [
                                  Colors.yellow[300]!,
                                  Colors.yellow[300]!
                                ])),
                        alignment: Alignment.center,
                        padding: const EdgeInsets.only(left: 0.0),
                        // height:
                        // MediaQuery.of(context).size.height * 0.070,
                        child: Text(widget.SelectedHospitalName,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.blue[900],
                              fontSize:
                                  MediaQuery.of(context).size.height * 0.024,
                            )),
                      ),
                    ]),
              ),
            ),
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
                color: Colors.grey[300],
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
                              left: MediaQuery.of(context).size.height * 0.010,
                              right: MediaQuery.of(context).size.height * 0.005,
                              top: MediaQuery.of(context).size.height * 0.005,
                              bottom:
                                  MediaQuery.of(context).size.height * 0.00),
                          width: double.infinity,
                          // height: SizeConfig.blockSizeVertical * 15,
                          /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                /*  Divider(
                                  height: 0,
                                  indent: 0,
                                  thickness:
                                      MediaQuery.of(context).size.height *
                                          0.002,
                                  color: Color(0xFFDBDBDB),
                                ),*/
                                Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.00,
                                      right:
                                          MediaQuery.of(context).size.height *
                                              0.00,
                                      top: MediaQuery.of(context).size.height *
                                          0.015,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.015),
                                  width: double.infinity,
                                  // height: SizeConfig.blockSizeVertical * 15,
                                  /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                                  child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: <Widget>[
                                        Expanded(
                                          flex: 1,
                                          child: Container(
                                            alignment: Alignment.center,
                                            child: Text("S.No",
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.018)),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 8,
                                          child: Container(
                                            alignment: Alignment.center,
                                            child: Text("Speciality Name",
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.018)),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 5,
                                          child: Container(
                                            alignment: Alignment.center,
                                            child: Text("Speciality Code",
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.018)),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 5,
                                          child: Container(
                                            alignment: Alignment.center,
                                            child: Text("No of onbed Cases",
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.018)),
                                          ),
                                        ),
                                      ]),
                                ),
                                Divider(
                                  height: 0,
                                  indent: 0,
                                  thickness:
                                      MediaQuery.of(context).size.height *
                                          0.001,
                                  color: Colors.white,
                                ),
                                Container(
                                  margin: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        0.010,
                                    bottom: MediaQuery.of(context).size.height *
                                        0.0,
                                    left: MediaQuery.of(context).size.height *
                                        0.00,
                                    right: MediaQuery.of(context).size.height *
                                        0.00,
                                  ),
                                  padding: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        0.0,
                                    bottom: MediaQuery.of(context).size.height *
                                        0.0,
                                    left: MediaQuery.of(context).size.height *
                                        0.00,
                                    right: MediaQuery.of(context).size.height *
                                        0.00,
                                  ),
                                  child: ListView.builder(
                                      physics: ScrollPhysics(),
                                      // physics: const AlwaysScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      // itemCount: 5,
                                      itemCount: dcnwh2ahosplistfinalval.length,
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        return GestureDetector(
                                          onTap: () {},
                                          child: Column(children: <Widget>[
                                            Container(
                                              padding: EdgeInsets.only(
                                                  left: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.00,
                                                  right: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.00,
                                                  top: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.02,
                                                  bottom: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.02),
                                              width: double.infinity,
                                              // height: SizeConfig.blockSizeVertical * 15,
                                              /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                                              child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: <Widget>[
                                                    Expanded(
                                                      flex: 1,
                                                      child: Container(
                                                        padding:
                                                            EdgeInsets.only(
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                          left: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                          right: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                        ),
                                                        child: Text(
                                                            (index + 1)
                                                                .toString(),
                                                            textAlign:
                                                                TextAlign.left,
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                // fontWeight: FontWeight.bold,
                                                                fontSize: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.016)),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      flex: 8,
                                                      child: Container(
                                                        padding:
                                                            EdgeInsets.only(
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                          left: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                          right: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.005,
                                                        ),
                                                        alignment:
                                                            Alignment.center,
                                                        child: Text(
                                                            dcnwh2ahosplistfinalval[
                                                                    index]
                                                                .specialityName ?? '',
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                // fontWeight: FontWeight.bold,
                                                                fontSize: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.016)),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      flex: 5,
                                                      child: Container(
                                                        padding:
                                                            EdgeInsets.only(
                                                          top: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                          bottom: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.00,
                                                          left: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.005,
                                                          right: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.005,
                                                        ),
                                                        alignment:
                                                            Alignment.center,
                                                        child: Text(
                                                            dcnwh2ahosplistfinalval[
                                                                    index]
                                                                .specialityCode ?? '',
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                // fontWeight: FontWeight.bold,
                                                                fontSize: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.016)),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      flex: 5,
                                                      child: GestureDetector(
                                                        onTap: () {
                                                          Navigator.of(context)
                                                              .push(
                                                            MaterialPageRoute(
                                                              builder:
                                                                  (BuildContext
                                                                      context) {
                                                                return CEONWHonbedCases3A(
                                                                    widget
                                                                        .districtidval,
                                                                    widget
                                                                        .hospitaltypecal,
                                                                    widget
                                                                        .myselectedNwhHospital,
                                                                    dcnwh2ahosplistfinalval[
                                                                            index]
                                                                        .hospId ?? '',
                                                                    dcnwh2ahosplistfinalval[
                                                                            index]
                                                                        .specialityCode ?? '');
                                                              },
                                                            ),
                                                          );

                                                          /* Navigator.push(
                                                            context,
                                                            MaterialPageRoute(
                                                              builder: (context) => CEONWHonbedCases3A(
                                                                  widget
                                                                      .districtidval,
                                                                  widget
                                                                      .hospitaltypecal,
                                                                  widget
                                                                      .myselectedNwhHospital,
                                                                  dcnwh2ahosplistfinalval[
                                                                          index]
                                                                      .hospId,
                                                                  dcnwh2ahosplistfinalval[
                                                                          index]
                                                                      .specialityCode),
                                                            ),
                                                          );*/

                                                          /* Navigator.of(context)
                                                              .push(
                                                            MaterialPageRoute(
                                                              builder:
                                                                  (BuildContext
                                                                      context) {
                                                                return CEONWHonbedCases3A(
                                                                    dcnwh2ahosplistfinalval);
                                                              },
                                                            ),
                                                          );*/

                                                          /* Navigator.of(context)
                                                              .pushAndRemoveUntil(
                                                            MaterialPageRoute(
                                                              builder: (BuildContext context) => CEONWHonbedCases3A(
                                                                  widget
                                                                      .districtidval,
                                                                  widget
                                                                      .hospitaltypecal,
                                                                  widget
                                                                      .myselectedNwhHospital,
                                                                  dcnwh2ahosplistfinalval[
                                                                          index]
                                                                      .hospId,
                                                                  dcnwh2ahosplistfinalval[
                                                                          index]
                                                                      .specialityCode),
                                                            ),
                                                            (Route route) =>
                                                                false,
                                                          );*/
                                                        },
                                                        child: Container(
                                                          padding:
                                                              EdgeInsets.only(
                                                            top: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.00,
                                                            bottom: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.00,
                                                            left: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.005,
                                                            right: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.00,
                                                          ),
                                                          alignment:
                                                              Alignment.center,
                                                          child: Text(
                                                              dcnwh2ahosplistfinalval[
                                                                      index]
                                                                  .onBedCasesCount ?? '',
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  // fontWeight: FontWeight.bold,
                                                                  fontSize: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .height *
                                                                      0.016)),
                                                        ),
                                                      ),
                                                    ),
                                                  ]),
                                            ),
                                            Divider(
                                              height: 0,
                                              indent: 0,
                                              thickness: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.002,
                                              color: Color(0xFFDBDBDB),
                                            ),
                                          ]),
                                        );
                                      }),
                                ),
                              ]),
                        ),
                      ]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
    // );
  }

  void DoAPIOnBedNWHList2A() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        progressDialog?.showMaterial(
            title: "Loading Data", message: "Please wait");

        var user = await apiService.getOnBedNWHList2A(widget.districtidval,
            widget.hospitaltypecal, widget.myselectedNwhHospital);

        try {
          if (user.getdcnwh2ahosp.isEmpty) {
            setState(() {
              dcnwh2ahosplistfinalval = user.getdcnwh2ahosp;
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
          dcnwh2ahosplistfinalval = user.getdcnwh2ahosp;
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

        var user = await apiService.getcountsbyNWH("myselectedNwhHospital");

        if (user.hospId != null) {
          setState(() {
            // hospId = user.hospId;
          });
          progressDialog?.dismiss();
          /* final snackBar = SnackBar(content: Text(" Data Found"));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
                */
        } else {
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
}
