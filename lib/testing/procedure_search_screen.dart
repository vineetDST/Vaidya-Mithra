




import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysr_mithra/MyWidgets/MyCheckBox.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';

class ProcedureSearchScreenTest extends StatefulWidget {
  int selectedIndex = 0;

  @override
  _ProcedureSearchScreenState createState() => _ProcedureSearchScreenState();
}

class _ProcedureSearchScreenState extends State<ProcedureSearchScreenTest> {
  int _selectedIndex = 0;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();

  ConnectivityService connectivityservice = new ConnectivityService();
  APIService apiService = new APIService();
  ExceptionHandle? excep ;


  String? ErrorMessage;
  List FamilyTypeList = ["Category", "Sub - Category"];
  String? Relationshipselectedvalue;
  bool ipboolval = false;
  bool shorttermboolval = false;
  bool daycareboolval = false;
  int _1questionvalue = -1;
  String _1questionvaluesend = '';



  @override
  void initState() {
    super.initState();
  }


  void _handle1questionchanges(int? value) {
    setState(() {
      _1questionvalue = value ?? -1;

      switch (_1questionvalue) {
        case 5:
          _1questionvaluesend = "Y";
/*          Fluttertoast.showToast(
              msg: 'Correct !', toastLength: Toast.LENGTH_SHORT);*/
          break;
        case 0:
          _1questionvaluesend = "N";
/*         Fluttertoast.showToast(
              msg: 'Try again !', toastLength: Toast.LENGTH_SHORT);*/
          break;
      }
    });
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("Procedure Search"), centerTitle: true,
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
      body: Dialog(
        // backgroundColor : Colors.black12,
        insetPadding: EdgeInsets.all(MediaQuery.of(context).size.height * 0.010),
        child:


        Scrollbar(
          child:
          SingleChildScrollView(
            // physics: ScrollPhysics(),
            physics: const PageScrollPhysics(parent: ClampingScrollPhysics()),
            child:

            Container(
              // height:MediaQuery.of(context).size.height * 0.090 ,
              width: double.infinity,
              alignment: Alignment.center,
              margin: EdgeInsets.only(
                left: MediaQuery.of(context).size.height * 0.0,
                top: MediaQuery.of(context).size.height * 0.00,
                bottom: MediaQuery.of(context).size.height * 0.00,
                right: MediaQuery.of(context).size.height * 0.0,
              ),
              padding: EdgeInsets.all(MediaQuery
                  .of(context)
                  .size
                  .height * 0.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.005),
                color: Colors.white,
              ),
              child:


              Column(
                // mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  // SizedBox(height: 10.0),




                  Icon(
                    Icons.filter_alt,
                    color: Colors.green,
                    size: MediaQuery
                        .of(context)
                        .size
                        .height * 0.065,
                  ),
                  // const SizedBox(height: 5.0),
                  Text(
                    "Filters",
                    style: TextStyle(
                        fontSize: MediaQuery
                            .of(context)
                            .size
                            .height * 0.030,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  Divider(
                    color: Colors.blue,
                    height: MediaQuery
                        .of(context)
                        .size
                        .height * 0.007,
                  ),








                  Container(
                    margin: EdgeInsets.all(MediaQuery.of(context).size.height * 0.00),
                    child:
                    Card(
                      elevation: MediaQuery
                          .of(context)
                          .size
                          .height * 0.00,
                      margin: EdgeInsets.all(MediaQuery
                          .of(context)
                          .size
                          .height * 0.00),
                      color: Colors.white,
                      // color: Colors.green[500],
                      // color: Colors.blueGrey[50],
                      // color:    [Colors.green[400], Colors.green[300]],
                      child:
                      Container(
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
                                .height * 0.025),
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
                                        .height * 0.005,
                                    bottom: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.0),
                                width: double.infinity,
                                // height: SizeConfig.blockSizeVertical * 15,
                                /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                                child: Column(
                                    crossAxisAlignment: CrossAxisAlignment
                                        .start,
                                    children: <Widget>[
                                      Container(
                                        padding: EdgeInsets.only(
                                            left: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.00,
                                            right: 0,
                                            top: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.0,
                                            bottom: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.005),
                                        child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment: MainAxisAlignment
                                                .start,
                                            crossAxisAlignment: CrossAxisAlignment
                                                .center,
                                            children: <Widget>[




                                              Expanded(
                                                child:
                                                Column(
                                                    mainAxisAlignment: MainAxisAlignment
                                                        .start,
                                                    crossAxisAlignment: CrossAxisAlignment
                                                        .start,
                                                    children: <Widget>[

                                                      Container(
                                                        padding: EdgeInsets
                                                            .only(
                                                            left: MediaQuery
                                                                .of(context)
                                                                .size
                                                                .height *
                                                                0.025,
                                                            right: MediaQuery
                                                                .of(context)
                                                                .size
                                                                .height *
                                                                0.025,
                                                            top: MediaQuery
                                                                .of(context)
                                                                .size
                                                                .height *
                                                                0.005,
                                                            bottom: MediaQuery
                                                                .of(context)
                                                                .size
                                                                .height *
                                                                0.010),
                                                        height: MediaQuery
                                                            .of(context)
                                                            .size
                                                            .height * 0.080,
                                                        child: Container(
                                                          decoration: BoxDecoration(
                                                            borderRadius: BorderRadius
                                                                .circular(
                                                                MediaQuery
                                                                    .of(
                                                                    context)
                                                                    .size
                                                                    .height *
                                                                    0.012),
                                                            color: Colors
                                                                .white,
                                                            boxShadow: [
                                                              BoxShadow(
                                                                  spreadRadius: 1),
                                                            ],
                                                          ),
                                                          padding: EdgeInsets
                                                              .only(
                                                              left: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              right: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.015,
                                                              top: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00),
                                                          // color: Colors.white,
                                                          child: Row(
                                                            mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                            children: <
                                                                Widget>[
                                                              Expanded(
                                                                child: DropdownButtonHideUnderline(
                                                                  child: ButtonTheme(
                                                                    alignedDropdown: true,
                                                                    child: DropdownButton<
                                                                        String>(
                                                                      isExpanded: true,
                                                                      value: Relationshipselectedvalue,
                                                                      iconSize: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.040,
                                                                      // icon: (null),
                                                                      style: TextStyle(
                                                                        color: Colors
                                                                            .black54,
                                                                        fontSize: MediaQuery
                                                                            .of(
                                                                            context)
                                                                            .size
                                                                            .height *
                                                                            0.022,
                                                                      ),
                                                                      hint: Text(
                                                                        'Category',
                                                                        overflow: TextOverflow
                                                                            .ellipsis,),
                                                                      onChanged: (
                                                                          String? newValue) {
                                                                        setState(() {
                                                                          Relationshipselectedvalue =
                                                                              newValue;
                                                                        });
                                                                      },
                                                                      items: FamilyTypeList
                                                                          ?.map(
                                                                              (
                                                                              item) {
                                                                            return new DropdownMenuItem(
                                                                              child: new Text(
                                                                                item !=
                                                                                    null
                                                                                    ? "${item}"
                                                                                    : "Select A/C Holder",
                                                                                overflow:
                                                                                TextOverflow
                                                                                    .ellipsis,
                                                                              ),
                                                                              value:
                                                                              item
                                                                                  .toString(),
                                                                            );
                                                                          })
                                                                          ?.toList() ??
                                                                          [],
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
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
                                        .height * 0.005,
                                    bottom: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.0),
                                width: double.infinity,
                                // height: SizeConfig.blockSizeVertical * 15,
                                /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                                child: Column(
                                    crossAxisAlignment: CrossAxisAlignment
                                        .start,
                                    children: <Widget>[
                                      Container(
                                        padding: EdgeInsets.only(
                                            left: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.00,
                                            right: 0,
                                            top: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.0,
                                            bottom: MediaQuery
                                                .of(context)
                                                .size
                                                .height * 0.005),
                                        child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment: MainAxisAlignment
                                                .start,
                                            crossAxisAlignment: CrossAxisAlignment
                                                .center,
                                            children: <Widget>[

                                              Expanded(
                                                child:
                                                Column(
                                                    mainAxisAlignment: MainAxisAlignment
                                                        .start,
                                                    crossAxisAlignment: CrossAxisAlignment
                                                        .start,
                                                    children: <Widget>[

                                                      Container(
                                                        padding: EdgeInsets
                                                            .only(
                                                            left: MediaQuery
                                                                .of(context)
                                                                .size
                                                                .height *
                                                                0.025,
                                                            right: MediaQuery
                                                                .of(context)
                                                                .size
                                                                .height *
                                                                0.025,
                                                            top: MediaQuery
                                                                .of(context)
                                                                .size
                                                                .height *
                                                                0.005,
                                                            bottom: MediaQuery
                                                                .of(context)
                                                                .size
                                                                .height *
                                                                0.010),
                                                        height: MediaQuery
                                                            .of(context)
                                                            .size
                                                            .height * 0.080,
                                                        child: Container(
                                                          decoration: BoxDecoration(
                                                            borderRadius: BorderRadius
                                                                .circular(
                                                                MediaQuery
                                                                    .of(
                                                                    context)
                                                                    .size
                                                                    .height *
                                                                    0.012),
                                                            color: Colors
                                                                .white,
                                                            boxShadow: [
                                                              BoxShadow(
                                                                  spreadRadius: 1),
                                                            ],
                                                          ),
                                                          padding: EdgeInsets
                                                              .only(
                                                              left: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              right: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.015,
                                                              top: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00),
                                                          // color: Colors.white,
                                                          child: Row(
                                                            mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                            children: <
                                                                Widget>[
                                                              Expanded(
                                                                child: DropdownButtonHideUnderline(
                                                                  child: ButtonTheme(
                                                                    alignedDropdown: true,
                                                                    child: DropdownButton<
                                                                        String>(
                                                                      isExpanded: true,
                                                                      value: Relationshipselectedvalue,
                                                                      iconSize: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.040,
                                                                      // icon: (null),
                                                                      style: TextStyle(
                                                                        color: Colors
                                                                            .black54,
                                                                        fontSize: MediaQuery
                                                                            .of(
                                                                            context)
                                                                            .size
                                                                            .height *
                                                                            0.022,
                                                                      ),
                                                                      hint: Text(
                                                                        'Sub - Category',
                                                                        overflow: TextOverflow
                                                                            .ellipsis,),
                                                                      onChanged: (
                                                                          String? newValue) {
                                                                        setState(() {
                                                                          Relationshipselectedvalue =
                                                                              newValue;
                                                                        });
                                                                      },
                                                                      items: FamilyTypeList
                                                                          ?.map(
                                                                              (
                                                                              item) {
                                                                            return new DropdownMenuItem(
                                                                              child: new Text(
                                                                                item !=
                                                                                    null
                                                                                    ? "${item}"
                                                                                    : "",
                                                                                overflow:
                                                                                TextOverflow
                                                                                    .ellipsis,
                                                                              ),
                                                                              value:
                                                                              item
                                                                                  .toString(),
                                                                            );
                                                                          })
                                                                          ?.toList() ??
                                                                          [],
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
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






                              //question 1
                              Container(
                                margin: EdgeInsets.all(MediaQuery.of(context).size.height * 0.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Container(
                                        padding: EdgeInsets.only(
                                            top: MediaQuery.of(context).size.height * 0.016,
                                            bottom: MediaQuery.of(context).size.height * 0.016,
                                            left: MediaQuery.of(context).size.height * 0.026),
                                        child: Text(
                                            "Procedure Type",
                                            style: TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.026,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xff025877),
                                            ))),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: <Widget>[
                                        Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                            children: <Widget>[
                                              new Radio(
                                                visualDensity: const VisualDensity(
                                                    horizontal: VisualDensity.minimumDensity,
                                                    vertical: VisualDensity.minimumDensity),
                                                value: 5,
                                                groupValue: _1questionvalue,
                                                onChanged: _handle1questionchanges,
                                              ),
                                              new Container(
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(10),
                                                  color: _1questionvalue == -1 ||
                                                      _1questionvalue == 0
                                                      ? Colors.white
                                                      : Colors.green,
                                                  boxShadow: [
                                                    BoxShadow(spreadRadius: 1),
                                                  ],
                                                ),
                                                //     width: MediaQuery.of(context).size.height * 0.070,
                                                padding: EdgeInsets.all(5.0),
                                                child: Row(
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                    children: <Widget>[
                                                      Container(
                                                        padding: EdgeInsets.symmetric(
                                                            vertical: 2, horizontal: 0),
                                                        child: Text(
                                                          'All Procedure',
                                                          style: _1questionvalue == -1 ||
                                                              _1questionvalue == 0
                                                              ? new TextStyle(
                                                              fontSize: 16.0,
                                                              fontWeight:
                                                              FontWeight.normal,
                                                              color: Colors.black)
                                                              : new TextStyle(
                                                              fontSize: 16.0,
                                                              // fontWeight: FontWeight.bold,
                                                              color: Colors.white),
                                                        ),
                                                      ),
                                                    ]),
                                              ),
                                            ]),
                                        Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                            children: <Widget>[
                                              new Radio(
                                                visualDensity: const VisualDensity(
                                                    horizontal: VisualDensity.minimumDensity,
                                                    vertical: VisualDensity.minimumDensity),
                                                value: 0,
                                                groupValue: _1questionvalue,
                                                onChanged: _handle1questionchanges,
                                              ),
                                              new Container(
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(10),
                                                  color: _1questionvalue == -1 ||
                                                      _1questionvalue == 5
                                                      ? Colors.white
                                                      : Colors.teal,
                                                  boxShadow: [
                                                    BoxShadow(spreadRadius: 1),
                                                  ],
                                                ),
                                                //    width: MediaQuery.of(context).size.height * 0.06,
                                                padding: EdgeInsets.all(5.0),
                                                child: Row(
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                    children: <Widget>[
                                                      Container(
                                                        padding: EdgeInsets.symmetric(vertical: 2, horizontal: 0),
                                                        child: Text(
                                                          'Aasara Procedure',
                                                          style: _1questionvalue == -1 ||
                                                              _1questionvalue == 5
                                                              ? new TextStyle(
                                                              fontSize: 16.0,
                                                              fontWeight:
                                                              FontWeight.normal,
                                                              color: Colors.black)
                                                              : new TextStyle(
                                                              fontSize: 16.0,
                                                              // fontWeight: FontWeight.bold,
                                                              color: Colors.white),
                                                        ),
                                                      ),
                                                    ]),
                                              ),
                                            ]),
                                      ],
                                    ),
                                  ],
                                ),
                              ),







                              Divider(),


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
                                        .height * 0.005,
                                    bottom: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.0),
                                width: double.infinity,
                                // height: SizeConfig.blockSizeVertical * 15,
                                /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                                child:

                                PCheckboxListTile(
                                  title: "IP",
                                  value: ipboolval,
                                  onChanged: (value){
                                    setState(() {
                                      ipboolval = value;
                                    });
                                  }
                                  ,),
                              ),


                              Divider(),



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
                                        .height * 0.005,
                                    bottom: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.0),
                                width: double.infinity,
                                // height: SizeConfig.blockSizeVertical * 15,
                                /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                                child:

                                PCheckboxListTile(
                                  title: "Short Term",
                                  value: shorttermboolval,
                                  onChanged: (value){
                                    setState(() {
                                      shorttermboolval = value;
                                    });
                                  }
                                  ,),
                              ),


                              Divider(),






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
                                        .height * 0.005,
                                    bottom: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.0),
                                width: double.infinity,
                                // height: SizeConfig.blockSizeVertical * 15,
                                /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                                child:

                                PCheckboxListTile(
                                  title: "Day Care",
                                  value: daycareboolval,
                                  onChanged: (value){
                                    setState(() {
                                      daycareboolval = value;
                                    });
                                  }
                                  ,),
                              ),


                              Divider(),


















                            ]),
                      ),
                    ),
                  ),


                  SizedBox(height: MediaQuery
                      .of(context)
                      .size
                      .height * 0.012),





                  Container(
                      margin: EdgeInsets.symmetric(
                          vertical: MediaQuery.of(context).size.height * 0.010,
                          horizontal: MediaQuery.of(context).size.height * 0.0),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(left: 0.0),
                      child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: <Widget>[
                            Container(
                              width: MediaQuery.of(context).size.height * 0.160,
                              margin: EdgeInsets.only(
                                  left: MediaQuery.of(context).size.height * 0.020,
                                  right: MediaQuery.of(context).size.height * 0.020,
                                  bottom: MediaQuery.of(context).size.height * 0.003,
                                  top: MediaQuery.of(context).size.height * 0.003),
                              decoration: BoxDecoration(
                                  borderRadius:
                                  BorderRadius.circular(MediaQuery.of(context).size.height * 0.028),
                                  gradient: LinearGradient(
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                      stops: [
                                        0.5,
                                        0.9
                                      ],
                                      colors: [
                                        Colors.grey,
                                        Colors.grey
                                      ])),
                              alignment: Alignment.center,
                              padding: const EdgeInsets.only(left: 0.0),
                              // height:
                              // MediaQuery.of(context).size.height * 0.070,
                              // child: FlatButton(
                              //   onPressed: () async {
                              //
                              //     // FamilyTypeList = null;
                              //
                              //
                              //     Navigator.of(context, rootNavigator: true).pop('dialog');
                              //
                              //     // validateentriesatsubmit();
                              //   },
                              //   child: Text("Clear",
                              //       textAlign: TextAlign.center,
                              //       style: TextStyle(
                              //           color: Colors.white,
                              //           fontSize: MediaQuery.of(context).size.height * 0.026)),
                              // ),
                              child : TextButton(
                                onPressed: () async {
                                  // FamilyTypeList = null;

                                  Navigator.of(context, rootNavigator: true).pop('dialog');

                                  // validateentriesatsubmit();
                                },
                                child: Text(
                                  "Clear",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: MediaQuery.of(context).size.height * 0.026,
                                  ),
                                ),
                              ),

                            ),
                            Container(
                              width: MediaQuery.of(context).size.height * 0.160,
                              margin: EdgeInsets.only(
                                  left: MediaQuery.of(context).size.height * 0.020,
                                  right: MediaQuery.of(context).size.height * 0.020,
                                  bottom: MediaQuery.of(context).size.height * 0.003,
                                  top: MediaQuery.of(context).size.height * 0.003),
                              decoration: BoxDecoration(
                                  borderRadius:
                                  BorderRadius.circular(MediaQuery.of(context).size.height * 0.028),
                                  gradient: LinearGradient(
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                      stops: [0.5, 0.9],
                                      colors: [
                                        Colors.blue,
                                        Colors.blue
                                      ])),
                              alignment: Alignment.center,
                              // child: FlatButton(
                              //   onPressed: () async {
                              //     Navigator.of(context, rootNavigator: true).pop('dialog');
                              //
                              //     setState(() {
                              //     });
                              //   },
                              //   child: Text("Done",
                              //       textAlign: TextAlign.center,
                              //       style: TextStyle(
                              //           color: Colors.white,
                              //           fontSize: MediaQuery.of(context).size.height * 0.026)),
                              // ),
                              child : TextButton(
                                onPressed: () async {
                                  Navigator.of(context, rootNavigator: true).pop('dialog');

                                  setState(() {
                                  });
                                },
                                child: Text(
                                  "Done",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: MediaQuery.of(context).size.height * 0.026,
                                  ),
                                ),
                              ),

                            ),
                          ]
                      )
                  ),






                ],
              ),
            ),
          ),
        ),


      ),

    );
  }


}
