import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysr_mithra/models/getcardfinallist.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';

class CardSearchScreen extends StatefulWidget {
  @override
  _CardSearchScreenState createState() => _CardSearchScreenState();
}

class _CardSearchScreenState extends State<CardSearchScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  APIService apiService = new APIService();
  ConnectivityService connectivityservice = new ConnectivityService();
  TextEditingController CardNumberEditTextController = TextEditingController();
  List<GetCardFinalList> displaycardfinallistmain = [];

  GetCardFinalList discardplayfinallist = new GetCardFinalList();
  ExceptionHandle excep = ExceptionHandle();

  List CardTypeList = [
    "Dr NTR Vaidya Seva Health Card No",
    "UHID Search Using Aadhar No",
    "Amaravathi health card No",
    "Aarogya Raksha Health card no",
    "Employee Health Card No",
    "Pensioner Health Card No",
    "Journalist Health Card No",
  ];
  String? mycardtype;
  ProgressDialog? progressDialog;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    // FocusScope.of(context).requestFocus(new FocusNode());
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
          title: Text("Card Search"),
          centerTitle: true,
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
          ]),
      body: Column(
        children: <Widget>[
          Container(
            height: SizeConfig.blockSizeVertical * 24,
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage("assets/banner_dropdown.png"),
                    fit: BoxFit.cover)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Expanded(
                  flex: 3,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      SizedBox(height: SizeConfig.blockSizeVertical * 2),
                      Expanded(
                        flex: 1,
                        child: Container(
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.065,
                              right: MediaQuery.of(context).size.height * 0.065,
                              top: MediaQuery.of(context).size.height * 0.005,
                              bottom:
                              MediaQuery.of(context).size.height * 0.010),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(spreadRadius: 1),
                              ],
                            ),
                            padding: EdgeInsets.only(
                                left:
                                MediaQuery.of(context).size.height * 0.015,
                                right:
                                MediaQuery.of(context).size.height * 0.015,
                                top:
                                MediaQuery.of(context).size.height * 0.005),
                            // color: Colors.white,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Expanded(
                                  child: DropdownButtonHideUnderline(
                                    child: ButtonTheme(
                                      alignedDropdown: true,
                                      child: DropdownButton<String>(
                                        isExpanded: true,
                                        value: mycardtype,
                                        iconSize:
                                        MediaQuery.of(context).size.height *
                                            0.045,
                                        icon: (null),
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.022,
                                        ),
                                        hint: Text(
                                          'Select Card Type',
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        onChanged: (String? newValue) {
                                          setState(() {
                                            CardNumberEditTextController
                                                .clear();
                                            displaycardfinallistmain.clear();
                                            mycardtype = newValue;
                                            print(mycardtype);
                                          });
                                        },
                                        items: CardTypeList.map((item) {
                                          return new DropdownMenuItem(
                                            child: new Text(
                                              item,
                                              overflow:
                                              TextOverflow.ellipsis,
                                            ),
                                            value: item.toString(),
                                          );
                                        }).toList() ??
                                            [],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.065,
                              right: MediaQuery.of(context).size.height * 0.065,
                              top: MediaQuery.of(context).size.height * 0.005,
                              bottom:
                              MediaQuery.of(context).size.height * 0.010),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(spreadRadius: 1),
                              ],
                            ),
                            padding: EdgeInsets.only(
                                left:
                                MediaQuery.of(context).size.height * 0.015,
                                right:
                                MediaQuery.of(context).size.height * 0.015,
                                top:
                                MediaQuery.of(context).size.height * 0.005),
                            // color: Colors.white,
                            child: new TextFormField(
                              autofocus: true,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(15),
                                FilteringTextInputFormatter.allow(
                                    RegExp('[a-zA-Z0-9]'))
                              ],
                              textCapitalization: TextCapitalization.characters,
                              controller: CardNumberEditTextController,
                              style: TextStyle(color: Colors.black54),
                              keyboardType: TextInputType.text,
                              /* onSaved: (input) => loginRequestModel.password =
                                base64.encode(utf8.encode(input)),*/
                              validator: (input) => (input?.length ?? 0) <
                                      3 //input.length < 3
                                  ? "Card Number should be more than 3 characters"
                                  : null,
                              // validator: (input) {
                              //   if (input == null || input.trim().length < 3) {
                              //     return "Card Number should be more than 3 characters";
                              //   }
                              //   return null;
                              // },
                              // obscureText: hidePassword,
                              decoration: new InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                hintText: "Enter Card Number",
                                hintStyle: TextStyle(color: Colors.black45),
                                /*focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5.0),
                              ),*/
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.135,
                              right: MediaQuery.of(context).size.height * 0.135,
                              top: MediaQuery.of(context).size.height * 0.005,
                              bottom:
                              MediaQuery.of(context).size.height * 0.010),
                          child: Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                gradient: LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    stops: [
                                      0.5,
                                      0.9
                                    ],
                                    colors: [
                                      Colors.blue[900]!,
                                      Colors.blue[300]!
                                    ])),
                            // child: FlatButton(
                            //   /* padding: EdgeInsets.symmetric(
                            //       vertical: 12, horizontal: 80),*/
                            //   onPressed: () {
                            //     DoAPICall();
                            //     progressDialog?.showMaterial(
                            //     //     title: "Loading Data",
                            //     //     message: "Please wait");
                            //   },
                            //   child: Text(
                            //     "GET STATUS",
                            //     style: TextStyle(color: Colors.white),
                            //     overflow: TextOverflow.ellipsis,
                            //   ),
                            //   shape: StadiumBorder(),
                            // ),
                            child: TextButton(
                              onPressed: () async {
                                progressDialog?.showMaterial(
                                    title: "Loading Data",
                                    message: "Please wait");
                                // await Future.delayed(
                                //     Duration(milliseconds: 1000));
                                // progressDialog?.dismiss();
                                DoAPICall();
                              },
                              style: TextButton.styleFrom(
                                shape: StadiumBorder(),
                                // padding: EdgeInsets.symmetric(vertical: 12, horizontal: 80), // Optional
                              ),
                              child: Text(
                                "GET STATUS",
                                style: TextStyle(color: Colors.white),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: SizeConfig.blockSizeVertical * 1,
                ),
              ],
            ),
          ),
          displaycardfinallistmain.isEmpty || displaycardfinallistmain == null
              ? Container()
              :

          // Center(child: Text(displaycardfinallistmain.length.toString())),

          Expanded(
            child: ListView.builder(
              physics: ScrollPhysics(),
              // physics: const AlwaysScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: displaycardfinallistmain.length,
              itemBuilder: (BuildContext context, int index) {
                discardplayfinallist = displaycardfinallistmain[index];

                return Container(
                  padding: EdgeInsets.symmetric(
                      horizontal:
                      MediaQuery.of(context).size.height * 0.006,
                      vertical: 0.0),
                  color: Colors.white,
                  child: Card(
                    color: Colors.blueGrey[50],
                    child: Container(
                      height: mycardtype ==
                          "Aarogya Raksha Health card no" ||
                          mycardtype == "Amaravathi health card No" ||
                          mycardtype ==
                              "Dr NTR Vaidya Seva Health Card No" ||
                          mycardtype == "UHID Search Using Aadhar No"
                          ? SizeConfig.blockSizeVertical * 19
                          : SizeConfig.blockSizeVertical * 24,

                      // height:  MediaQuery.of(context).size.height * 0.240,
                      padding: EdgeInsets.symmetric(
                          horizontal:
                          MediaQuery.of(context).size.height * 0.006,
                          vertical:
                          MediaQuery.of(context).size.height * 0.006),
                      child: Container(
                        // flex: 3,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: <Widget>[
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      "Name : ",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.022,
                                          color: Colors.black87),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Expanded(
                                    flex: 7,
                                    child: Text(
                                      // discardplayfinallist.name != null
                                      //     ? discardplayfinallist.name
                                      //     : "Name",
                                      discardplayfinallist.name ?? "Name",
                                      style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.022),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Visibility(
                                    visible: mycardtype ==
                                        "Aarogya Raksha Health card no" ||
                                        mycardtype ==
                                            "Amaravathi health card No" ||
                                        mycardtype ==
                                            "Dr NTR Vaidya Seva Health Card No" ||
                                        mycardtype ==
                                            "UHID Search Using Aadhar No"
                                        ? false
                                        : true,
                                    child: Expanded(
                                      flex: 3,
                                      child: Text(
                                        "Status : ",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize:
                                            MediaQuery.of(context)
                                                .size
                                                .height *
                                                0.022,
                                            color: Colors.black87),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                  Visibility(
                                    visible: mycardtype ==
                                        "Aarogya Raksha Health card no" ||
                                        mycardtype ==
                                            "Amaravathi health card No" ||
                                        mycardtype ==
                                            "Dr NTR Vaidya Seva Health Card No" ||
                                        mycardtype ==
                                            "UHID Search Using Aadhar No"
                                        ? false
                                        : true,
                                    child: Expanded(
                                      flex: 4,
                                      child: Text(
                                        // discardplayfinallist.status !=
                                        //         null
                                        //     ? discardplayfinallist.status
                                        //     : "Status",
                                        discardplayfinallist.status ??
                                            "Status",
                                        style: TextStyle(
                                            color: Colors.black54,
                                            fontSize:
                                            MediaQuery.of(context)
                                                .size
                                                .height *
                                                0.022),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      "Card Number : ",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.022,
                                          color: Colors.black87),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Expanded(
                                    flex: 4,
                                    child: Text(
                                      // discardplayfinallist.cardNumber !=
                                      //         null
                                      //     ? discardplayfinallist
                                      //         .cardNumber
                                      //     : "Card Number",
                                      discardplayfinallist.cardNumber ??
                                          "Card Number",
                                      style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.022),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Row(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                        MainAxisAlignment.start,
                                        children: <Widget>[
                                          Text(
                                            "Relation : ",
                                            style: TextStyle(
                                                fontWeight:
                                                FontWeight.bold,
                                                fontSize:
                                                MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                    0.022,
                                                color: Colors.black87),
                                            overflow:
                                            TextOverflow.ellipsis,
                                          ),
                                          Text(
                                            // discardplayfinallist
                                            //             .relation !=
                                            //         null
                                            //     ? discardplayfinallist
                                            //         .relation
                                            //     : "Relation",
                                            discardplayfinallist
                                                .relation ??
                                                "Relation",
                                            style: TextStyle(
                                                color: Colors.black54,
                                                fontSize:
                                                MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                    0.022),
                                            overflow:
                                            TextOverflow.ellipsis,
                                          ),
                                        ]),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  color: Colors.white,
                                  width:
                                  MediaQuery.of(context).size.height *
                                      0.130,
                                  height:
                                  MediaQuery.of(context).size.height *
                                      0.170,
                                  child: discardplayfinallist.photoFlag ==
                                      "Y" &&
                                      discardplayfinallist.photo !=
                                          null
                                      ? Image.memory(base64.decode(
                                      discardplayfinallist.photo!))
                                      : Image.asset(
                                    'assets/dark_placeholder.jpg',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void DoAPICall() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = mycardtype ?? '';
        String s2 = CardNumberEditTextController.text;
        print("mycardtype: $mycardtype");
        if (mycardtype == null) {
          progressDialog?.dismiss();
          final snackBar = SnackBar(content: Text("Please Select Card Type"));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else if (CardNumberEditTextController.text == "") {
          progressDialog?.dismiss();
          final snackBar = SnackBar(content: Text("Please Enter Card Number "));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else {
          setState(() {
            displaycardfinallistmain.clear();
          });

          if (mycardtype != null &&
              mycardtype == "Amaravathi health card No" &&
              CardNumberEditTextController.text != null) {
            var user = await apiService
                .getamaravathidetails(CardNumberEditTextController.text);

            try {
              if (user.getdisplaycardfinallist.isEmpty) {
                setState(() {
                  displaycardfinallistmain = user.getdisplaycardfinallist;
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
              displaycardfinallistmain = user.getdisplaycardfinallist;
            });
            progressDialog?.dismiss();

            /* Fluttertoast.showToast(
              msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/
          } else if (mycardtype != null &&
              mycardtype == "Dr NTR Vaidya Seva Health Card No" &&
              CardNumberEditTextController.text != null) {
            var user = await apiService
                .getUHIDdetails(CardNumberEditTextController.text);

            try {
              if (user.getdisplaycardfinallist.isEmpty) {
                setState(() {
                  displaycardfinallistmain = user.getdisplaycardfinallist;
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
              displaycardfinallistmain = user.getdisplaycardfinallist;
            });
            progressDialog?.dismiss();

            /*Fluttertoast.showToast(
              msg: "Dr NTR Vaidya Seva Health Card No Card List", toastLength: Toast.LENGTH_SHORT);*/
          } else if (mycardtype != null &&
              mycardtype == "UHID Search Using Aadhar No" &&
              CardNumberEditTextController.text != null) {
            var bytes1 = utf8.encode(CardNumberEditTextController.text +
                "760535773709671457294710381147965833"); // data being hashed
            var encryptedhassingvalue =
            sha256.convert(bytes1); // Hashing Process
            var encryptedhassingvaluestring = sha256.convert(bytes1).toString();

            var user =
            await apiService.getAadhardetails(encryptedhassingvaluestring);

            try {
              if (user.getdisplaycardfinallist.isEmpty) {
                setState(() {
                  displaycardfinallistmain = user.getdisplaycardfinallist;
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
              displaycardfinallistmain = user.getdisplaycardfinallist;
            });
            progressDialog?.dismiss();

            /* Fluttertoast.showToast(
              msg: "Aadhar Card List", toastLength: Toast.LENGTH_SHORT);*/
          } else if (mycardtype != null &&
              mycardtype == "Employee Health Card No" &&
              CardNumberEditTextController.text != null) {
            var user = await apiService
                .getemployeedetails(CardNumberEditTextController.text);

            try {
              if (user.getdisplaycardfinallist.isEmpty) {
                setState(() {
                  displaycardfinallistmain = user.getdisplaycardfinallist;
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
              displaycardfinallistmain = user.getdisplaycardfinallist;
            });
            progressDialog?.dismiss();

            /* Fluttertoast.showToast(
              msg: "Employee Card List", toastLength: Toast.LENGTH_SHORT);*/
          } else if (mycardtype != null &&
              mycardtype == "Pensioner Health Card No" &&
              CardNumberEditTextController.text != null) {
            var user = await apiService
                .getpensionerdetails(CardNumberEditTextController.text);

            try {
              if (user.getdisplaycardfinallist.isEmpty) {
                setState(() {
                  displaycardfinallistmain = user.getdisplaycardfinallist;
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
              displaycardfinallistmain = user.getdisplaycardfinallist;
            });
            progressDialog?.dismiss();

            /*  Fluttertoast.showToast(
              msg: "Pensioner Card List", toastLength: Toast.LENGTH_SHORT);*/
          } else if (mycardtype != null &&
              mycardtype == "Journalist Health Card No" &&
              CardNumberEditTextController.text != null) {
            var user = await apiService
                .getjournalistdetails(CardNumberEditTextController.text);

            try {
              if (user.getdisplaycardfinallist.isEmpty) {
                setState(() {
                  displaycardfinallistmain = user.getdisplaycardfinallist;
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
              displaycardfinallistmain = user.getdisplaycardfinallist;
            });
            progressDialog?.dismiss();

            /* Fluttertoast.showToast(
              msg: "Journalist Card List", toastLength: Toast.LENGTH_SHORT);*/
          } else if (mycardtype != null &&
              mycardtype == "Aarogya Raksha Health card no" &&
              CardNumberEditTextController.text != null) {
            var user = await apiService
                .getaarogyarakshadetails(CardNumberEditTextController.text);

            try {
              if (user.getdisplaycardfinallist.isEmpty) {
                setState(() {
                  displaycardfinallistmain = user.getdisplaycardfinallist;
                  displaycardfinallistmain = user.getdisplaycardfinallist;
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
              displaycardfinallistmain = user.getdisplaycardfinallist;
            });
            progressDialog?.dismiss();

            /*  Fluttertoast.showToast(
              msg: "Aaogya Raksha Card List", toastLength: Toast.LENGTH_SHORT);*/
          } else {
            progressDialog?.dismiss();
            Fluttertoast.showToast(
                msg: "Please enter vaild details",
                toastLength: Toast.LENGTH_SHORT);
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
