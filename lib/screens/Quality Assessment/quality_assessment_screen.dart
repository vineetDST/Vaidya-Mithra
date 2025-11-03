import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysr_mithra/models/Quality_Assessment_bean.dart';
import 'package:ysr_mithra/models/getmithradetails.dart';
import 'package:ysr_mithra/models/getmithradetailsmain.dart';
import 'package:ysr_mithra/models/getspecialities.dart';
import 'package:flutter/services.dart';
import 'package:ysr_mithra/models/login_model.dart';
import 'package:ysr_mithra/screens/Login/login_screen.dart';
import 'package:ysr_mithra/screens/Navigation/navigation_home_screen.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:ysr_mithra/utils/user_secure_storage.dart';


class QualityAssessmentScreen extends StatefulWidget {
  @override
  _QualityAssessmentScreenState createState() =>
      _QualityAssessmentScreenState();
}

class _QualityAssessmentScreenState extends State<QualityAssessmentScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  APIService apiService = new APIService();
  ExceptionHandle excep = new ExceptionHandle();
  CustomAlert customalert = new CustomAlert();
  DateTime? nowtime;

  String? Currenttimevalue;
  LoginRequestModel loginRequestModel = new LoginRequestModel();
  ConnectivityService connectivityservice = new ConnectivityService();
  TextEditingController firstEditTextController = TextEditingController();
  TextEditingController secondEditTextController = TextEditingController();
  String? useridValue;

  List<GetSpecialities>? specialitieslistmain;
  GetSpecialities? getspecialities;
  QualityAssessmentBean? user;

  int _1questionvalue = -1;
  int _2questionvalue = -1;
  int _3questionvalue = -1;
  int _4questionvalue = -1;
  int _5questionvalue = -1;
  int _6questionvalue = -1;
  int _7questionvalue = -1;
  int _8questionvalue = -1;
  int _9questionvalue = -1;
  int _10sub1iquestionvalue = -1;
  int _10sub1iiquestionvalue = -1;
  int _10sub1iiiquestionvalue = -1;
  int _10sub2iquestionvalue = -1;
  int _10sub2iiquestionvalue = -1;
  int _10sub2iiiquestionvalue = -1;
  int _11aquestionvalue = -1;
  int _11bquestionvalue = -1;
  int _11cquestionvalue = -1;
  int _12aquestionvalue = -1;
  int _12cquestionvalue = -1;
  int _12dquestionvalue = -1;
  int _13bquestionvalue = -1;
  int _13cquestionvalue = -1;
  int _14questionvalue = -1;
  int _15questionvalue = -1;
  int _16questionvalue = -1;
  int _17questionvalue = -1;

  String? _1questionvaluesend;
  String? _2questionvaluesend;
  String? _3questionvaluesend;
  String? _4questionvaluesend;
  String? _5questionvaluesend;
  String? _6questionvaluesend;
  String? _7questionvaluesend;
  String? _8questionvaluesend;
  String? _9questionvaluesend;
  String? _10sub1iquestionvaluesend;
  String? _10sub1iiquestionvaluesend;
  String? _10sub1iiiquestionvaluesend;
  String? _10sub2iquestionvaluesend;
  String? _10sub2iiquestionvaluesend;
  String? _10sub2iiiquestionvaluesend;
  String? _11aquestionvaluesend;
  String? _11bquestionvaluesend;
  String? _11cquestionvaluesend;
  String? _12aquestionvaluesend;
  String? _12cquestionvaluesend;
  String? _12dquestionvaluesend;
  String? _13bquestionvaluesend;
  String? _13cquestionvaluesend;
  String? _14questionvaluesend;
  String? _15questionvaluesend;
  String? _16questionvaluesend;
  String? _17questionvaluesend;
  String? hospitalname;
  String? districtname;
  String? duedatename;
  String? lastupdatedname;
  String? hospitalidname;
  String? ErrorMessage;

  // SharedPreferences prefs;

  @override
  void initState() {
    nowtime = DateTime.now();
    Currenttimevalue = nowtime!.hour.toString();
    loginRequestModel = new LoginRequestModel();
    getSharedPrefs();
    super.initState();
  }

  Future<Null> getSharedPrefs() async {
    // prefs = await SharedPreferences.getInstance();
    final username = await UserSecureStorage.getUsername() ?? '';

    setState(() {
      // useridValue = prefs.getString('user_id') ?? '';
      useridValue = username;
    });
  }

  void _handle1questionchanges(int? value) {
    setState(() {
      _1questionvalue = value ?? 0;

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

  void _handle2questionchanges(int? value2) {
    setState(() {
      _2questionvalue = value2 ?? 0;
      switch (_2questionvalue) {
        case 5:
          _2questionvaluesend = "Y";
          break;
        case 0:
          _2questionvaluesend = "N";
          break;
      }
    });
  }

  void _handle3questionchanges(int? value) {
    setState(() {
      _3questionvalue = value ?? 0;
      switch (_3questionvalue) {
        case 10:
          _3questionvaluesend = "Y";
          break;
        case 0:
          _3questionvaluesend = "N";
          break;
      }
    });
  }

  void _handle4questionchanges(int? value) {
    setState(() {
      _4questionvalue = value ?? 0;
      switch (_4questionvalue) {
        case 0:
          _4questionvaluesend = "0";
          break;
        case 1:
          _4questionvaluesend = "1";
          break;
        case 2:
          _4questionvaluesend = "2";
          break;
      }
    });
  }

  void _handle5questionchanges(int? value) {
    setState(() {
      _5questionvalue = value ?? 0;
      switch (_5questionvalue) {
        case 0:
          _5questionvaluesend = "Y";
          break;
        case 1:
          _5questionvaluesend = "N";
          break;
      }
    });
  }

  void _handle6questionchanges(int? value) {
    setState(() {
      _6questionvalue = value ?? 0;
      switch (_6questionvalue) {
        case 0:
          _6questionvaluesend = "0";
          break;
        case 1:
          _6questionvaluesend = "1";
          break;
        case 2:
          _6questionvaluesend = "2";
          break;
        case 3:
          _6questionvaluesend = "3";
          break;
      }
    });
  }

  void _handle7questionchanges(int? value) {
    setState(() {
      _7questionvalue = value ?? 0;
      switch (_7questionvalue) {
        case 0:
          _7questionvaluesend = "Once daily";
          break;
        case 1:
          _7questionvaluesend = "Once in 2 days";
          break;
        case 2:
          _7questionvaluesend = "Not changing";
          break;
      }
    });
  }

  void _handle8questionchanges(int? value) {
    setState(() {
      _8questionvalue = value ?? 0;
      switch (_8questionvalue) {
        case 0:
          _8questionvaluesend = "Y";
          break;
        case 1:
          _8questionvaluesend = "N";
          break;
      }
    });
  }

  void _handle9questionchanges(int? value) {
    setState(() {
      _9questionvalue = value ?? 0;
      switch (_9questionvalue) {
        case 0:
          _9questionvaluesend = "Y";
          break;
        case 1:
          _9questionvaluesend = "N";
          break;
      }
    });
  }

  void _handle10sub1iquestionchanges(int? value) {
    setState(() {
      _10sub1iquestionvalue = value ?? 0;
      switch (_10sub1iquestionvalue) {
        case 0:
          _10sub1iquestionvaluesend = "Y";
          break;
        case 1:
          _10sub1iquestionvaluesend = "N";
          break;
      }
    });
  }

  void _handle10sub1iiquestionchanges(int? value) {
    setState(() {
      _10sub1iiquestionvalue = value ?? 0;
      switch (_10sub1iiquestionvalue) {
        case 0:
          _10sub1iiquestionvaluesend = "Y";
          break;
        case 1:
          _10sub1iiquestionvaluesend = "N";
          break;
      }
    });
  }

  void _handle10sub1iiiquestionchanges(int? value) {
    setState(() {
      _10sub1iiiquestionvalue = value ?? 0;
      switch (_10sub1iiiquestionvalue) {
        case 0:
          _10sub1iiiquestionvaluesend = "Y";
          break;
        case 1:
          _10sub1iiiquestionvaluesend = "N";
          break;
      }
    });
  }

  void _handle10sub2iquestionchanges(int? value) {
    setState(() {
      _10sub2iquestionvalue = value ?? 0;
      switch (_10sub2iquestionvalue) {
        case 0:
          _10sub2iquestionvaluesend = "Good";
          break;
        case 1:
          _10sub2iquestionvaluesend = "Average";
          break;
        case 2:
          _10sub2iquestionvaluesend = "Bad";
          break;
      }
    });
  }

  void _handle10sub2iiquestionchanges(int? value) {
    setState(() {
      _10sub2iiquestionvalue = value ?? 0;
      switch (_10sub2iiquestionvalue) {
        case 0:
          _10sub2iiquestionvaluesend = "Good";
          break;
        case 1:
          _10sub2iiquestionvaluesend = "Average";
          break;
        case 2:
          _10sub2iiquestionvaluesend = "Bad";
          break;
      }
    });
  }

  void _handle10sub2iiiquestionchanges(int? value) {
    setState(() {
      _10sub2iiiquestionvalue = value ?? 0;
      switch (_10sub2iiiquestionvalue) {
        case 0:
          _10sub2iiiquestionvaluesend = "Good";
          break;
        case 1:
          _10sub2iiiquestionvaluesend = "Average";
          break;
        case 2:
          _10sub2iiiquestionvaluesend = "Bad";
          break;
      }
    });
  }

  void _handle11aquestionchanges(int? value) {
    setState(() {
      _11aquestionvalue = value ?? 0;
      switch (_11aquestionvalue) {
        case 0:
          _11aquestionvaluesend = "Y";
          break;
        case 1:
          _11aquestionvaluesend = "N";
          break;
      }
    });
  }

  void _handle11bquestionchanges(int? value) {
    setState(() {
      _11bquestionvalue = value ?? 0;
      switch (_11bquestionvalue) {
        case 0:
          _11bquestionvaluesend = "Y";
          break;
        case 1:
          _11bquestionvaluesend = "N";
          break;
      }
    });
  }

  void _handle11cquestionchanges(int? value) {
    setState(() {
      _11cquestionvalue = value ?? 0;
      switch (_11cquestionvalue) {
        case 0:
          _11cquestionvaluesend = "Y";
          break;
        case 1:
          _11cquestionvaluesend = "N";
          break;
      }
    });
  }

  void _handle12aquestionchanges(int? value) {
    setState(() {
      _12aquestionvalue = value ?? 0;
      switch (_12aquestionvalue) {
        case 0:
          _12aquestionvaluesend = "Y";
          break;
        case 1:
          _12aquestionvaluesend = "N";
          break;
      }
    });
  }

  void _handle12cquestionchanges(int? value) {
    setState(() {
      _12cquestionvalue = value ?? 0;
      switch (_12cquestionvalue) {
        case 0:
          _12cquestionvaluesend = "Y";
          break;
        case 1:
          _12cquestionvaluesend = "N";
          break;
      }
    });
  }

  void _handle12dquestionchanges(int? value) {
    setState(() {
      _12dquestionvalue = value ?? 0;
      switch (_12dquestionvalue) {
        case 0:
          _12dquestionvaluesend = "Y";
          break;
        case 1:
          _12dquestionvaluesend = "N";
          break;
      }
    });
  }

  void _handle13bquestionchanges(int? value) {
    setState(() {
      _13bquestionvalue = value ?? 0;
      switch (_13bquestionvalue) {
        case 0:
          _13bquestionvaluesend = "Y";
          break;
        case 1:
          _13bquestionvaluesend = "N";
          break;
      }
    });
  }

  void _handle13cquestionchanges(int? value) {
    setState(() {
      _13cquestionvalue = value ?? 0;
      switch (_13cquestionvalue) {
        case 0:
          _13cquestionvaluesend = "Y";
          break;
        case 1:
          _13cquestionvaluesend = "N";
          break;
      }
    });
  }

  void _handle14questionchanges(int? value) {
    setState(() {
      _14questionvalue = value ?? 0;
      switch (_14questionvalue) {
        case 0:
          _14questionvaluesend = "Y";
          break;
        case 1:
          _14questionvaluesend = "N";
          break;
      }
    });
  }

  void _handle15questionchanges(int? value) {
    setState(() {
      _15questionvalue = value ?? 0;
      switch (_15questionvalue) {
        case 0:
          _15questionvaluesend = "Y";
          break;
        case 1:
          _15questionvaluesend = "N";
          break;
      }
    });
  }

  void _handle16questionchanges(int? value) {
    setState(() {
      _16questionvalue = value ?? 0;
      switch (_16questionvalue) {
        case 0:
          _16questionvaluesend = "Y";
          break;
        case 1:
          _16questionvaluesend = "N";
          break;
      }
    });
  }

  void _handle17questionchanges(int? value) {
    setState(() {
      _17questionvalue = value ?? 0;
      switch (_17questionvalue) {
        case 0:
          _17questionvaluesend = "Y";
          break;
        case 1:
          _17questionvaluesend = "N";
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    TextStyle style16headerkey =
        new TextStyle(inherit: true, fontSize: 16.0, color: Colors.white);
    TextStyle style16valuekey =
        new TextStyle(inherit: true, fontSize: 16.0, color: Colors.black);
    TextStyle style20headeralert =
        new TextStyle(inherit: true, fontSize: 20.0, color: Colors.redAccent);
    TextStyle style17QName =
        new TextStyle(inherit: true, fontSize: 17.0, color: Colors.black);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
          title: Text(
            "NWH Assesment-NTRVST",
            style: new TextStyle(
              fontSize: 18.0,
            ),
          ),
          centerTitle: true,
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
          ]),
      body:



      Material(
        child: FutureBuilder<dynamic>(
          future: apiService.getmithradetails(LoginPageState.staticuseridvalue ?? ''),
          builder: (context, snapshot) {
            /*
            switch (snapshot.connectionState) {
              case ConnectionState.none:
                return Text('none');
              case ConnectionState.waiting:
                // return Center(child: CircularProgressIndicator());
              case ConnectionState.active:
                return Text('');
              case ConnectionState.done:*/

            if (snapshot.hasData) {
              try {
                if (snapshot.data.getmithradetails.isEmpty) {
                  List<GetMithraDetails> list = snapshot.data.getmithradetails;
                  GetMithraDetails getdetails = list[0];
                  hospitalname = getdetails.hospName;
                  districtname = getdetails.district;
                  duedatename = getdetails.due;
                  lastupdatedname = getdetails.lastUpdDt;
                  hospitalidname = getdetails.hospId;
                }
              }
              catch(_) {
                excep = snapshot.data;

                if( excep.message != null){
                  ErrorMessage =  excep.message ;
                  Fluttertoast.showToast(msg: ErrorMessage!, toastLength: Toast.LENGTH_LONG);
                  /* final snackBar = SnackBar(content: Text(excep.message));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                  */
                  return Container();
                } else {
                  customalert.showError(context);
                  return Container();
                }
              }

              List<GetMithraDetails> list = snapshot.data.getmithradetails;
              GetMithraDetails getdetails = list[0];
              hospitalname = getdetails.hospName;
              districtname = getdetails.district;
              duedatename = getdetails.due;
              lastupdatedname = getdetails.lastUpdDt;
              hospitalidname = getdetails.hospId;

              return

                Scrollbar(
                child: ListView(
                  children: <Widget>[



                Container(
                  
                margin: EdgeInsets.all(
                    MediaQuery.of(context).size.height * 0.002),
            
        /*    decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            stops: [0.5, 0.9],
            colors: [Colors.green[400], Colors.green[300]])),*/
            child:


                    Card(



                       color: Colors.green[500],
                       // color: Colors.blueGrey[50],
                      // color:    [Colors.green[400], Colors.green[300]],
                      child:

                      Container(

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
                                    left: MediaQuery.of(context).size.height * 0.005,
                                    right: MediaQuery.of(context).size.height * 0.005,
                                    top: MediaQuery.of(context).size.height * 0.005,
                                    bottom: MediaQuery.of(context).size.height * 0.0),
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
                                            left: MediaQuery.of(context).size.height * 0.00,
                                            right: 0,
                                            top: MediaQuery.of(context).size.height * 0.0,
                                            bottom: MediaQuery.of(context).size.height * 0.010),
                                        child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: <Widget>[


                                              Expanded(
                                                flex: 4,
                                                child:
                                                Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      Container(
                                                        padding: EdgeInsets.only(
                                                            left: MediaQuery.of(context).size.height * 0.00,
                                                            right: MediaQuery.of(context).size.height * 0.005,
                                                            top: MediaQuery.of(context).size.height * 0.0,
                                                            bottom: MediaQuery.of(context).size.height * 0.005),
                                                        child:
                                                        Text( "Hospital Name",
                                                          style: TextStyle(
                                                              // color: Colors.blue[600],
                                                              color: Colors.white,
                                                              fontSize: MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.022),
                                                        ),

                                                      ),
                                                    ]
                                                ),
                                              ),
                                              Expanded(
                                                flex: 8,
                                                child:
                                                Column(
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[


                                                      Container(
                                                        padding: EdgeInsets.only(
                                                            left: MediaQuery.of(context).size.height * 0.005,
                                                            right: MediaQuery.of(context).size.height * 0.005,
                                                            top: MediaQuery.of(context).size.height * 0.00,
                                                            bottom: MediaQuery.of(context).size.height * 0.0),
                                                        width: double.infinity,
                                                        child: Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            mainAxisAlignment: MainAxisAlignment.start,
                                                            children: <Widget>[

                                                              Container(
                                                                padding: EdgeInsets.only(
                                                                    left: MediaQuery.of(context).size.height * 0.00,
                                                                    right: 0,
                                                                    top: MediaQuery.of(context).size.height * 0.0,
                                                                    bottom: MediaQuery.of(context).size.height * 0.00),
                                                                child: Row(
                                                                    mainAxisSize: MainAxisSize.max,
                                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    children: <Widget>[


                                                                      Expanded(
                                                                        flex: 1,
                                                                        child:
                                                                        Column(
                                                                            mainAxisAlignment: MainAxisAlignment.start,
                                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                                            children: <Widget>[
                                                                              Container(
                                                                                padding: EdgeInsets.only(
                                                                                    left: MediaQuery.of(context).size.height * 0.00,
                                                                                    right: MediaQuery.of(context).size.height * 0.005,
                                                                                    top: MediaQuery.of(context).size.height * 0.0,
                                                                                    bottom: MediaQuery.of(context).size.height * 0.005),
                                                                                child:
                                                                                Text( ":",
                                                                                  style: TextStyle(
                                                                                      color: Colors.black,
                                                                                      fontWeight: FontWeight.bold,
                                                                                      fontSize: MediaQuery.of(context)
                                                                                          .size
                                                                                          .height *
                                                                                          0.022),
                                                                                ),

                                                                              ),
                                                                            ]
                                                                        ),
                                                                      ),
                                                                      Expanded(
                                                                        flex: 30,
                                                                        child:
                                                                        Column(
                                                                            mainAxisAlignment: MainAxisAlignment.start,
                                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                                            children: <Widget>[


                                                                              Text(
                                                                                hospitalname != null
                                                                                    ? "${hospitalname}"
                                                                                    : "Hospital Name" ,
                                                                                style: TextStyle(
                                                                                    color: Colors.black,
                                                                                     fontWeight: FontWeight.bold,
                                                                                    fontSize: MediaQuery.of(context)
                                                                                        .size
                                                                                        .height *
                                                                                        0.024),
                                                                              ),


                                                                            ]
                                                                        ),
                                                                      ),

                                                                    ]),
                                                              ),
                                                            ]),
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
                                    left: MediaQuery.of(context).size.height * 0.005,
                                    right: MediaQuery.of(context).size.height * 0.005,
                                    top: MediaQuery.of(context).size.height * 0.005,
                                    bottom: MediaQuery.of(context).size.height * 0.0),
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
                                            left: MediaQuery.of(context).size.height * 0.00,
                                            right: 0,
                                            top: MediaQuery.of(context).size.height * 0.0,
                                            bottom: MediaQuery.of(context).size.height * 0.010),
                                        child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: <Widget>[


                                              Expanded(
                                                flex: 4,
                                                child:
                                                Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      Container(
                                                        padding: EdgeInsets.only(
                                                            left: MediaQuery.of(context).size.height * 0.00,
                                                            right: MediaQuery.of(context).size.height * 0.005,
                                                            top: MediaQuery.of(context).size.height * 0.0,
                                                            bottom: MediaQuery.of(context).size.height * 0.005),
                                                        child:
                                                        Text( "District",
                                                          style: TextStyle(
                                                              color: Colors.white,
                                                              // color: Colors.blue[600],
                                                              fontSize: MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.022),
                                                        ),

                                                      ),
                                                    ]
                                                ),
                                              ),
                                              Expanded(
                                                flex: 8,
                                                child:
                                                Column(
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      Text(
                                                        districtname != null
                                                            ? ": ${districtname}"
                                                            : ": District Name" ,
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            // fontWeight: FontWeight.bold,
                                                            fontSize: MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                                0.025),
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
                                    left: MediaQuery.of(context).size.height * 0.005,
                                    right: MediaQuery.of(context).size.height * 0.005,
                                    top: MediaQuery.of(context).size.height * 0.005,
                                    bottom: MediaQuery.of(context).size.height * 0.0),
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
                                            left: MediaQuery.of(context).size.height * 0.00,
                                            right: 0,
                                            top: MediaQuery.of(context).size.height * 0.0,
                                            bottom: MediaQuery.of(context).size.height * 0.010),
                                        child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: <Widget>[


                                              Expanded(
                                                flex: 4,
                                                child:
                                                Column(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      Container(
                                                        padding: EdgeInsets.only(
                                                            left: MediaQuery.of(context).size.height * 0.00,
                                                            right: MediaQuery.of(context).size.height * 0.005,
                                                            top: MediaQuery.of(context).size.height * 0.0,
                                                            bottom: MediaQuery.of(context).size.height * 0.005),
                                                        child:
                                                        Text( "Due Date",
                                                          style: TextStyle(
                                                              color: Colors.white,
                                                              // color: Colors.blue[600],
                                                              fontSize: MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.022),
                                                        ),

                                                      ),
                                                    ]
                                                ),
                                              ),
                                              Expanded(
                                                flex: 8,
                                                child:
                                                Column(
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      Text(
                                                        duedatename != null
                                                            ? ": ${duedatename}"
                                                            : ": Due date" ,
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            // fontWeight: FontWeight.bold,
                                                            fontSize: MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                                0.025),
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
                                    left: MediaQuery.of(context).size.height * 0.005,
                                    right: MediaQuery.of(context).size.height * 0.005,
                                    top: MediaQuery.of(context).size.height * 0.005,
                                    bottom: MediaQuery.of(context).size.height * 0.0),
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
                                            left: MediaQuery.of(context).size.height * 0.00,
                                            right: 0,
                                            top: MediaQuery.of(context).size.height * 0.0,
                                            bottom: MediaQuery.of(context).size.height * 0.010),
                                        child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: <Widget>[


                                              Expanded(
                                                flex: 4,
                                                child:
                                                Column(
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      Container(
                                                        padding: EdgeInsets.only(
                                                            left: MediaQuery.of(context).size.height * 0.00,
                                                            right: MediaQuery.of(context).size.height * 0.005,
                                                            top: MediaQuery.of(context).size.height * 0.0,
                                                            bottom: MediaQuery.of(context).size.height * 0.005),
                                                        child:
                                                        Text( "Last Updated",
                                                          style: TextStyle(
                                                              color: Colors.white,
                                                              // color: Colors.blue[600],
                                                              fontSize: MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                                  0.022),
                                                        ),

                                                      ),
                                                    ]
                                                ),
                                              ),
                                              Expanded(
                                                flex: 8,
                                                child:
                                                Column(
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      Text(
                                                        lastupdatedname != null
                                                            ? ": ${lastupdatedname}"
                                                            : ": Last Updated",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            // fontWeight: FontWeight.bold,
                                                            fontSize: MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                                0.025),
                                                      ),


                                                    ]
                                                ),
                                              ),

                                            ]),
                                      ),
                                    ]),
                              ),










                            ]),
                      ),
                    ),
                ),













