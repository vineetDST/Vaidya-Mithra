import 'dart:convert';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter_native_image/flutter_native_image.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';
import 'package:ysr_mithra/NamBedPatientVisit/nam_bed_patientvisitnew3rd.dart';
import 'package:ysr_mithra/models/MedcoPatientsList.dart';
import 'package:ysr_mithra/models/onbed_patient_submit_response_list.dart';
import 'package:ysr_mithra/models/onbed_patient_visit_details_main.dart';
import 'package:ysr_mithra/models/onbed_patientdetails_list_main.dart';
import 'package:ysr_mithra/models/onbed_patients_detail_list_mainlatest.dart';
import 'package:ysr_mithra/models/onbedpatients_detailsmain.dart';
import 'package:ysr_mithra/screens/MedicoPatientVisit/medico_patientvisit3rd.dart';
import 'package:ysr_mithra/screens/Navigation/navigation_home_screen.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';

import 'dart:async';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';


class MedicoPatientVisitScreen2nd extends StatefulWidget {


  List<MedcoPatientDetailsList> medcoPtientList ;
  String  hospitalidsend;
  String statuscodeval;
  String statustextval;
  String patientidval;

  MedicoPatientVisitScreen2nd(this.medcoPtientList, this.hospitalidsend, this.statuscodeval, this.statustextval, this.patientidval,  {Key? key})
      : super(key: key);

  @override
  _MedicoPatientVisitScreen2ndState createState() => _MedicoPatientVisitScreen2ndState();
}

class _MedicoPatientVisitScreen2ndState extends State<MedicoPatientVisitScreen2nd> {
  APIService apiService = new APIService();
  CustomAlert customalert = new CustomAlert();
  ExceptionHandle excep = ExceptionHandle();
  ConnectivityService connectivityservice = new ConnectivityService();

  List<OnBedPatientVisitDetails> onBedPatientvisitdetails = [];
  OnBedPatientVisitDetails _onBedPatientVisitDetailssub = new OnBedPatientVisitDetails();

  final scaffoldKey = GlobalKey<ScaffoldState>();



  List<MedcoPatientDetailsList> medcoPtientListaftersearch = [];
  List<MedcoPatientDetailsList> medcoPtientListaftersearchTemp = [];

  MedcoPatientDetailsList getdetails = new MedcoPatientDetailsList();



  List<MedcoPatientDetailsList> getmedcopatientdetaillistwithoutstas = [];

  int loadmoreval = 0;


  ProgressDialog? progressDialog;






  String? ErrorMessage;
  static LatLng? latLng;
  LocationData? currentLocation;
  String? currentlat ;
  String? currentlang ;

  String? onbedpatientcounr;
  String? onbedpatientupdated;
  String? onbedpatienttobeupdated;

  String bannerclicked = "";

  TextEditingController searchEditTextController = TextEditingController();

  @override
  void initState() {


    for (int i = 0; i < widget.medcoPtientList.length; i++) {
      setState(() {
        medcoPtientListaftersearch.add(widget.medcoPtientList[i]);
        medcoPtientListaftersearchTemp.add(widget.medcoPtientList[i]);
      });
    }


    super.initState();
  }




  static const _chars = 'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
  Random _rnd = Random();
  String getRandomString(int length) => String.fromCharCodes(Iterable.generate(
      length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));

  String? randomvalonBedVisitFileName;
  String? nameforonBedVisitFileName;



  /*void filterSearchResults(String query) {
    medcoPtientListaftersearch.clear();
    if (query.isNotEmpty) {
      for (int i = 0; i < widget.medcoPtientList.length; i++) {
        getdetails = widget.medcoPtientList[i];
        // if (displayfinallist.hospName.toLowerCase().contains(query.toLowerCase())   || displayfinallist.specialityName.toLowerCase().contains(query.toLowerCase())   ) {

        if (getdetails.patientName.toLowerCase().contains(query.toLowerCase())   ) {
          setState(() {
            medcoPtientListaftersearch.add(widget.medcoPtientList[i]);
            int i1 = medcoPtientListaftersearch.length;
            int i2 = medcoPtientListaftersearch.length;
          });
        }
      }
    } else {
      for (int i = 0; i < widget.medcoPtientList.length; i++) {
        setState(() {
          medcoPtientListaftersearch.add(widget.medcoPtientList[i]);
        });
      }
    }
  }*/







