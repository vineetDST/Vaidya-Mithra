import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysr_mithra/NamBedPatientVisit/nam_bed_patientvisitnew3rd.dart';
import 'package:ysr_mithra/models/dconbednwhlist3a.dart';
import 'package:ysr_mithra/models/dconbewnwhlist2a.dart';
import 'package:ysr_mithra/models/dischargedpatientsdetailsmain.dart';
import 'package:ysr_mithra/models/dischargedpatientslistmain.dart';
import 'package:ysr_mithra/models/onbed_patient_visit_details_main.dart';
import 'package:ysr_mithra/models/onbed_patientdetails_list_main.dart';
import 'package:ysr_mithra/screens/DCNWHonbedCases/dcnwhonbedcases2A.dart';
import 'package:ysr_mithra/screens/DCNWHonbedCases/dcnwhonbedcasesdetails.dart';
import 'package:ysr_mithra/screens/DischargedPatients/discharge_patient3rd.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';

import 'package:flutter/foundation.dart'; // for Compute
import 'package:flutter/material.dart';

import 'dart:async';
import 'dart:isolate';
import 'package:flutter/material.dart';

class DCNWHonbedCases3A extends StatefulWidget {
  String districtidval;
  String hospitaltypecal;
  String myselectedNwhHospital;
  String myselectedNwhHospitalid;
  String myselectedspecialitycode;

  DCNWHonbedCases3A(
      this.districtidval,
      this.hospitaltypecal,
      this.myselectedNwhHospital,
      this.myselectedNwhHospitalid,
      this.myselectedspecialitycode,
      {Key? key})
      : super(key: key);

  @override
  _DCNWHonbedCases3AState createState() => _DCNWHonbedCases3AState();
}

class _DCNWHonbedCases3AState extends State<DCNWHonbedCases3A> {
  int _selectedIndex = 0;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();

  TextEditingController searchEditTextController = TextEditingController();

  APIService apiService = new APIService();
  CustomAlert customalert = new CustomAlert();
  ExceptionHandle excep = ExceptionHandle();
  ConnectivityService connectivityservice = new ConnectivityService();

  List<DCNWHlist3A> displayfinallistmain = [];
  List<DCNWHlist3A> displayfinallistmainaftersearch = [];
  DCNWHlist3A displayfinallist = new DCNWHlist3A();
  DCNWHlist3A getdetails = new DCNWHlist3A();

  ProgressDialog? progressDialog;
  int loadmoreval = 0;

  String? Dischargedatevalsend;

  @override
  void initState() {
    doInitialApiCall();

    // Call the isolate function from initState
    // callDoAPIOnBedNWHList3AIsolate();
    super.initState();
  }

  Future doInitialApiCall() async {
    print(widget.myselectedspecialitycode);
    DoAPIOnBedNWHList3A();
  }

  /* void callDoAPIOnBedNWHList3AIsolate() async {
    compute(doAPIOnBedNWHList3AIsolate, context);
  }*/

  Future<void> callDoAPIOnBedNWHList3AIsolate() async {
    final receivePort = ReceivePort();
    await Isolate.spawn(doAPIOnBedNWHList3AIsolate, receivePort.sendPort);
    receivePort.listen((total) {
      debugPrint('Result 2: $total');
    });
  }

  @override
  void dispose() {
    // Dispose the controller when the widget is disposed
    searchEditTextController.dispose();
    super.dispose();
  }

