import 'package:flutter/services.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';
import 'package:ysr_mithra/models/getcasefinallist.dart';
import 'package:ysr_mithra/models/referredcaselist.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';

class ReferredCaseListScreen extends StatefulWidget {
  @override
  _ReferredCaseListScreenState createState() => _ReferredCaseListScreenState();
}

class _ReferredCaseListScreenState extends State<ReferredCaseListScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  APIService apiService = new APIService();
  ConnectivityService connectivityservice = new ConnectivityService();
  TextEditingController CaseNumberEditTextController = TextEditingController();
  ExceptionHandle excep = ExceptionHandle();
  CustomAlert customalert = new CustomAlert();
  String? ErrorMessage;
  ReferredCaseListMain? getreferredcases;
  List<ReferredCaseList>? getreferredcaseslist ;

  List<ReferredCaseList> getreferredcaseslisttemp = [];

  ProgressDialog? progressDialog;
  int loadmoreval = 0;

  @override
  void initState() {
    super.initState();
    DoAPICallForLoadMoreForfirst();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    // FocusScope.of(context).requestFocus(new FocusNode());
    progressDialog = ProgressDialog(context: context, barrierDismissible: false);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("Referred Cases"), centerTitle: true,
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
          ]),
      body:  getreferredcaseslist == null ? Container() :














      Material(
          child:







            /*
          FutureBuilder<dynamic>(
            future: apiService.getReferralCaseList("0"),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                try {
                  if (snapshot.data.getreferredcaselist.isEmpty) {
                    getreferredcases = snapshot.data;
                    getreferredcaseslist = getreferredcases.getreferredcaselist;
                  }
                } catch (_) {
                  excep = snapshot.data;

                  if (excep.message != null) {
                    ErrorMessage = excep.message;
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

                getreferredcases = snapshot.data;
                getreferredcaseslist = getreferredcases.getreferredcaselist;

                */











                 Container(
                  color: Colors.white,
                  child: ListView(
                    children: <Widget>[


                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: MediaQuery.of(context).size.height * 0.007,
                            vertical: MediaQuery.of(context).size.height * 0.004),
                        color: Colors.white,
                        child: Card(
                          elevation: 0.0,
                          color: Colors.blue[100],
                          child: Container(
                            child: Column(
                              children: <Widget>[


                                ListView.builder(

                                    physics: ScrollPhysics(),
                                    // physics: const AlwaysScrollableScrollPhysics(),
                                     shrinkWrap: true,
                                     itemCount: (getreferredcaseslist ?? []).length,
                                     itemBuilder: (BuildContext context, int index) {

                                      ReferredCaseList getdetails = getreferredcaseslist![index];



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
                                                            getdetails.uhidNo !=
                                                                null
                                                                ? getdetails
                                                                .uhidNo!
                                                                : 'UHID Number',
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
                                                                        "Patient Name",
                                                                        style: TextStyle(
                                                                            color:
                                                                            Colors.black,
                                                                            fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                              ),
                                                              Expanded(
                                                                flex: 1,
                                                                child: Container(
                                                                    child: Text(
                                                                        "Patient ID",
                                                                        style: TextStyle(
                                                                            color:
                                                                            Colors.black,
                                                                            fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                              ),
                                                              Expanded(
                                                                flex: 1,
                                                                child: Container(
                                                                    child: Text(
                                                                        "Case Status",
                                                                        style: TextStyle(
                                                                            color:
                                                                            Colors.black,
                                                                            fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                              ),
                                                              Expanded(
                                                                flex: 1,
                                                                child: Container(
                                                                    child: Text(
                                                                        "Referred Date",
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
                                                                        getdetails.patientId !=
                                                                            null
                                                                            ? ":  ${getdetails.patientId}"
                                                                            : ": Patient Id",
                                                                        overflow: TextOverflow.ellipsis,
                                                                        style: TextStyle(
                                                                            color:
                                                                            Colors.black54,
                                                                            fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                              ),
                                                              Expanded(
                                                                flex: 1,
                                                                child: Container(
                                                                    child: Text(
                                                                        getdetails.caseStatus !=
                                                                            null
                                                                            ? ":  ${getdetails.caseStatus}"
                                                                            : ": Status",
                                                                        overflow: TextOverflow.ellipsis,
                                                                        style: TextStyle(
                                                                            color:
                                                                            Colors.black54,
                                                                            fontSize: MediaQuery.of(context).size.height * 0.022))),
                                                              ),
                                                              Expanded(
                                                                flex: 1,
                                                                child: Container(
                                                                    child: Text(
                                                                        getdetails.referredDate !=
                                                                            null
                                                                            ? ":  ${getdetails.referredDate}"
                                                                            : ": Reference Date",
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
                        getreferredcaseslist!.length > 0 ? true : false,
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
                                //
                                //     loadmoreval = loadmoreval + 1 ;
                                //      DoAPICallForLoadMore();
                                //
                                //
                                //   },
                                //   child: Text("Load More",
                                //       textAlign: TextAlign.center,
                                //       style: TextStyle(
                                //           color: Colors.white,
                                //           fontSize: MediaQuery.of(context).size.height * 0.026)),
                                // ),
                                child : TextButton(
                                  onPressed: () async {
                                    loadmoreval = loadmoreval + 1;
                                    DoAPICallForLoadMore();
                                  },
                                  child: Text(
                                    "Load More",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: MediaQuery.of(context).size.height * 0.026,
                                    ),
                                  ),
                                )

                              ),


                            ]
                        ),
                      ),














                    ],
                  ),
                ),





            /*  } else if (snapshot.hasError) {
                customalert.showError(context);
                return Container();
              }
              return Center(child: CircularProgressIndicator());
            },
          )*/






      ),
    );
  }























  void DoAPICallForLoadMore() {

    connectivityservice.checkconnectivity().then((intenet) async {

      if (intenet != null && intenet) {

        progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");

          var user = await apiService.getReferralCaseList("$loadmoreval");


          try {
            if (user.getreferredcaselist.isEmpty) {
              setState(() {
                getreferredcaseslisttemp = user.getreferredcaselist;
                for (int i = 0; i < getreferredcaseslisttemp.length; i++) {
                  if(getreferredcaseslist != null){
                    getreferredcaseslist!.add(getreferredcaseslisttemp[i]);
                  }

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
              final snackBar = SnackBar(content: Text(errormessage),   backgroundColor: Colors.deepOrange);
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }

          setState(() {
            getreferredcaseslisttemp = user.getreferredcaselist;
            for (int i = 0; i < getreferredcaseslisttemp.length; i++) {
              if(getreferredcaseslist != null) {
                getreferredcaseslist!.add(getreferredcaseslisttemp[i]);
              }

            }

          });

          progressDialog?.dismiss();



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
















  void DoAPICallForLoadMoreForfirst() {
    connectivityservice.checkconnectivity().then((intenet) async {

      if (intenet != null && intenet) {

        progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");

        var user = await apiService.getReferralCaseList("$loadmoreval");

        try {
          if (user.getreferredcaselist.isEmpty) {
            setState(() {
              getreferredcaseslist = user.getreferredcaselist;

            /*  for (int i = 0; i < getreferredcaseslisttemp.length; i++) {
                getreferredcaseslist.add(getreferredcaseslisttemp[i]);
              }*/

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
            final snackBar = SnackBar(content: Text(errormessage),   backgroundColor: Colors.deepOrange);
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }

        setState(() {
          getreferredcaseslist = user.getreferredcaselist;

          /*for (int i = 0; i < getreferredcaseslisttemp.length; i++) {
            getreferredcaseslist.add(getreferredcaseslisttemp[i]);
          }*/

        });

        progressDialog?.dismiss();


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