  void filterSearchResults(String query) {
    print("filterSearchResults: medico");
    medcoPtientListaftersearch.clear();
    if (query.isNotEmpty) {
      for (int i = 0; i < medcoPtientListaftersearchTemp.length; i++) {

        getdetails = medcoPtientListaftersearchTemp[i];
        // if (displayfinallist.hospName.toLowerCase().contains(query.toLowerCase())   || displayfinallist.specialityName.toLowerCase().contains(query.toLowerCase())   ) {



        if(getdetails.caseId == null){

          if ((getdetails.patientName ?? '').toLowerCase().contains(query.toLowerCase()) ||
              (getdetails.patientId ?? '').toLowerCase().contains(query.toLowerCase())
            || (getdetails.caseId ?? '').toLowerCase().contains(query.toLowerCase())
          ) {
            setState(() {
              medcoPtientListaftersearch.add(medcoPtientListaftersearchTemp[i]);
              int i1 = medcoPtientListaftersearch.length;
              int i2 = medcoPtientListaftersearch.length;

            });
          }

        }else{


          if ((getdetails.patientName ?? '').toLowerCase().contains(query.toLowerCase()) ||
              (getdetails.caseId ?? '').toLowerCase().contains(query.toLowerCase()) ||
              (getdetails.patientId ?? '').toLowerCase().contains(query.toLowerCase())

          ) {
            setState(() {
              medcoPtientListaftersearch.add(medcoPtientListaftersearchTemp[i]);
              int i1 = medcoPtientListaftersearch.length;
              int i2 = medcoPtientListaftersearch.length;

            });
          }

        }










      }
    } else {
      for (int i = 0; i < medcoPtientListaftersearchTemp.length; i++) {
        setState(() {
          medcoPtientListaftersearch.add(medcoPtientListaftersearchTemp[i]);
        });
      }
    }
  }



  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);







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
        child: Scrollbar(
          child: Form(
            child: ListView(children: <Widget>[


              // For Search
              Container(
                padding:  EdgeInsets.symmetric(horizontal:  MediaQuery.of(context).size.height * 0.007, vertical: 0.0),
                child: Card(
                  child: Container(
                    child: TextFormField(
                      autofocus: false,
                      controller: searchEditTextController,
                      inputFormatters:[LengthLimitingTextInputFormatter(50),
                        FilteringTextInputFormatter.allow(RegExp('[a-z A-Z0-9]'))],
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
                          borderRadius: BorderRadius.all(Radius.circular(MediaQuery.of(context).size.height * 0.007)),
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(MediaQuery.of(context).size.height * 0.007)),
                            borderSide: BorderSide(color: Colors.grey)),
                        contentPadding: EdgeInsets.symmetric(
                            horizontal:  MediaQuery.of(context).size.height * 0.022, vertical:  MediaQuery.of(context).size.height * 0.016),
                        hintText: "Search by patient name",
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
                          itemCount: medcoPtientListaftersearch.length,
                          itemBuilder: (BuildContext context, int index) {
                            MedcoPatientDetailsList getdetails = medcoPtientListaftersearch[index];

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
                                  DoAPICallForOnBedPatientDetails(medcoPtientListaftersearch[index].patientId ?? '');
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
                                                        .cardNo!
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

                                          /*Expanded(
                                                  // flex: 3,
                                                  child:*/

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

                                                  Visibility(
                                                    visible: widget.statuscodeval == "CD15667"
                                                        ? false
                                                        : true,
                                                    child:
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
                                                  ),


                                                      Visibility(
                                                        visible: widget.statuscodeval == "CD15667"
                                                            ? true
                                                            : false,
                                                        child:
                                                        Expanded(
                                                          flex: 1,
                                                          child: Container(
                                                              child: Text(
                                                                  "Patient Id",
                                                                  style: TextStyle(
                                                                      color:
                                                                      Colors.black,
                                                                      fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                        ),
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


                                                  Visibility(
                                                    visible: widget.statuscodeval == "CD15667"
                                                        ? false
                                                        : true,
                                                    child:
                                                      Expanded(
                                                        flex: 1,
                                                        child: Container(
                                                            child: Text(
                                                                getdetails.caseId !=
                                                                    null
                                                                    ? ":  ${getdetails.caseId}"
                                                                    : ": NA",
                                                                style: TextStyle(
                                                                    color:
                                                                    Colors.black54,
                                                                    fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                      ),
                                                  ),

                                                      Visibility(
                                                        visible: widget.statuscodeval == "CD15667"
                                                            ? true
                                                            : false,
                                                        child:
                                                        Expanded(
                                                          flex: 1,
                                                          child: Container(
                                                              child: Text(
                                                                  getdetails.patientId !=
                                                                      null
                                                                      ? ":  ${getdetails.patientId}"
                                                                      : ": NA",
                                                                  style: TextStyle(
                                                                      color:
                                                                      Colors.black54,
                                                                      fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                        ),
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

















        Visibility(
            visible:
            widget.patientidval == "" || widget.patientidval == null ? true : false,
            child:
              Visibility(
                visible:
                medcoPtientListaftersearch.length > 0 ? true : false,
                child:

                Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[

                      Container(
                        width: MediaQuery.of(context).size.height * 0.240,
                        height:MediaQuery.of(context).size.height * 0.070,
                        margin: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.020,
                            right: MediaQuery.of(context).size.height * 0.00,
                            bottom: MediaQuery.of(context).size.height * 0.003,
                            top: MediaQuery.of(context).size.height * 0.003),
                        decoration: BoxDecoration(
                            borderRadius:
                            BorderRadius.circular(MediaQuery.of(context).size.height * 0.015),
                            gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                stops: [0.5, 0.9],
                                colors: [
                                  Color(0xff025877),
                                  Color(0xff025877),
                                ])),
                        alignment: Alignment.center,
                        // child: FlatButton(
                        //   onPressed: () async {
                        //
                        //     // DoAPICall();
                        //
                        //     loadmoreval = loadmoreval + 1 ;
                        //
                        //     DoAPICallForFullOnBedPatientDetailsList();
                        //
                        //
                        //     progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                        //
                        //
                        //
                        //   },
                        //   child: Text("Load More",
                        //       textAlign: TextAlign.center,
                        //       style: TextStyle(
                        //           color: Colors.white,
                        //           fontSize: MediaQuery.of(context).size.height * 0.026)),
                        // ),
                        child: TextButton(
                          onPressed: () async {
                            // DoAPICall();

                            loadmoreval = loadmoreval + 1;

                            DoAPICallForFullOnBedPatientDetailsList();

                            progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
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


                    ]
                ),
              ),
        ),

















            ]),
          ),
        ),
      ),
    );
  }












  void DoAPICallForFullOnBedPatientDetailsList() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {

        var user = await apiService.getMedcoPatientVistList("$loadmoreval", widget.hospitalidsend, widget.statuscodeval, widget.patientidval);

        try {
          if (user.getmedcopatientdetaillist.isEmpty) {
            setState(() {

              getmedcopatientdetaillistwithoutstas = user.getmedcopatientdetaillist;

              //for search
              for (int i = 0; i < getmedcopatientdetaillistwithoutstas.length; i++) {
                setState(() {
                  medcoPtientListaftersearch.add(getmedcopatientdetaillistwithoutstas[i]);
                  medcoPtientListaftersearchTemp.add(getmedcopatientdetaillistwithoutstas[i]);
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
              medcoPtientListaftersearchTemp.add(getmedcopatientdetaillistwithoutstas[i]);
            });
          }

        });
        progressDialog?.dismiss();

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








  void DoAPICallForOnBedPatientDetails(String patiemtIdNo) {

    print(onBedPatientvisitdetails.length);
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = patiemtIdNo;

        if (patiemtIdNo == "" || patiemtIdNo == null) {
          progressDialog?.dismiss();
          final snackBar =
          SnackBar(content: Text("No Response For this Case "));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else {
          if (patiemtIdNo != null) {
            var user = await apiService.getMedcoPatientVistDetails(widget.statuscodeval, patiemtIdNo);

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


            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (BuildContext context) {
                  return MedicoPatientVisitScreen3rd(user.getonbedpatientvisitdetails, widget.hospitalidsend, widget.statuscodeval, widget.statustextval);
                },
              ),
            );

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



}
