
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysr_mithra/models/getspecialitiesbasedonHId.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';


class CustomHospitalsSpecialitiesListAlert {

  ConnectivityService connectivityservice = new ConnectivityService();
  APIService apiService = new APIService();
  CustomAlert customalert = new CustomAlert();
  ExceptionHandle excep = new ExceptionHandle();

  List<GetSpecialitiesBasedonHId> getspecialitiesmainbasedonhid = [];
  GetSpecialitiesBasedonHId? getspecialitiesbasedonhid;
  String ErrorMessage = '';

  showSpecialities(context, String hospitalid) async {
    await Future.delayed(Duration(microseconds: 1));

    showDialog(
        // barrierDismissible: false,
        context: context,
        builder: (BuildContext context) {
          return FutureBuilder<dynamic>(
              future: apiService.getSpecialitylistbasedonHId(hospitalid),
              builder: (context, snapshot) {
                if (snapshot.hasData) {

                  try {
                    if (snapshot.data.getspecialitiesbasedonhid.isEmpty) {
                      getspecialitiesmainbasedonhid = snapshot.data.getspecialitiesbasedonhid;
                      for (int i = 0; i < snapshot.data.getspecialitiesbasedonhid.length; i++) {
                        getspecialitiesbasedonhid = getspecialitiesmainbasedonhid[i];
                      }

                    }
                  }
                  catch(_) {
                    excep = snapshot.data;

                    if( excep.message != null){
                      ErrorMessage =  excep.message!;
                      Fluttertoast.showToast(msg: ErrorMessage, toastLength: Toast.LENGTH_LONG);
                      /* final snackBar = SnackBar(content: Text(excep.message));
                  scaffoldKey.currentState.showSnackBar(snackBar);*/
                      return Container();
                    } else {
                      customalert.showError(context);
                      return Container();
                    }
                  }

                  getspecialitiesmainbasedonhid = snapshot.data.getspecialitiesbasedonhid;
                  if(getspecialitiesmainbasedonhid.isEmpty){
                    Fluttertoast.showToast(msg: "No Specialities For this Hospital", toastLength: Toast.LENGTH_SHORT);
                    Navigator.of(context, rootNavigator: true).pop();
                    return Container();
                  }else{
                    for (int i = 0; i < snapshot.data.getspecialitiesbasedonhid.length; i++) {
                      getspecialitiesbasedonhid = getspecialitiesmainbasedonhid[i];
                    }
                  }




                  return AlertDialog(
                    actions: <Widget>[
                      Container(
                        alignment: Alignment.center,
                        child: Container(
                          margin:  EdgeInsets.all(MediaQuery.of(context).size.height * 0.010),
                          padding:  EdgeInsets.all(MediaQuery.of(context).size.height * 0.012),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.025),
                            color: Colors.black12,
                          ),
                          child: Column(
                            // mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              // SizedBox(height: 10.0),
                              Icon(
                                Icons.info_outline,
                                color: Colors.green,
                                size: MediaQuery.of(context).size.height * 0.065,
                              ),
                              // const SizedBox(height: 5.0),
                              Text(
                                "Specialities Available",
                                style: TextStyle(
                                    fontSize: MediaQuery.of(context).size.height * 0.030, color: Colors.black, fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center,
                              ),
                              Divider(
                                color: Colors.blue,
                                height:  MediaQuery.of(context).size.height * 0.007,
                              ),
                               SizedBox(height: MediaQuery.of(context).size.height * 0.012),

                              Container(
                                height: MediaQuery.of(context).size.height * 0.340,
                                child: SingleChildScrollView(
                                  child: Text(
                                    // getspecialitiesbasedonhid.specialityName != null
                                    //     ? getspecialitiesbasedonhid.specialityName
                                    //     : "No Specialities List Found",
                                      getspecialitiesbasedonhid?.specialityName ?? '',
                                    style: TextStyle(
                                        color: Colors.black, fontSize: MediaQuery.of(context).size.height * 0.026),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),

                              SizedBox(height: MediaQuery.of(context).size.height * 0.012),
                              Container(
                                // height: 200,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                    gradient: LinearGradient(
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                        stops: [0.5, 0.9],
                                        colors: [
                                          Colors.black45,
                                          Colors.black45
                                        ])),
                                // child: FlatButton(
                                //     padding: const EdgeInsets.all(5.0),
                                //     child: Text("OK",
                                //         style: TextStyle(
                                //             color: Colors.white, fontSize: MediaQuery.of(context).size.height * 0.026)),
                                //     onPressed: () async => {
                                //           Navigator.of(context, rootNavigator: true).pop('dialog'),
                                //         }),
                                  child : TextButton(
                                    onPressed: () async {
                                      Navigator.of(context, rootNavigator: true).pop('dialog');
                                    },
                                    style: TextButton.styleFrom(
                                      padding: const EdgeInsets.all(5.0),
                                      // No backgroundColor or shape needed
                                    ),
                                    child: Text(
                                      "OK",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: MediaQuery.of(context).size.height * 0.026,
                                      ),
                                    ),
                                  )

                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  );
                }

                else if (snapshot.hasError) {
                  customalert.showError(context);
                  return Container();
                }

                return Center(child: CircularProgressIndicator());
              });
        });
  }
}