  void filterSearchResults(String query) {
    displayfinallistmainaftersearch.clear();
    if (query.isNotEmpty) {
      for (int i = 0; i < displayfinallistmain.length; i++) {
        displayfinallist = displayfinallistmain[i];
        // if (displayfinallist.hospName.toLowerCase().contains(query.toLowerCase())   || displayfinallist.specialityName.toLowerCase().contains(query.toLowerCase())   ) {

        if ((displayfinallist.patientName ?? '')
                .toLowerCase()
                .contains(query.toLowerCase()) ||
            (displayfinallist.caseId ?? '')
                .toLowerCase()
                .contains(query.toLowerCase()) ||
            (displayfinallist.uhid ?? '').toLowerCase().contains(query.toLowerCase())) {
          setState(() {
            displayfinallistmainaftersearch.add(displayfinallistmain[i]);
            int i1 = displayfinallistmainaftersearch.length;
            int i2 = displayfinallistmainaftersearch.length;
          });
        }
      }
    } else {
      for (int i = 0; i < displayfinallistmain.length; i++) {
        setState(() {
          displayfinallistmainaftersearch.add(displayfinallistmain[i]);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);

    return

        /* WillPopScope(
      onWillPop: () async {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) => DCNWHonbedhospitalsListScreen(
                widget.districtidval,
                widget.hospitaltypecal,
                widget.myselectedNwhHospital),
          ),
          (Route route) => false,
        );
        return false;
      },
      child: */

        Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("OnBed NWHs"), centerTitle: true,
          // leading: Icon(Icons.menu),
          /*leading: Builder(
              builder: (BuildContext context) {
                return IconButton(
                  icon: Icon(
                    Icons.arrow_back,
                  ),
                  // Put icon of your preference.
                  onPressed: () {
                    // Navigator.of(context).pop();
                  },
                );
              },
            ),*/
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
      body: Material(
        child: Scrollbar(
          child: Form(
            child: ListView(children: <Widget>[
              // For Search
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.height * 0.007,
                    vertical: 0.0),
                child: Card(
                  child: Container(
                    child: TextFormField(
                      autofocus: false,
                      controller: searchEditTextController,
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(15),
                        FilteringTextInputFormatter.allow(
                            RegExp('[a-zA-Z0-9 ]'))
                      ],
                      keyboardType: TextInputType.text,
                      onChanged: (value) {
                        setState(() {
                          filterSearchResults(value);
                        });
                      },
                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(
                              MediaQuery.of(context).size.height * 0.007)),
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(
                                MediaQuery.of(context).size.height * 0.007)),
                            borderSide: BorderSide(color: Colors.grey)),
                        contentPadding: EdgeInsets.symmetric(
                            horizontal:
                                MediaQuery.of(context).size.height * 0.022,
                            vertical:
                                MediaQuery.of(context).size.height * 0.016),
                        hintText: "Search",
                        // border: InputBorder.none,
                        prefixIcon: IconButton(
                            onPressed: () {}, icon: Icon(Icons.search)),
                        suffix: GestureDetector(
                            onTap: () {
                              searchEditTextController.clear();
                              filterSearchResults(
                                  searchEditTextController.text);
                            },
                            child: Icon(Icons.clear)),
                      ),
                    ),
                  ),
                ),
              ),

              Container(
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
                          itemCount: displayfinallistmainaftersearch.length,
                          itemBuilder: (BuildContext context, int index) {
                            for (int i = 0;
                                i < displayfinallistmainaftersearch.length;
                                i++) {
                              getdetails = displayfinallistmainaftersearch[i];
                            }

                            return Container(
                              height: SizeConfig.blockSizeVertical * 21,
                              padding: EdgeInsets.symmetric(
                                  horizontal:
                                      MediaQuery.of(context).size.height * 0.00,
                                  vertical: MediaQuery.of(context).size.height *
                                      0.00),
                              color: Colors.white,
                              child: GestureDetector(
                                onTap: () async {
                                  /* DoAPICallForDischargedPatientDetails(dcnwh2ahosplistaftersearch[index].onBedCasesCount);
                                  progressDialog.showMaterial(
                                      title: "Loading Data",
                                      message: "Please wait");

                                  // Fluttertoast.showToast(msg: "Selected ${index}", toastLength: Toast.LENGTH_SHORT);
*/

                                  /* Navigator.of(context).pushAndRemoveUntil(
                                      MaterialPageRoute(
                                        builder: (BuildContext context) =>
                                            DCNWHonbedCaseDetailsScreen(
                                          widget.districtidval,
                                          widget.hospitaltypecal,
                                          widget.myselectedNwhHospital,
                                          widget.myselectedNwhHospitalid,
                                          displayfinallistmainaftersearch[index]
                                                      .caseId !=
                                                  null
                                              ? displayfinallistmainaftersearch[
                                                      index]
                                                  .caseId
                                              : "NA",
                                          widget.myselectedspecialitycode,
                                        ),
                                      ),
                                      (Route route) => false,
                                    );*/

                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          DCNWHonbedCaseDetailsScreen(
                                        widget.districtidval,
                                        widget.hospitaltypecal,
                                        widget.myselectedNwhHospital,
                                        widget.myselectedNwhHospitalid,
                                        displayfinallistmainaftersearch[index]
                                                    .caseId !=
                                                null
                                            ? displayfinallistmainaftersearch[
                                                    index]
                                                .caseId!
                                            : "NA",
                                        widget.myselectedspecialitycode,
                                      ),
                                    ),
                                  );
                                  doInitialApiCall();

                                  /* Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (BuildContext context) {
                                        return DCNWHonbedCaseDetailsScreen(
                                          widget.districtidval,
                                          widget.hospitaltypecal,
                                          widget.myselectedNwhHospital,
                                          widget.myselectedNwhHospitalid,
                                          displayfinallistmainaftersearch[index]
                                                      .caseId !=
                                                  null
                                              ? displayfinallistmainaftersearch[
                                                      index]
                                                  .caseId
                                              : "NA",
                                          widget.myselectedspecialitycode,
                                        );
                                      },
                                    ),
                                  );*/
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
                                                  0.024),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Align(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  child: Icon(Icons
                                                      .credit_card_outlined)),
                                              Container(
                                                  margin: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.012),
                                                  child: Text(
                                                    displayfinallistmainaftersearch[
                                                                    index]
                                                                .uhid !=
                                                            null
                                                        ? ":  ${displayfinallistmainaftersearch[index].uhid}"
                                                        : ": NA",
                                                    style: TextStyle(
                                                        fontSize: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.025),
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
                                                  begin: Alignment.centerLeft,
                                                  end: Alignment.centerRight,
                                                  stops: [
                                                0.5,
                                                0.9
                                              ],
                                                  colors: [
                                                Colors.white70,
                                                Colors.white70
                                              ])),
                                          child:

                                              /*Expanded(
                                                  // flex: 3,
                                                  child:*/

                                              Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceAround,
                                            children: <Widget>[
                                              Expanded(
                                                flex: 1,
                                                child: Padding(
                                                  padding: EdgeInsets.only(
                                                      left:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.012,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.012),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: <Widget>[
                                                      Expanded(
                                                        flex: 1,
                                                        child: Container(
                                                            child: Text("Name",
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .black,
                                                                    fontSize: MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.022))),
                                                      ),
                                                      Expanded(
                                                        flex: 1,
                                                        child: Container(
                                                            child: Text(
                                                                "Case No",
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .black,
                                                                    fontSize: MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.022))),
                                                      ),
                                                      Expanded(
                                                        flex: 1,
                                                        child: Container(
                                                            child: Text(
                                                                "Gender",
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .black,
                                                                    fontSize: MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.022))),
                                                      ),
                                                      Expanded(
                                                        flex: 1,
                                                        child: Container(
                                                            child: Text("Age",
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .black,
                                                                    fontSize: MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.022))),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 3,
                                                child: Padding(
                                                  padding: EdgeInsets.only(
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.012),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: <Widget>[
                                                      Expanded(
                                                        flex: 1,
                                                        child: Container(
                                                            child: Text(
                                                          // ": ABC"

                                                          displayfinallistmainaftersearch[
                                                                          index]
                                                                      .patientName !=
                                                                  null
                                                              ? ":  ${displayfinallistmainaftersearch[index].patientName}"
                                                              : ": NA",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black54,
                                                              fontSize: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.022),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        )),
                                                      ),
                                                      Expanded(
                                                        flex: 1,
                                                        child: Container(
                                                            child: Text(

                                                                // ": XYZ"

                                                                displayfinallistmainaftersearch[index]
                                                                            .caseId !=
                                                                        null
                                                                    ? ":  ${displayfinallistmainaftersearch[index].caseId}"
                                                                    : ": NA",
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .black54,
                                                                    fontSize: MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.022))),
                                                      ),
                                                      Expanded(
                                                        flex: 1,
                                                        child: Container(
                                                            child: Text(
                                                                displayfinallistmainaftersearch[index]
                                                                            .gender !=
                                                                        null
                                                                    ? ":  ${displayfinallistmainaftersearch[index].gender}"
                                                                    : ": NA",
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .black54,
                                                                    fontSize: MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.022))),
                                                      ),
                                                      Expanded(
                                                        flex: 1,
                                                        child: Container(
                                                            child: Text(
                                                                displayfinallistmainaftersearch[index]
                                                                            .age !=
                                                                        null
                                                                    ? ":  ${displayfinallistmainaftersearch[index].age}"
                                                                    : ": NA",
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .black54,
                                                                    fontSize: MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.022),
                                                                overflow:
                                                                    TextOverflow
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

              /* Visibility(
                visible: dcnwh2ahosplistaftersearch.length > 0 ? true : false,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Container(
                        width: MediaQuery.of(context).size.height * 0.240,
                        height: MediaQuery.of(context).size.height * 0.070,
                        margin: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.020,
                            right: MediaQuery.of(context).size.height * 0.00,
                            bottom: MediaQuery.of(context).size.height * 0.003,
                            top: MediaQuery.of(context).size.height * 0.003),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                                MediaQuery.of(context).size.height * 0.015),
                            gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                stops: [
                                  0.5,
                                  0.9
                                ],
                                colors: [
                                  Color(0xff025877),
                                  Color(0xff025877),
                                ])),
                        alignment: Alignment.center,
                        child: FlatButton(
                          onPressed: () async {
                            // DoAPICall();

                            loadmoreval = loadmoreval + 1;

                            // DoAPICallForFullDischargedPatientDetailsList();

                            progressDialog.showMaterial(
                                title: "Loading Data", message: "Please wait");
                          },
                          child: Text("Load More",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.026)),
                        ),
                      ),
                    ]),
              ),*/
            ]),
          ),
        ),
      ),
    );
    // );
  }

  void DoAPIOnBedNWHList3A() async {
    displayfinallistmainaftersearch.clear();
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        progressDialog?.showMaterial(
            title: "Loading Data", message: "Please wait");

        var user = await apiService.getOnBedNWHList3A(
            widget.districtidval,
            widget.hospitaltypecal,
            widget.myselectedNwhHospital,
            widget.myselectedspecialitycode);

        try {
          if (user.getdcnwh3ahosp.isEmpty) {
            setState(() {
              displayfinallistmain = user.getdcnwh3ahosp;
              //for search
              for (int i = 0; i < displayfinallistmain.length; i++) {
                setState(() {
                  displayfinallistmainaftersearch.add(displayfinallistmain[i]);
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
          if (errormessage != null) {
            progressDialog?.dismiss();
            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {
            customalert.showError(context);
          }
        }
        setState(() {
          displayfinallistmain = user.getdcnwh3ahosp;
          //for search
          for (int i = 0; i < displayfinallistmain.length; i++) {
            setState(() {
              displayfinallistmainaftersearch.add(displayfinallistmain[i]);
            });
          }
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

// Define a function to run in the isolate
  void doAPIOnBedNWHList3AIsolate(SendPort sendPort) {
    displayfinallistmainaftersearch.clear();
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        // Show progress dialog
        progressDialog?.showMaterial(
          title: "Loading Data",
          message: "Please wait",
        );

        try {
          var user = await apiService.getOnBedNWHList3A(
            widget.districtidval,
            widget.hospitaltypecal,
            widget.myselectedNwhHospital,
            widget.myselectedspecialitycode,
          );

          if (user.getdcnwh3ahosp.isEmpty) {
            // Update UI with fetched data
            setState(() {
              displayfinallistmain = user.getdcnwh3ahosp;
              displayfinallistmainaftersearch.addAll(displayfinallistmain);
            });
            progressDialog?.dismiss();
          }
        } catch (ex) {
          // Handle exceptions
          String errorMessage = ex.toString() ?? "Unknown error occurred";
          progressDialog?.dismiss();
          final snackBar = SnackBar(content: Text(errorMessage));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      } else {
        // No internet connection
        progressDialog?.dismiss();
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }
}
