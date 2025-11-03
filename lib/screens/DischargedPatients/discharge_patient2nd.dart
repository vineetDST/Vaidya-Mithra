import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysr_mithra/NamBedPatientVisit/nam_bed_patientvisitnew3rd.dart';
import 'package:ysr_mithra/models/dischargedpatientsdetailsmain.dart';
import 'package:ysr_mithra/models/dischargedpatientslistmain.dart';
import 'package:ysr_mithra/models/onbed_patient_visit_details_main.dart';
import 'package:ysr_mithra/models/onbed_patientdetails_list_main.dart';
import 'package:ysr_mithra/screens/DischargedPatients/discharge_patient3rd.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';

class DischargedPatientsScreen2nd extends StatefulWidget {
  int selectedIndex = 0;

  List<DischargedPatientDetailsList> onbedPtientList;
  String dischargeDateval;

  DischargedPatientsScreen2nd(this.onbedPtientList, this.dischargeDateval,
      {Key? key})
      : super(key: key);

  @override
  _DischargedPatientsScreen2ndState createState() =>
      _DischargedPatientsScreen2ndState();
}

class _DischargedPatientsScreen2ndState
    extends State<DischargedPatientsScreen2nd> {
  int _selectedIndex = 0;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();

  TextEditingController searchEditTextController = TextEditingController();

  List<DischargedPatientDetailsList> dischargedPtientListaftersearch = [];
  List<DischargedPatientDetailsList> getdischargedpatientdetaillistwithoutstas = [];
  List<DischargedPatientVisitDetails> DischargedPatientvisitdetails = [];

  DischargedPatientVisitDetails _dischargedPatientVisitDetailssub =
      new DischargedPatientVisitDetails();
  DischargedPatientDetailsList getdetails = new DischargedPatientDetailsList();

  APIService apiService = new APIService();
  CustomAlert customalert = new CustomAlert();
  ExceptionHandle excep = ExceptionHandle();
  ConnectivityService connectivityservice = new ConnectivityService();

  ProgressDialog? progressDialog;
  int loadmoreval = 0;

  String? Dischargedatevalsend;

  @override
  void initState() {
    for (int i = 0; i < widget.onbedPtientList.length; i++) {
      setState(() {
        dischargedPtientListaftersearch.add(widget.onbedPtientList[i]);

        Dischargedatevalsend = widget.dischargeDateval;
      });
    }

    super.initState();
  }

  void filterSearchResults(String query) {
    dischargedPtientListaftersearch.clear();
    if (query.isNotEmpty) {
      for (int i = 0; i < widget.onbedPtientList.length; i++) {
        getdetails = widget.onbedPtientList[i];
        // if (displayfinallist.hospName.toLowerCase().contains(query.toLowerCase())   || displayfinallist.specialityName.toLowerCase().contains(query.toLowerCase())   ) {

        if ((getdetails.patientName ?? '')
            .toLowerCase()
            .contains(query.toLowerCase())) {
          setState(() {
            dischargedPtientListaftersearch.add(widget.onbedPtientList[i]);
            int i1 = dischargedPtientListaftersearch.length;
            int i2 = dischargedPtientListaftersearch.length;
          });
        }
      }
    } else {
      for (int i = 0; i < widget.onbedPtientList.length; i++) {
        setState(() {
          dischargedPtientListaftersearch.add(widget.onbedPtientList[i]);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);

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
                        FilteringTextInputFormatter.allow(RegExp('[a-zA-Z0-9]'))
                      ],
                      keyboardType: TextInputType.text,
                      onChanged: (value) {
                        print('First text field: $value');
                        filterSearchResults(value);

                        /*setState(() {

                                    // filterSearchResults(value);
                                  });*/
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
                          itemCount: dischargedPtientListaftersearch.length,
                          itemBuilder: (BuildContext context, int index) {
                            DischargedPatientDetailsList getdetails =
                                dischargedPtientListaftersearch[index];

                            return Container(
                              height: SizeConfig.blockSizeVertical * 21,
                              padding: EdgeInsets.symmetric(
                                  horizontal:
                                      MediaQuery.of(context).size.height * 0.00,
                                  vertical: MediaQuery.of(context).size.height *
                                      0.00),
                              color: Colors.white,
                              child: GestureDetector(
                                onTap: () {
                                  DoAPICallForDischargedPatientDetails(
                                      dischargedPtientListaftersearch[index]
                                          .patientId ?? '');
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
                                                    // "xxxxxxxxxxx"

                                                    getdetails.uhid != null
                                                        ? getdetails.uhid!
                                                        : 'NA',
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
                                                flex: 2,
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

                                                          getdetails.patientName !=
                                                                  null
                                                              ? ":  ${getdetails.patientName}"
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

                                                                getdetails.caseId !=
                                                                        null
                                                                    ? ":  ${getdetails.caseId}"
                                                                    : ": Case No",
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
                                                                getdetails.gender !=
                                                                        null
                                                                    ? ":  ${getdetails.gender}"
                                                                    : ": Gender",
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
                                                                getdetails.age !=
                                                                        null
                                                                    ? ":  ${getdetails.age}"
                                                                    : ": Last Updated",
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

              Visibility(
                visible:
                    dischargedPtientListaftersearch.length > 0 ? true : false,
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
                        // child: FlatButton(
                        //   onPressed: () async {
                        //     // DoAPICall();
                        //
                        //     loadmoreval = loadmoreval + 1;
                        //
                        //     DoAPICallForFullDischargedPatientDetailsList();
                        //
                        //     progressDialog?.showMaterial(
                        //     title: "Loading Data", message: "Please wait");
                        //   },
                        //   child: Text("Load More",
                        //       textAlign: TextAlign.center,
                        //       style: TextStyle(
                        //           color: Colors.white,
                        //           fontSize: MediaQuery.of(context).size.height *
                        //               0.026)),
                        // ),
                        child: TextButton(
                          onPressed: () async {
                            // DoAPICall();

                            loadmoreval = loadmoreval + 1;

                            DoAPICallForFullDischargedPatientDetailsList();

                            progressDialog?.showMaterial(
                                title: "Loading Data", message: "Please wait");
                          },
                          child: Text(
                            "Load More",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: MediaQuery.of(context).size.height * 0.026,
                            ),
                          ),
                        ),

                      ),
                    ]),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  void DoAPICallForDischargedPatientDetails(String PatientIdNo) {
    print(DischargedPatientvisitdetails.length);
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = PatientIdNo;

        if (PatientIdNo == "" || PatientIdNo == null) {
          progressDialog?.dismiss();
          final snackBar =
              SnackBar(content: Text("No Response For this Case "));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else {
          if (PatientIdNo != null) {
            var user =
                await apiService.getDischargedpatientVistDetails1(PatientIdNo);

            try {
              if (user.getdischargedpatientvisitdetails.isNotEmpty) {
                setState(() {
                  DischargedPatientvisitdetails =
                      user.getdischargedpatientvisitdetails;
                });
                progressDialog?.dismiss();
                // final snackBar = SnackBar(content: Text(" Data Found"));
                // ScaffoldMessenger.of(context).showSnackBar(snackBar);
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (BuildContext context) {
                      return DischargedPatientsScreen3rd(
                          user.getdischargedpatientvisitdetails);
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
            //   DischargedPatientvisitdetails =
            //       user.getdischargedpatientvisitdetails;
            //
            //   if (DischargedPatientvisitdetails != null) {
            //     for (int i = 0; i < DischargedPatientvisitdetails.length; i++) {
            //       _dischargedPatientVisitDetailssub =
            //           DischargedPatientvisitdetails[0];
            //     }
            //   }
            // });
            // progressDialog?.dismiss();
            //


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

  void DoAPICallForFullDischargedPatientDetailsList() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.getDischargedPatientsListDetails(
            "$loadmoreval", Dischargedatevalsend ?? '');

        try {
          if (user.getDischargedpatientdetaillist.isNotEmpty) {
            setState(() {
              getdischargedpatientdetaillistwithoutstas =
                  user.getDischargedpatientdetaillist;

              //for search
              for (int i = 0;
                  i < getdischargedpatientdetaillistwithoutstas.length;
                  i++) {
                setState(() {
                  dischargedPtientListaftersearch
                      .add(getdischargedpatientdetaillistwithoutstas[i]);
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
            final snackBar = SnackBar(
                content: Text(errormessage),
                backgroundColor: Colors.deepOrange);
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }
        // setState(() {
        //   getdischargedpatientdetaillistwithoutstas =
        //       user.getDischargedpatientdetaillist;
        //
        //   //for search
        //   for (int i = 0;
        //       i < getdischargedpatientdetaillistwithoutstas.length;
        //       i++) {
        //     setState(() {
        //       dischargedPtientListaftersearch
        //           .add(getdischargedpatientdetaillistwithoutstas[i]);
        //     });
        //   }
        // });
        // progressDialog?.dismiss();

        /* Navigator.of(context).push(
          MaterialPageRoute(
            builder: (BuildContext context) {
              return NamBedPatientVisitScreen2nd(user.getonbedpatientdetaillist);
            },
          ),
        );*/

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