/*


                    Container(
                      margin: EdgeInsets.all(
                          MediaQuery.of(context).size.height * 0.012),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              stops: [0.5, 0.9],
                              colors: [Colors.green[400], Colors.green[300]]
                          )
                      ),
                      child: Container(
                        padding: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.012,
                            right: 0,
                            top: MediaQuery.of(context).size.height * 0.012,
                            bottom: 0),
                        height: SizeConfig.blockSizeVertical * 19,
                        // flex: 3,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: <Widget>[
                            Expanded(
                              flex: 1,
                              child: Container(
                                // padding: const EdgeInsets.only(left: 10),
                                // height: 150,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                          // padding: EdgeInsets.only(top: 0),
                                          child: Text("Hospital Name",
                                              style: style16headerkey)),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                          // padding: EdgeInsets.only(top: 0),
                                          child: Text("District",
                                              style: style16headerkey)),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                          // padding: EdgeInsets.only(bottom: 0),
                                          child: Text("Due Date",
                                              style: style16headerkey)),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                          // padding: EdgeInsets.only(bottom: 0),
                                          child: Text("Last Updated",
                                              style: style16headerkey)),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Container(
                                // padding: const EdgeInsets.only(left: 10),
                                // height: 150,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                          // alignment: Alignment.centerLeft,
                                          // padding: EdgeInsets.only(top: 0),
                                          child: Text(
                                        hospitalname != null
                                            ? ": ${hospitalname}"
                                            : ": Hospital Name",
                                        style: style16valuekey,
                                        overflow: TextOverflow.ellipsis,
                                      )),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                          // alignment: Alignment.centerLeft,
                                          // padding: EdgeInsets.only(bottom: 0),
                                          child: Text(
                                              districtname != null
                                                  ? ": ${districtname}"
                                                  : ": District Name",
                                              style: style16valuekey)),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                          // padding: EdgeInsets.only(bottom: 0),
                                          child: Text(
                                              duedatename != null
                                                  ? ": ${duedatename}"
                                                  : ": Due date",
                                              overflow: TextOverflow.ellipsis,
                                              style: style16valuekey)),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                          // padding: EdgeInsets.only(bottom: 0),
                                          child: Text(
                                              lastupdatedname != null
                                                  ? ": ${lastupdatedname}"
                                                  : ": Last Updated",
                                              style: style16valuekey,
                                              overflow: TextOverflow.ellipsis)),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

*/









































                    Visibility(
                      visible: duedatename == "Updated" ? true : false,
                      child: Container(
                          margin: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.006,
                              left: MediaQuery.of(context).size.height * 0.016,
                              right: MediaQuery.of(context).size.height * 0.012,
                              bottom:
                                  MediaQuery.of(context).size.height * 0.006),
                          child: Text(
                              "Assessement for the hospital already captured for the Day. Please try tomorrow Between 3PM and 8PM. ",
                              style: style20headeralert)),
                      // color: Colors.deepPurple, fontSize: 16))),
                    ),
                    /*  Container(
                    margin: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.grey[200],
                    ),
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 15.0),
                    height: 50.0,
                    // color: Colors.grey[200],
                    child: Text('CHC, Nagaram',
                        style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 16,
                            fontWeight: FontWeight.bold)),
                  ),*/

                    //question 1
                    Container(
                      margin: EdgeInsets.all(
                          MediaQuery.of(context).size.height * 0.012),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding: EdgeInsets.only(
                                  top: MediaQuery.of(context).size.height *
                                      0.006,
                                  bottom: MediaQuery.of(context).size.height *
                                      0.006,
                                  left: MediaQuery.of(context).size.height *
                                      0.008),
                              child: Text(
                                  "1. Are the Outpatient consultations being provided to the beneficiaries in cashless mode.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _1questionvalue == -1 ||
                                                        _1questionvalue == 0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _1questionvalue == -1 ||
                                                        _1questionvalue == 5
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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

                    //question 2
                    Container(
                      margin: EdgeInsets.only(left: 10, right: 10, bottom: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "2. Are the Outpatient investigations being provided to the patient in cashless mode.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 5,
                                      groupValue: _2questionvalue,
                                      onChanged: _handle2questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _2questionvalue == -1 ||
                                                _2questionvalue == 0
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _2questionvalue == -1 ||
                                                        _2questionvalue == 0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 0,
                                      groupValue: _2questionvalue,
                                      onChanged: _handle2questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _2questionvalue == -1 ||
                                                _2questionvalue == 5
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _2questionvalue == -1 ||
                                                        _2questionvalue == 5
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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

                    //question 3
                    Container(
                      margin: EdgeInsets.only(left: 10, right: 10, bottom: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "3. Is Cashless treatment being provided to admitted(IP) Dr NTR Vaidya Seva beneficiaries.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 10,
                                      groupValue: _3questionvalue,
                                      onChanged: _handle3questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _3questionvalue == -1 ||
                                                _3questionvalue == 0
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _3questionvalue == -1 ||
                                                        _3questionvalue == 0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 0,
                                      groupValue: _3questionvalue,
                                      onChanged: _handle3questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _3questionvalue == -1 ||
                                                _3questionvalue == 10
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _3questionvalue == -1 ||
                                                        _3questionvalue == 10
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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

                    //question 4
                    Container(
                      margin: EdgeInsets.only(left: 10, right: 10, bottom: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 10, left: 7),
                              child: Text(
                                  "4. Frequency of Ward Cleaning per day.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _4questionvalue,
                                      onChanged: _handle4questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _4questionvalue == -1 ||
                                                _4questionvalue == 1 ||
                                                _4questionvalue == 2
                                            ? Colors.white
                                            : Colors.green,
                                        boxShadow: [
                                          BoxShadow(spreadRadius: 1),
                                        ],
                                      ),
                                      width:
                                          MediaQuery.of(context).size.height *
                                              0.05,
                                      padding: EdgeInsets.all(5.0),
                                      child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: <Widget>[
                                            Text(
                                              "1",
                                              style: _4questionvalue == -1 ||
                                                      _4questionvalue == 1 ||
                                                      _4questionvalue == 2
                                                  ? new TextStyle(
                                                      fontSize: 16.0,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      color: Colors.black)
                                                  : new TextStyle(
                                                      fontSize: 16.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.white),
                                            ),
                                          ]),
                                    ),
                                  ]),
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 1,
                                      groupValue: _4questionvalue,
                                      onChanged: _handle4questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _4questionvalue == -1 ||
                                                _4questionvalue == 0 ||
                                                _4questionvalue == 2
                                            ? Colors.white
                                            : Colors.green,
                                        boxShadow: [
                                          BoxShadow(spreadRadius: 1),
                                        ],
                                      ),
                                      width:
                                          MediaQuery.of(context).size.height *
                                              0.05,
                                      padding: EdgeInsets.all(5.0),
                                      child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: <Widget>[
                                            Text(
                                              "2",
                                              style: _4questionvalue == -1 ||
                                                      _4questionvalue == 0 ||
                                                      _4questionvalue == 2
                                                  ? new TextStyle(
                                                      fontSize: 16.0,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      color: Colors.black)
                                                  : new TextStyle(
                                                      fontSize: 16.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.white),
                                            ),
                                          ]),
                                    ),
                                  ]),
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 2,
                                      groupValue: _4questionvalue,
                                      onChanged: _handle4questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _4questionvalue == -1 ||
                                                _4questionvalue == 0 ||
                                                _4questionvalue == 1
                                            ? Colors.white
                                            : Colors.green,
                                        boxShadow: [
                                          BoxShadow(spreadRadius: 1),
                                        ],
                                      ),
                                      width:
                                          MediaQuery.of(context).size.height *
                                              0.05,
                                      padding: EdgeInsets.all(5.0),
                                      child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: <Widget>[
                                            Text(
                                              "3",
                                              style: _4questionvalue == -1 ||
                                                      _4questionvalue == 0 ||
                                                      _4questionvalue == 1
                                                  ? new TextStyle(
                                                      fontSize: 16.0,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      color: Colors.black)
                                                  : new TextStyle(
                                                      fontSize: 16.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.white),
                                            ),
                                          ]),
                                    ),
                                  ]),
                            ],
                          ),
                        ],
                      ),
                    ),

                    //question 5
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "5. Is a separate toilet facility for male and female patients available.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _5questionvalue,
                                      onChanged: _handle5questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _5questionvalue == -1 ||
                                                _5questionvalue == 1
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _5questionvalue == -1 ||
                                                        _5questionvalue == 1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _5questionvalue,
                                      onChanged: _handle5questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _5questionvalue == -1 ||
                                                _5questionvalue == 0
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _5questionvalue == -1 ||
                                                        _5questionvalue == 0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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

                    //question 6
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 10, left: 7),
                              child: Text(
                                  "6. Frequency of Toilet Cleaning per day.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _6questionvalue,
                                      onChanged: _handle6questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _6questionvalue == -1 ||
                                                _6questionvalue == 1 ||
                                                _6questionvalue == 2 ||
                                                _6questionvalue == 3
                                            ? Colors.white
                                            : Colors.green,
                                        boxShadow: [
                                          BoxShadow(spreadRadius: 1),
                                        ],
                                      ),
                                      width:
                                          MediaQuery.of(context).size.height *
                                              0.05,
                                      padding: EdgeInsets.all(5.0),
                                      child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: <Widget>[
                                            Text(
                                              "1",
                                              style: _6questionvalue == -1 ||
                                                      _6questionvalue == 1 ||
                                                      _6questionvalue == 2 ||
                                                      _6questionvalue == 3
                                                  ? new TextStyle(
                                                      fontSize: 16.0,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      color: Colors.black)
                                                  : new TextStyle(
                                                      fontSize: 16.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.white),
                                            ),
                                          ]),
                                    ),
                                  ]),
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 1,
                                      groupValue: _6questionvalue,
                                      onChanged: _handle6questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _6questionvalue == -1 ||
                                                _6questionvalue == 0 ||
                                                _6questionvalue == 2 ||
                                                _6questionvalue == 3
                                            ? Colors.white
                                            : Colors.green,
                                        boxShadow: [
                                          BoxShadow(spreadRadius: 1),
                                        ],
                                      ),
                                      width:
                                          MediaQuery.of(context).size.height *
                                              0.05,
                                      padding: EdgeInsets.all(5.0),
                                      child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: <Widget>[
                                            Text(
                                              "2",
                                              style: _6questionvalue == -1 ||
                                                      _6questionvalue == 0 ||
                                                      _6questionvalue == 2 ||
                                                      _6questionvalue == 3
                                                  ? new TextStyle(
                                                      fontSize: 16.0,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      color: Colors.black)
                                                  : new TextStyle(
                                                      fontSize: 16.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.white),
                                            ),
                                          ]),
                                    ),
                                  ]),
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 2,
                                      groupValue: _6questionvalue,
                                      onChanged: _handle6questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _6questionvalue == -1 ||
                                                _6questionvalue == 0 ||
                                                _6questionvalue == 1 ||
                                                _6questionvalue == 3
                                            ? Colors.white
                                            : Colors.green,
                                        boxShadow: [
                                          BoxShadow(spreadRadius: 1),
                                        ],
                                      ),
                                      width:
                                          MediaQuery.of(context).size.height *
                                              0.05,
                                      padding: EdgeInsets.all(5.0),
                                      child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: <Widget>[
                                            Text(
                                              "3",
                                              style: _6questionvalue == -1 ||
                                                      _6questionvalue == 0 ||
                                                      _6questionvalue == 1 ||
                                                      _6questionvalue == 3
                                                  ? new TextStyle(
                                                      fontSize: 16.0,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      color: Colors.black)
                                                  : new TextStyle(
                                                      fontSize: 16.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.white),
                                            ),
                                          ]),
                                    ),
                                  ]),
                            ],
                          ),
                            Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 3,
                                      groupValue: _6questionvalue,
                                      onChanged: _handle6questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _6questionvalue == -1 ||
                                            _6questionvalue == 0 ||
                                            _6questionvalue == 1 ||
                                            _6questionvalue == 2
                                            ? Colors.white
                                            : Colors.green,
                                        boxShadow: [
                                          BoxShadow(spreadRadius: 1),
                                        ],
                                      ),
                                      width:
                                      MediaQuery.of(context).size.height *
                                          0.05,
                                      padding: EdgeInsets.all(5.0),
                                      child: Row(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                          MainAxisAlignment.center,
                                          children: <Widget>[
                                            Text(
                                              "4",
                                              style: _6questionvalue == -1 ||
                                                  _6questionvalue == 0 ||
                                                  _6questionvalue == 1 ||
                                                  _6questionvalue == 2
                                                  ? new TextStyle(
                                                  fontSize: 16.0,
                                                  fontWeight:
                                                  FontWeight.normal,
                                                  color: Colors.black)
                                                  : new TextStyle(
                                                  fontSize: 16.0,
                                                  fontWeight:
                                                  FontWeight.bold,
                                                  color: Colors.white),
                                            ),
                                          ]),
                                    ),
                                  ]),
                            ],
                          ),
                        ],
                      ),
                    ),

                    //question 7
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text("7. Frequency of Bed linen changing.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _7questionvalue,
                                      onChanged: _handle7questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _7questionvalue == -1 ||
                                                _7questionvalue == 1 ||
                                                _7questionvalue == 2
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                "Once daily",
                                                style: _7questionvalue == -1 ||
                                                        _7questionvalue == 1 ||
                                                        _7questionvalue == 2
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _7questionvalue,
                                      onChanged: _handle7questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _7questionvalue == -1 ||
                                                _7questionvalue == 0 ||
                                                _7questionvalue == 2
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                "Once in 2 days",
                                                style: _7questionvalue == -1 ||
                                                        _7questionvalue == 0 ||
                                                        _7questionvalue == 2
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                              ),
                                            ),
                                          ]),
                                    ),
                                  ]),
                            ],
                          ),
                          Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                new Radio(
                                  value: 2,
                                  groupValue: _7questionvalue,
                                  onChanged: _handle7questionchanges,
                                ),
                                new Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: _7questionvalue == -1 ||
                                            _7questionvalue == 0 ||
                                            _7questionvalue == 1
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
                                              vertical: 2, horizontal: 8),
                                          child: Text(
                                            "Not changing",
                                            style: _7questionvalue == -1 ||
                                                    _7questionvalue == 0 ||
                                                    _7questionvalue == 1
                                                ? new TextStyle(
                                                    fontSize: 16.0,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    color: Colors.black)
                                                : new TextStyle(
                                                    fontSize: 16.0,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white),
                                          ),
                                        ),
                                      ]),
                                ),
                              ]),
                        ],
                      ),
                    ),

                    //question 8
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "8. Biomedical waste management(Segregation and Disposal done every day).",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _8questionvalue,
                                      onChanged: _handle8questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _8questionvalue == -1 ||
                                                _8questionvalue == 1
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _8questionvalue == -1 ||
                                                        _8questionvalue == 1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _8questionvalue,
                                      onChanged: _handle8questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _8questionvalue == -1 ||
                                                _8questionvalue == 0
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _8questionvalue == -1 ||
                                                        _8questionvalue == 0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                              ),
                                            ),
                                          ]),
                                    ),
                                  ]),
                            ],
                          )
                        ],
                      ),
                    ),

                    //question 9
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "9. Is Clean drinking water available for all patients).",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _9questionvalue,
                                      onChanged: _handle9questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _9questionvalue == -1 ||
                                                _9questionvalue == 1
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _9questionvalue == -1 ||
                                                        _9questionvalue == 1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _9questionvalue,
                                      onChanged: _handle9questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _9questionvalue == -1 ||
                                                _9questionvalue == 0
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _9questionvalue == -1 ||
                                                        _9questionvalue == 0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                              ),
                                            ),
                                          ]),
                                    ),
                                  ]),
                            ],
                          )
                        ],
                      ),
                    ),

                    //question 10
                    Container(
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.blue[100],
                      ),
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.only(left: 15.0),
                      height: 50.0,
                      // color: Colors.grey[200],
                      child: Text('10. Food Supply', style: style17QName),
                    ),

                    //question 10 sub 1
                    Container(
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.blue[50],
                      ),
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.only(left: 15.0),
                      height: 50.0,
                      // color: Colors.grey[200],
                      child: Text('Maintaining timing', style: style17QName),
                    ),

                    //question 10 sub1 i
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "i. Break fast (08:00 AM to 08:30 AM).",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _10sub1iquestionvalue,
                                      onChanged: _handle10sub1iquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _10sub1iquestionvalue == -1 ||
                                                _10sub1iquestionvalue == 1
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _10sub1iquestionvalue ==
                                                            -1 ||
                                                        _10sub1iquestionvalue ==
                                                            1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _10sub1iquestionvalue,
                                      onChanged: _handle10sub1iquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _10sub1iquestionvalue == -1 ||
                                                _10sub1iquestionvalue == 0
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _10sub1iquestionvalue ==
                                                            -1 ||
                                                        _10sub1iquestionvalue ==
                                                            0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                              ),
                                            ),
                                          ]),
                                    ),
                                  ]),
                            ],
                          )
                        ],
                      ),
                    ),

                    //question 10 sub1 ii
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text("ii. Lunch (01:00 PM to 02:00 PM).",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _10sub1iiquestionvalue,
                                      onChanged: _handle10sub1iiquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _10sub1iiquestionvalue == -1 ||
                                                _10sub1iiquestionvalue == 1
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _10sub1iiquestionvalue ==
                                                            -1 ||
                                                        _10sub1iiquestionvalue ==
                                                            1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _10sub1iiquestionvalue,
                                      onChanged: _handle10sub1iiquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _10sub1iiquestionvalue == -1 ||
                                                _10sub1iiquestionvalue == 0
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _10sub1iiquestionvalue ==
                                                            -1 ||
                                                        _10sub1iiquestionvalue ==
                                                            0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                              ),
                                            ),
                                          ]),
                                    ),
                                  ]),
                            ],
                          )
                        ],
                      ),
                    ),

                    //question 10 sub1 iii
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text("iii. Dinner (07:00 PM to 07:30 PM).",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _10sub1iiiquestionvalue,
                                      onChanged:
                                          _handle10sub1iiiquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _10sub1iiiquestionvalue == -1 ||
                                                _10sub1iiiquestionvalue == 1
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _10sub1iiiquestionvalue ==
                                                            -1 ||
                                                        _10sub1iiiquestionvalue ==
                                                            1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _10sub1iiiquestionvalue,
                                      onChanged:
                                          _handle10sub1iiiquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _10sub1iiiquestionvalue == -1 ||
                                                _10sub1iiiquestionvalue == 0
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _10sub1iiiquestionvalue ==
                                                            -1 ||
                                                        _10sub1iiiquestionvalue ==
                                                            0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                              ),
                                            ),
                                          ]),
                                    ),
                                  ]),
                            ],
                          )
                        ],
                      ),
                    ),

                    //question 10 sub 2
                    Container(
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.blue[50],
                      ),
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.only(left: 15.0),
                      height: 50.0,
                      // color: Colors.grey[200],
                      child: Text('Good Quality and Quantity',
                          style: style17QName),
                    ),

                    //question 10 sub2 i
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "i. Break fast (08:00 AM to 08:30 AM).",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _10sub2iquestionvalue,
                                      onChanged: _handle10sub2iquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _10sub2iquestionvalue == -1 ||
                                                _10sub2iquestionvalue == 1 ||
                                                _10sub2iquestionvalue == 2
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
                                                "Good",
                                                style: _10sub2iquestionvalue == -1 ||
                                                        _10sub2iquestionvalue ==
                                                            1 ||
                                                        _10sub2iquestionvalue ==
                                                            2
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _10sub2iquestionvalue,
                                      onChanged: _handle10sub2iquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _10sub2iquestionvalue == -1 ||
                                                _10sub2iquestionvalue == 0 ||
                                                _10sub2iquestionvalue == 2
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
                                                "Average",
                                                style: _10sub2iquestionvalue == -1 ||
                                                        _10sub2iquestionvalue ==
                                                            0 ||
                                                        _10sub2iquestionvalue ==
                                                            2
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                              ),
                                            ),
                                          ]),
                                    ),
                                  ]),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: <Widget>[
                                    new Radio(
                                      value: 2,
                                      groupValue: _10sub2iquestionvalue,
                                      onChanged: _handle10sub2iquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _10sub2iquestionvalue == -1 ||
                                                _10sub2iquestionvalue == 0 ||
                                                _10sub2iquestionvalue == 1
                                            ? Colors.white
                                            : Colors.red,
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
                                                "Bad",
                                                style: _10sub2iquestionvalue == -1 ||
                                                        _10sub2iquestionvalue ==
                                                            0 ||
                                                        _10sub2iquestionvalue ==
                                                            1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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

                    //question 10 sub2 ii
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text("ii. Lunch (01:00 PM to 02:00 PM).",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _10sub2iiquestionvalue,
                                      onChanged: _handle10sub2iiquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _10sub2iiquestionvalue == -1 ||
                                                _10sub2iiquestionvalue == 1 ||
                                                _10sub2iiquestionvalue == 2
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
                                                "Good",
                                                style: _10sub2iiquestionvalue ==
                                                            -1 ||
                                                        _10sub2iiquestionvalue ==
                                                            1 ||
                                                        _10sub2iiquestionvalue ==
                                                            2
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _10sub2iiquestionvalue,
                                      onChanged: _handle10sub2iiquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _10sub2iiquestionvalue == -1 ||
                                                _10sub2iiquestionvalue == 0 ||
                                                _10sub2iiquestionvalue == 2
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
                                                "Average",
                                                style: _10sub2iiquestionvalue ==
                                                            -1 ||
                                                        _10sub2iiquestionvalue ==
                                                            0 ||
                                                        _10sub2iiquestionvalue ==
                                                            2
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                              ),
                                            ),
                                          ]),
                                    ),
                                  ]),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: <Widget>[
                                    new Radio(
                                      value: 2,
                                      groupValue: _10sub2iiquestionvalue,
                                      onChanged: _handle10sub2iiquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _10sub2iiquestionvalue == -1 ||
                                                _10sub2iiquestionvalue == 0 ||
                                                _10sub2iiquestionvalue == 1
                                            ? Colors.white
                                            : Colors.red,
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
                                                "Bad",
                                                style: _10sub2iiquestionvalue ==
                                                            -1 ||
                                                        _10sub2iiquestionvalue ==
                                                            0 ||
                                                        _10sub2iiquestionvalue ==
                                                            1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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

                    //question 10 sub2 iii
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text("iii. Dinner (07:00 PM to 07:30 PM).",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _10sub2iiiquestionvalue,
                                      onChanged:
                                          _handle10sub2iiiquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _10sub2iiiquestionvalue == -1 ||
                                                _10sub2iiiquestionvalue == 1 ||
                                                _10sub2iiiquestionvalue == 2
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
                                                "Good",
                                                style: _10sub2iiiquestionvalue ==
                                                            -1 ||
                                                        _10sub2iiiquestionvalue ==
                                                            1 ||
                                                        _10sub2iiiquestionvalue ==
                                                            2
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _10sub2iiiquestionvalue,
                                      onChanged:
                                          _handle10sub2iiiquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _10sub2iiiquestionvalue == -1 ||
                                                _10sub2iiiquestionvalue == 0 ||
                                                _10sub2iiiquestionvalue == 2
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
                                                "Average",
                                                style: _10sub2iiiquestionvalue ==
                                                            -1 ||
                                                        _10sub2iiiquestionvalue ==
                                                            0 ||
                                                        _10sub2iiiquestionvalue ==
                                                            2
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                              ),
                                            ),
                                          ]),
                                    ),
                                  ]),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: <Widget>[
                                    new Radio(
                                      value: 2,
                                      groupValue: _10sub2iiiquestionvalue,
                                      onChanged:
                                          _handle10sub2iiiquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _10sub2iiiquestionvalue == -1 ||
                                                _10sub2iiiquestionvalue == 0 ||
                                                _10sub2iiiquestionvalue == 1
                                            ? Colors.white
                                            : Colors.red,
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
                                                "Bad",
                                                style: _10sub2iiiquestionvalue ==
                                                            -1 ||
                                                        _10sub2iiiquestionvalue ==
                                                            0 ||
                                                        _10sub2iiiquestionvalue ==
                                                            1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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

                    //question 11
                    Container(
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.blue[100],
                      ),
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.only(left: 15.0),
                      height: 50.0,
                      // color: Colors.grey[200],
                      child: Text('11. Help desk', style: style17QName),
                    ),

                    //question 11a
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child:
                                  Text("a. Available.", style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _11aquestionvalue,
                                      onChanged: _handle11aquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _11aquestionvalue == -1 ||
                                                _11aquestionvalue == 1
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _11aquestionvalue ==
                                                            -1 ||
                                                        _11aquestionvalue == 1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _11aquestionvalue,
                                      onChanged: _handle11aquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _11aquestionvalue == -1 ||
                                                _11aquestionvalue == 0
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _11aquestionvalue ==
                                                            -1 ||
                                                        _11aquestionvalue == 0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                              ),
                                            ),
                                          ]),
                                    ),
                                  ]),
                            ],
                          )
                        ],
                      ),
                    ),

                    //question 11b
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text("b. Computer facility.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _11bquestionvalue,
                                      onChanged: _handle11bquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _11bquestionvalue == -1 ||
                                                _11bquestionvalue == 1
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _11bquestionvalue ==
                                                            -1 ||
                                                        _11bquestionvalue == 1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _11bquestionvalue,
                                      onChanged: _handle11bquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _11bquestionvalue == -1 ||
                                                _11bquestionvalue == 0
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _11bquestionvalue ==
                                                            -1 ||
                                                        _11bquestionvalue == 0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                              ),
                                            ),
                                          ]),
                                    ),
                                  ]),
                            ],
                          )
                        ],
                      ),
                    ),

                    //question 11c
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text("c. Telephone facility.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _11cquestionvalue,
                                      onChanged: _handle11cquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _11cquestionvalue == -1 ||
                                                _11cquestionvalue == 1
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _11cquestionvalue ==
                                                            -1 ||
                                                        _11cquestionvalue == 1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _11cquestionvalue,
                                      onChanged: _handle11cquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _11cquestionvalue == -1 ||
                                                _11cquestionvalue == 0
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _11cquestionvalue ==
                                                            -1 ||
                                                        _11cquestionvalue == 0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                              ),
                                            ),
                                          ]),
                                    ),
                                  ]),
                            ],
                          )
                        ],
                      ),
                    ),

                    //question 12
                    Container(
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.blue[100],
                      ),
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.only(left: 15.0),
                      height: 50.0,
                      // color: Colors.grey[200],
                      child: Text('12. Doctor care', style: style17QName),
                    ),

                    //question 12a
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "a. Specialist doctors visiting patient daily.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _12aquestionvalue,
                                      onChanged: _handle12aquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _12aquestionvalue == -1 ||
                                                _12aquestionvalue == 1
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _12aquestionvalue ==
                                                            -1 ||
                                                        _12aquestionvalue == 1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _12aquestionvalue,
                                      onChanged: _handle12aquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _12aquestionvalue == -1 ||
                                                _12aquestionvalue == 0
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _12aquestionvalue ==
                                                            -1 ||
                                                        _12aquestionvalue == 0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                              ),
                                            ),
                                          ]),
                                    ),
                                  ]),
                            ],
                          )
                        ],
                      ),
                    ),

                    //question 12b
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text("b. Duty doctors working on the day.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.065,
                                      right:
                                          MediaQuery.of(context).size.height *
                                              0.150,
                                      top: MediaQuery.of(context).size.height *
                                          0.005,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.005),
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
                                            MediaQuery.of(context).size.height *
                                                0.015,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.015,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.005),
                                    // color: Colors.white,
                                    child: new TextFormField(
                                      inputFormatters: [
                                        LengthLimitingTextInputFormatter(4),
                                        FilteringTextInputFormatter.allow(
                                            RegExp('[0-9]'))
                                      ],
                                      controller: firstEditTextController,
                                      style: TextStyle(color: Colors.black54),
                                      keyboardType: TextInputType.number,
                                      /* onSaved: (input) => loginRequestModel.password =
                                base64.encode(utf8.encode(input)),*/
                                      validator: (input) => (input?.length ?? 0) < 1 // input.length < 1
                                          ? "Number cannot be Empty"
                                          : null,
                                      // obscureText: hidePassword,
                                      decoration: new InputDecoration(
                                        filled: true,
                                        fillColor: Colors.white,
                                        hintText: "Enter Number*",
                                        hintStyle: TextStyle(
                                            color: Colors.black54,
                                            fontWeight: FontWeight.bold),
                                        /*focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5.0),
                              ),*/
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    //question 12c
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "c. Timely surgery / treatment by the hospital without delay.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _12cquestionvalue,
                                      onChanged: _handle12cquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _12cquestionvalue == -1 ||
                                                _12cquestionvalue == 1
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _12cquestionvalue ==
                                                            -1 ||
                                                        _12cquestionvalue == 1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _12cquestionvalue,
                                      onChanged: _handle12cquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _12cquestionvalue == -1 ||
                                                _12cquestionvalue == 0
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _12cquestionvalue ==
                                                            -1 ||
                                                        _12cquestionvalue == 0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.white),
                                              ),
                                            ),
                                          ]),
                                    ),
                                  ]),
                            ],
                          )
                        ],
                      ),
                    ),

                    //question 12d
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "d. Discharge counselling and follow-up advise given to patients by Doctor.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _12dquestionvalue,
                                      onChanged: _handle12dquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _12dquestionvalue == -1 ||
                                                _12dquestionvalue == 1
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _12dquestionvalue ==
                                                            -1 ||
                                                        _12dquestionvalue == 1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _12dquestionvalue,
                                      onChanged: _handle12dquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _12dquestionvalue == -1 ||
                                                _12dquestionvalue == 0
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _12dquestionvalue ==
                                                            -1 ||
                                                        _12dquestionvalue == 0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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

                    //question 13
                    Container(
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.blue[100],
                      ),
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.only(left: 15.0),
                      height: 50.0,
                      // color: Colors.grey[200],
                      child: Text('13. Nursing care', style: style17QName),
                    ),

                    //question 13a
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "a. Number of nurses working on the day.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height *
                                          0.065,
                                      right:
                                          MediaQuery.of(context).size.height *
                                              0.150,
                                      top: MediaQuery.of(context).size.height *
                                          0.005,
                                      bottom:
                                          MediaQuery.of(context).size.height *
                                              0.005),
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
                                            MediaQuery.of(context).size.height *
                                                0.015,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.015,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.005),
                                    // color: Colors.white,
                                    child: new TextFormField(
                                      inputFormatters: [
                                        LengthLimitingTextInputFormatter(4),
                                        FilteringTextInputFormatter.allow(
                                            RegExp('[0-9]'))
                                      ],
                                      controller: secondEditTextController,
                                      style: TextStyle(color: Colors.black54),
                                      keyboardType: TextInputType.number,
                                      /* onSaved: (input) => loginRequestModel.password =
                                base64.encode(utf8.encode(input)),*/
                                      validator: (input) => (input?.length ?? 0) < 1//input.length < 1
                                          ? "Number cannot be Empty"
                                          : null,
                                      // obscureText: hidePassword,
                                      decoration: new InputDecoration(
                                        filled: true,
                                        fillColor: Colors.white,
                                        hintText: "Enter Number*",
                                        hintStyle: TextStyle(
                                            color: Colors.black54,
                                            fontWeight: FontWeight.bold),
                                        /*focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5.0),
                              ),*/
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    //question 13b
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "b. Timely medication dispensing to the patient.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _13bquestionvalue,
                                      onChanged: _handle13bquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _13bquestionvalue == -1 ||
                                                _13bquestionvalue == 1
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _13bquestionvalue ==
                                                            -1 ||
                                                        _13bquestionvalue == 1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _13bquestionvalue,
                                      onChanged: _handle13bquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _13bquestionvalue == -1 ||
                                                _13bquestionvalue == 0
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _13bquestionvalue ==
                                                            -1 ||
                                                        _13bquestionvalue == 0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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

                    //question 13c
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "c. Discharge process finished in a timely manner.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _13cquestionvalue,
                                      onChanged: _handle13cquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _13cquestionvalue == -1 ||
                                                _13cquestionvalue == 1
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _13cquestionvalue ==
                                                            -1 ||
                                                        _13cquestionvalue == 1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _13cquestionvalue,
                                      onChanged: _handle13cquestionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _13cquestionvalue == -1 ||
                                                _13cquestionvalue == 0
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _13cquestionvalue ==
                                                            -1 ||
                                                        _13cquestionvalue == 0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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

                    //question 14
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "14. Quality medicines dispensed to the patient (Verification of branded / branded generics, free samples, expiry date).",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _14questionvalue,
                                      onChanged: _handle14questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _14questionvalue == -1 ||
                                                _14questionvalue == 1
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _14questionvalue == -1 ||
                                                        _14questionvalue == 1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _14questionvalue,
                                      onChanged: _handle14questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _14questionvalue == -1 ||
                                                _14questionvalue == 0
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _14questionvalue == -1 ||
                                                        _14questionvalue == 0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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

                    //question 15
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "15. Discharge medications given to patients for ten days.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _15questionvalue,
                                      onChanged: _handle15questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _15questionvalue == -1 ||
                                                _15questionvalue == 1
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _15questionvalue == -1 ||
                                                        _15questionvalue == 1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _15questionvalue,
                                      onChanged: _handle15questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _15questionvalue == -1 ||
                                                _15questionvalue == 0
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _15questionvalue == -1 ||
                                                        _15questionvalue == 0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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

                    //question 16
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "16. Transport allowance paid to petient as per their residence.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _16questionvalue,
                                      onChanged: _handle16questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _16questionvalue == -1 ||
                                                _16questionvalue == 1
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _16questionvalue == -1 ||
                                                        _16questionvalue == 1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _16questionvalue,
                                      onChanged: _handle16questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _16questionvalue == -1 ||
                                                _16questionvalue == 0
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _16questionvalue == -1 ||
                                                        _16questionvalue == 0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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

                    //question 17
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                                  EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "17. Handing over of Aarogya Aasara letter and acknowledgement given to patient.",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: <Widget>[
                                    new Radio(
                                      value: 0,
                                      groupValue: _17questionvalue,
                                      onChanged: _handle17questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _17questionvalue == -1 ||
                                                _17questionvalue == 1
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
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'Yes',
                                                style: _17questionvalue == -1 ||
                                                        _17questionvalue == 1
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                      value: 1,
                                      groupValue: _17questionvalue,
                                      onChanged: _handle17questionchanges,
                                    ),
                                    new Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: _17questionvalue == -1 ||
                                                _17questionvalue == 0
                                            ? Colors.white
                                            : Colors.red,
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
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 2, horizontal: 8),
                                              child: Text(
                                                'No',
                                                style: _17questionvalue == -1 ||
                                                        _17questionvalue == 0
                                                    ? new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black)
                                                    : new TextStyle(
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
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

                    Visibility(
                      visible: Currenttimevalue == "15" ||
                              Currenttimevalue == "16" ||
                              Currenttimevalue == "17" ||
                              Currenttimevalue == "18" ||
                              Currenttimevalue == "19"
                          ? false
                          : true,
                      child: Container(
                          margin: EdgeInsets.only(
                              top: 5, left: 15, right: 10, bottom: 5),
                          child: Text(
                              "Submission allowed only Between 3PM to 8PM. ",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  // fontWeight: FontWeight.bold,
                                  color: Colors.redAccent,
                                  fontSize: 20))),
                      // color: Colors.deepPurple, fontSize: 16))),
                    ),

                    Visibility(
                      visible: duedatename == "Updated" ? false : true,
                      child: Visibility(
                        visible: /*Currenttimevalue == "09" ||
                                Currenttimevalue == "10" ||
                                Currenttimevalue == "11" ||
                                Currenttimevalue == "12" ||
                                Currenttimevalue == "13" ||
                                Currenttimevalue == "14" ||*/

                                // remove above, thats only for testing purpose
                                Currenttimevalue == "15" ||
                                Currenttimevalue == "16" ||
                                Currenttimevalue == "17" ||
                                Currenttimevalue == "18" ||
                                Currenttimevalue == "19"
                            ? true
                            : false,
                        child: Container(
                          margin: EdgeInsets.symmetric(
                              vertical: 30,
                              horizontal:
                                  MediaQuery.of(context).size.height * 0.132),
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
                          alignment: Alignment.center,
                          padding: const EdgeInsets.only(left: 0.0),
                          height: MediaQuery.of(context).size.height * 0.070,
                          // child: FlatButton(
                          //   onPressed: () async {
                          //     validateentriesatsubmit();
                          //   },
                          //   child: Text("SUBMIT",
                          //       textAlign: TextAlign.center,
                          //       style: TextStyle(
                          //           color: Colors.white, fontSize: 18)),
                          // ),
                          child: TextButton(
                            onPressed: () async {
                              validateentriesatsubmit();
                            },

                            child: Text(
                              "SUBMIT",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                              ),
                            ),
                          ),

                        ),
                      ),
                    ),
                  ],
                ),
              );





            } else if (snapshot.hasError) {
              customalert.showError(context);
              return Container();
            }
            return Center(child: CircularProgressIndicator());
          },
        ),
      ),






    );
  }

  void validateentriesatsubmit() {
    connectivityservice.checkconnectivity().then((intenet) {
      if (intenet != null && intenet) {
        if (_1questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 1st Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_2questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 2nd Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_3questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 3rd Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_4questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 4th Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_5questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 5th Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_6questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 6th Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_7questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 7th Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_8questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 8th Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_9questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 9th Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_10sub1iquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 10th Sub1 i Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_10sub1iiquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 10th Sub1 ii Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_10sub1iiiquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 10th Sub1 iii Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_10sub2iquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 10th Sub2 i Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_10sub2iiquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 10th Sub2 ii Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_10sub2iiiquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 10th Sub2 iii Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_11aquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 11th a Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_11bquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 11th b Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_11cquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 11th c Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_12aquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 12th a Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (firstEditTextController.text.length <= 0) {
          Fluttertoast.showToast(
              msg: 'Please select 12th b Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (int.parse(firstEditTextController.text) < 1) {
          Fluttertoast.showToast(msg: 'Doctors working on day should be minimum 1',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_12cquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 12th c Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_12dquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 12th d Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (secondEditTextController.text.length <= 0) {
          Fluttertoast.showToast(
              msg: 'Please select 13th a Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (int.parse(secondEditTextController.text) < 1) {
          Fluttertoast.showToast(msg: 'Nurses working on day should be minimum 1',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_13bquestionvalue == -1) {
          Fluttertoast.showToast(msg: 'Please select 13th b Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_13cquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 13th c Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_14questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 14th Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_15questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 15th Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_16questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 16th Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_17questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 17th Questions ',
              toastLength: Toast.LENGTH_SHORT);
        } else {
          /*  Fluttertoast.showToast(
              msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);*/

          connectivityservice.checkconnectivity().then((intenet) async {
            if (intenet != null && intenet) {


                user = await apiService.submitform(hospitalidname ?? ": Last Updated",
                  _1questionvaluesend ?? "",
                  _2questionvaluesend ?? "",
                  _3questionvaluesend ?? "",
                  _4questionvaluesend ?? "",
                  _5questionvaluesend ?? "",
                  _6questionvaluesend ?? "",
                  _7questionvaluesend ?? "",
                  _8questionvaluesend ?? "",
                  _9questionvaluesend ?? "",
                  _10sub1iquestionvaluesend ?? "",
                  _10sub1iiquestionvaluesend ?? "",
                  _10sub1iiiquestionvaluesend ?? "",
                  _10sub2iquestionvaluesend ?? "",
                  _10sub2iiquestionvaluesend ?? "",
                  _10sub2iiiquestionvaluesend ?? "",
                  _11aquestionvaluesend ?? "",
                  _11bquestionvaluesend ?? "",
                  _11cquestionvaluesend ?? "",
                  _12aquestionvaluesend ?? "",
                  _12cquestionvaluesend ?? "",
                  _12dquestionvaluesend ?? "",
                  _13bquestionvaluesend ?? "",
                  _13cquestionvaluesend ?? "",
                  _14questionvaluesend ?? "",
                  _15questionvaluesend ?? "",
                  _16questionvaluesend ?? "",
                  _17questionvaluesend ?? "",
                  firstEditTextController.text,
                  secondEditTextController.text);
              /*// below for default values
              final String user = await apiService.submitform(hospitalidname);*/
              if (user!.code! == 200) {
                // Fluttertoast.showToast(msg: user.message, toastLength: Toast.LENGTH_SHORT);

                final snackBar = SnackBar(
                  duration: const Duration(minutes: 5),
                  behavior: SnackBarBehavior.floating,
                  content: Text(user!.message ?? '' ,  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.normal,
                    fontSize:   MediaQuery.of(context).size.height * 0.024,
                  ),),
                  action: SnackBarAction(
                    label:"OK",
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                        builder: (BuildContext context) => NavigationHomeScreen("QualityAssessment"),), (Route route) => false,);
                    },
                  ),
                );

                ScaffoldMessenger.of(context).showSnackBar(snackBar);

              }else if(user!.code == 401){
                customalert.showError(context);
                return Container();
              }else {
                Fluttertoast.showToast(msg: user!.message ?? '', toastLength: Toast.LENGTH_SHORT);
              }



            } else {
              // No-Internet Case
              final snackBar = SnackBar(content: Text("No Internet, Check Connectivity!"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }


          });
          /*  FutureBuilder<GetSpecialitiesMain>(
              future: apiService.getSpecialitylist(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {

                  Fluttertoast.showToast(msg: 'API Success', toastLength: Toast.LENGTH_LONG);
                  specialitieslistmain = snapshot.data.getspecialities;
                  return Center(child: CircularProgressIndicator());
                  for (int i = 0; i <
                      snapshot.data.getspecialities.length; i++) {
                    getspecialities = specialitieslistmain[i];
                  }
                }

                return Center(child: CircularProgressIndicator());

              });*/

        }
      } else {
        // No-Internet Case
        final snackBar =
            SnackBar(content: Text("No Internet, Check Connectivity!"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }
}
