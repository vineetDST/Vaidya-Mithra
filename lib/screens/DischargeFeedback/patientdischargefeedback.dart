import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ysr_mithra/models/disfeedlistnew.dart';
import 'package:ysr_mithra/screens/DischargeFeedback/patientdischargefeedbacksubmit.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';

class DischargePatientScreen extends StatefulWidget {
  @override
  _DischargePatientScreenState createState() => _DischargePatientScreenState();
}

class _DischargePatientScreenState extends State<DischargePatientScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  APIService apiService = new APIService();
  ConnectivityService connectivityservice = new ConnectivityService();
  TextEditingController CaseNumberEditTextController = TextEditingController();
  TextEditingController searchEditTextController = TextEditingController();
  ExceptionHandle excep = ExceptionHandle();
  CustomAlert customalert = new CustomAlert();
  String? ErrorMessage;


  List<DistFeedList> getdisfeedlist = [];

  List<DistFeedList> getdisfeedlistforaftersearch = [];
  List<DistFeedList> displayfinallistmainaftersearch = [];

  // Not Used
  DistFeedList displayfinallist = new DistFeedList();

  ProgressDialog? progressDialog;
  String? errormessage;

  int loadmoreval = 0;



  @override
  void initState() {
    super.initState();
     getSharedPrefs();
  }



  Future getSharedPrefs() async {
    DoAPICallForPatientDischargeFeedback();
  }


  void filterSearchResults(String query) {
     displayfinallistmainaftersearch.clear();
    if (query.isNotEmpty) {

      for (int i = 0; i < getdisfeedlistforaftersearch.length; i++) {
        displayfinallist = getdisfeedlistforaftersearch[i];
        // if (displayfinallist.hospName.toLowerCase().contains(query.toLowerCase())   || displayfinallist.specialityName.toLowerCase().contains(query.toLowerCase())   ) {

        if ((displayfinallist?.patientName ?? '').toLowerCase().contains(query.toLowerCase())   ) {

          setState(() {
            displayfinallistmainaftersearch.add(getdisfeedlistforaftersearch[i]);
            int i1 = displayfinallistmainaftersearch.length;
            int i2 = displayfinallistmainaftersearch.length;
          });
        }





      }

    } else {
      for (int i = 0; i < getdisfeedlistforaftersearch.length; i++) {
        setState(() {
          displayfinallistmainaftersearch.add(getdisfeedlistforaftersearch[i]);
        });
      }
    }
  }






  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    // FocusScope.of(context).requestFocus(new FocusNode());
    progressDialog = ProgressDialog(context: context, barrierDismissible: false);

    return
      Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text("Discharge Patients Feedback"), centerTitle: true ,titleTextStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
          ]),
      body:  Material(
          child:




          /*FutureBuilder<dynamic>(
            future: apiService.getReferralCaseList(),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                try {
                  if (snapshot.data.getreferredcaselist.isEmpty) {
                    getreferredcases = snapshot.data;
                    getreferredcaseslist = getreferredcases.getreferredcaselist;

                    for (int i = 0; i < getreferredcaseslist.length; i++) {
                        displayfinallistmainaftersearch.add(getreferredcaseslist[i]);
                    }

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
                for (int i = 0; i < getreferredcaseslist.length; i++) {
                  displayfinallistmainaftersearch.add(getreferredcaseslist[i]);
                }



                return */







                  Container(
                  color: Colors.white,
                  child: ListView(
                    children: <Widget>[

                      Container(
                        padding:  EdgeInsets.symmetric(horizontal:  MediaQuery.of(context).size.height * 0.007, vertical: 0.0),
                        child: Card(
                          child: Container(
                            child: TextFormField(
                              autofocus: false,
                              controller: searchEditTextController,
                              inputFormatters:[LengthLimitingTextInputFormatter(15), FilteringTextInputFormatter.allow(RegExp('[a-zA-Z0-9 ]'))],
                              keyboardType: TextInputType.text,
                              onChanged: (value) {
                                print('First text field: $value');

                                // filterSearchResults(value);

                                setState(() {
                                     filterSearchResults(value);
                                  });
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
                                  itemCount: displayfinallistmainaftersearch.length,
                                  itemBuilder: (BuildContext context, int index) {
                                    DistFeedList getdetails = displayfinallistmainaftersearch[index];



                                    return
                                      new InkWell(
                                        onTap: (){

                                        /*  Navigator.of(context).pushReplacement(
                                            MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return PatientDischargeFeedbackSubmit(getdetails.hospId);
                                              },
                                            ),
                                          );*/


                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return PatientDischargeFeedbackSubmit(displayfinallistmainaftersearch[index].hospId ?? '');
                                              },
                                            ),
                                          );



                                         /* Navigator.push(
                                            context,
                                            MaterialPageRoute(builder: (context) =>  PatientDischargeFeedbackSubmit(getdetails.hospId)),
                                          );*/


                                        /*  Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return PatientDischargeFeedbackSubmit(getdetails.hospId);
                                              },
                                            ),
                                          );*/





                                        },
                                        child:

                                        Container(
                                          padding: EdgeInsets.only(
                                              left: MediaQuery.of(context).size.height * 0.00,
                                              right: MediaQuery.of(context).size.height * 0.00,
                                              bottom: MediaQuery.of(context).size.height * 0.00,
                                              top: MediaQuery.of(context).size.height * 0.003),
                                          color: Colors.grey[300],
                                          child: Card(
                                            color: Colors.grey[300],
                                            // color: Colors.blueGrey[50],
                                            // color:    [Colors.green[400], Colors.green[300]],BoxDecoration
                                            child:
                                            Container(
                                              // color: Colors.white,

                                              decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: Colors.red[100]!,
                                                    //                   <--- border color
                                                    width: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                        0.003,
                                                  ),
                                                  borderRadius: BorderRadius.circular(10),
                                                  gradient: LinearGradient(
                                                      begin: Alignment.centerLeft,
                                                      end: Alignment.centerRight,
                                                      stops: [0.5, 0.9],
                                                      colors: [Colors.white, Colors.white])),
                                              margin:EdgeInsets.only(
                                                  left: MediaQuery.of(context).size.height * 0.00,
                                                  right: MediaQuery.of(context).size.height * 0.00,
                                                  bottom: MediaQuery.of(context).size.height * 0.003,
                                                  top: MediaQuery.of(context).size.height * 0.003),
                                              padding: EdgeInsets.only(
                                                  left: MediaQuery.of(context).size.height * 0.005,
                                                  right: MediaQuery.of(context).size.height * 0.005,
                                                  bottom: MediaQuery.of(context).size.height * 0.005,
                                                  top: MediaQuery.of(context).size.height * 0.005),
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
                                                      child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: <Widget>[
                                                            Container(
                                                              padding: EdgeInsets.only(
                                                                  left: MediaQuery.of(context).size.height * 0.00,
                                                                  right: 0,
                                                                  top: MediaQuery.of(context).size.height * 0.0,
                                                                  bottom: MediaQuery.of(context).size.height * 0.00),
                                                              child: Row(
                                                                // mainAxisSize: MainAxisSize.max,
                                                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: <Widget>[
                                                                    Expanded(
                                                                      flex: 1,
                                                                      child:
                                                                      Column(
                                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                                          children: <Widget>[
                                                                            Container(padding: EdgeInsets.only(
                                                                                left: MediaQuery.of(context).size.height * 0.00,
                                                                                right: MediaQuery.of(context).size.height * 0.005,
                                                                                top: MediaQuery.of(context).size.height * 0.0,
                                                                                bottom: MediaQuery.of(context).size.height * 0.005),
                                                                              child:
                                                                              Text( "Patient ID",
                                                                                style: TextStyle(
                                                                                  // color: Colors.blue[600],
                                                                                    color: Colors.black38,
                                                                                    fontWeight: FontWeight.bold,
                                                                                    fontSize: MediaQuery.of(context)
                                                                                        .size
                                                                                        .height *
                                                                                        0.024),
                                                                              ),

                                                                            ),
                                                                          ]
                                                                      ),
                                                                    ),

                                                                    Expanded(
                                                                      flex: 1,
                                                                      child:
                                                                      Column(
                                                                          mainAxisAlignment: MainAxisAlignment.end,
                                                                          crossAxisAlignment: CrossAxisAlignment.end,
                                                                          children: <Widget>[

                                                                            Container(padding: EdgeInsets.only(
                                                                                left: MediaQuery.of(context).size.height * 0.00,
                                                                                right: MediaQuery.of(context).size.height * 0.005,
                                                                                top: MediaQuery.of(context).size.height * 0.0,
                                                                                bottom: MediaQuery.of(context).size.height * 0.005),
                                                                              child:
                                                                              Text( "Case ID",
                                                                                style: TextStyle(
                                                                                  // color: Colors.blue[600],
                                                                                    color: Colors.black38,
                                                                                    fontWeight: FontWeight.bold,
                                                                                    fontSize: MediaQuery.of(context)
                                                                                        .size
                                                                                        .height *
                                                                                        0.024),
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
                                                          left: MediaQuery.of(context).size.height * 0.005,
                                                          right: MediaQuery.of(context).size.height * 0.005,
                                                          top: MediaQuery.of(context).size.height * 0.00,
                                                          bottom: MediaQuery.of(context).size.height * 0.0),
                                                      width: double.infinity,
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
                                                                // mainAxisSize: MainAxisSize.max,
                                                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: <Widget>[
                                                                    Expanded(
                                                                      flex: 1,
                                                                      child:
                                                                      Column(
                                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                                          children: <Widget>[
                                                                            Container(padding: EdgeInsets.only(
                                                                                left: MediaQuery.of(context).size.height * 0.00,
                                                                                right: MediaQuery.of(context).size.height * 0.005,
                                                                                top: MediaQuery.of(context).size.height * 0.0,
                                                                                bottom: MediaQuery.of(context).size.height * 0.005),
                                                                              child:
                                                                              Text(  getdetails.patientId !=
                                                                                  null
                                                                                  ? "${getdetails.patientId}"
                                                                                  : "Patient Id",
                                                                                style: TextStyle(
                                                                                  // color: Colors.blue[600],
                                                                                    color: Colors.black87,
                                                                                    fontWeight: FontWeight.bold,
                                                                                    fontSize: MediaQuery.of(context)
                                                                                        .size
                                                                                        .height *
                                                                                        0.026),
                                                                              ),

                                                                            ),
                                                                          ]
                                                                      ),
                                                                    ),

                                                                    Expanded(
                                                                      flex: 1,
                                                                      child:
                                                                      Column(
                                                                          mainAxisAlignment: MainAxisAlignment.end,
                                                                          crossAxisAlignment: CrossAxisAlignment.end,
                                                                          children: <Widget>[

                                                                            Container(padding: EdgeInsets.only(
                                                                                left: MediaQuery.of(context).size.height * 0.00,
                                                                                right: MediaQuery.of(context).size.height * 0.005,
                                                                                top: MediaQuery.of(context).size.height * 0.0,
                                                                                bottom: MediaQuery.of(context).size.height * 0.005),
                                                                              child:
                                                                              Text( getdetails.caseId !=
                                                                                  null
                                                                                  ? "${getdetails.caseId}"
                                                                                  : "Case Id",
                                                                                style: TextStyle(
                                                                                  // color: Colors.blue[600],
                                                                                    color: Colors.black87,
                                                                                    fontWeight: FontWeight.bold,
                                                                                    fontSize: MediaQuery.of(context)
                                                                                        .size
                                                                                        .height *
                                                                                        0.026),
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
                                                          left: MediaQuery.of(context).size.height * 0.005,
                                                          right: MediaQuery.of(context).size.height * 0.005,
                                                          top: MediaQuery.of(context).size.height * 0.005,
                                                          bottom: MediaQuery.of(context).size.height * 0.0),
                                                      width: double.infinity,
                                                      child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: <Widget>[
                                                            Container(
                                                              padding: EdgeInsets.only(
                                                                  left: MediaQuery.of(context).size.height * 0.00,
                                                                  right: 0,
                                                                  top: MediaQuery.of(context).size.height * 0.0,
                                                                  bottom: MediaQuery.of(context).size.height * 0.00),
                                                              child: Row(
                                                                // mainAxisSize: MainAxisSize.max,
                                                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: <Widget>[
                                                                    Expanded(
                                                                      flex: 1,
                                                                      child:
                                                                      Column(
                                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                                          children: <Widget>[
                                                                            Container(padding: EdgeInsets.only(
                                                                                left: MediaQuery.of(context).size.height * 0.00,
                                                                                right: MediaQuery.of(context).size.height * 0.005,
                                                                                top: MediaQuery.of(context).size.height * 0.0,
                                                                                bottom: MediaQuery.of(context).size.height * 0.005),
                                                                              child:
                                                                              Text( "Patient Name",
                                                                                style: TextStyle(
                                                                                  // color: Colors.blue[600],
                                                                                    color: Colors.black38,
                                                                                    fontWeight: FontWeight.bold,
                                                                                    fontSize: MediaQuery.of(context)
                                                                                        .size
                                                                                        .height *
                                                                                        0.024),
                                                                              ),

                                                                            ),
                                                                          ]
                                                                      ),
                                                                    ),

                                                                    Expanded(
                                                                      flex: 1,
                                                                      child:
                                                                      Column(
                                                                          mainAxisAlignment: MainAxisAlignment.end,
                                                                          crossAxisAlignment: CrossAxisAlignment.end,
                                                                          children: <Widget>[

                                                                            Container(padding: EdgeInsets.only(
                                                                                left: MediaQuery.of(context).size.height * 0.00,
                                                                                right: MediaQuery.of(context).size.height * 0.005,
                                                                                top: MediaQuery.of(context).size.height * 0.0,
                                                                                bottom: MediaQuery.of(context).size.height * 0.005),
                                                                              child:
                                                                              Text( "Eligibility for Aasara",
                                                                                style: TextStyle(
                                                                                  // color: Colors.blue[600],
                                                                                    color: Colors.black38,
                                                                                    fontWeight: FontWeight.bold,
                                                                                    fontSize: MediaQuery.of(context)
                                                                                        .size
                                                                                        .height *
                                                                                        0.024),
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
                                                          left: MediaQuery.of(context).size.height * 0.005,
                                                          right: MediaQuery.of(context).size.height * 0.005,
                                                          top: MediaQuery.of(context).size.height * 0.00,
                                                          bottom: MediaQuery.of(context).size.height * 0.0),
                                                      width: double.infinity,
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
                                                                // mainAxisSize: MainAxisSize.max,
                                                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: <Widget>[
                                                                    Expanded(
                                                                      flex: 1,
                                                                      child:
                                                                      Column(
                                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                                          children: <Widget>[
                                                                            Container(padding: EdgeInsets.only(
                                                                                left: MediaQuery.of(context).size.height * 0.00,
                                                                                right: MediaQuery.of(context).size.height * 0.005,
                                                                                top: MediaQuery.of(context).size.height * 0.0,
                                                                                bottom: MediaQuery.of(context).size.height * 0.005),
                                                                              child:
                                                                              Text(  getdetails.patientName !=
                                                                                  null
                                                                                  ? "${getdetails.patientName}"
                                                                                  : "Patient Name",
                                                                                style: TextStyle(
                                                                                  // color: Colors.blue[600],
                                                                                    color: Colors.black87,
                                                                                    fontWeight: FontWeight.bold,
                                                                                    fontSize: MediaQuery.of(context)
                                                                                        .size
                                                                                        .height *
                                                                                        0.026),
                                                                              ),

                                                                            ),
                                                                          ]
                                                                      ),
                                                                    ),

                                                                    Expanded(
                                                                      flex: 1,
                                                                      child:
                                                                      Column(
                                                                          mainAxisAlignment: MainAxisAlignment.end,
                                                                          crossAxisAlignment: CrossAxisAlignment.end,
                                                                          children: <Widget>[

                                                                            Container(padding: EdgeInsets.only(
                                                                                left: MediaQuery.of(context).size.height * 0.00,
                                                                                right: MediaQuery.of(context).size.height * 0.005,
                                                                                top: MediaQuery.of(context).size.height * 0.0,
                                                                                bottom: MediaQuery.of(context).size.height * 0.005),
                                                                              child:
                                                                              Text( getdetails.asaraCase == "Y"
                                                                                  ? "YES"
                                                                                  : "NO",
                                                                                style: TextStyle(
                                                                                  // color: Colors.blue[600],
                                                                                    color: Colors.black87,
                                                                                    fontWeight: FontWeight.bold,
                                                                                    fontSize: MediaQuery.of(context)
                                                                                        .size
                                                                                        .height *
                                                                                        0.026),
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
                                                          left: MediaQuery.of(context).size.height * 0.005,
                                                          right: MediaQuery.of(context).size.height * 0.005,
                                                          top: MediaQuery.of(context).size.height * 0.005,
                                                          bottom: MediaQuery.of(context).size.height * 0.0),
                                                      width: double.infinity,
                                                      child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: <Widget>[
                                                            Container(
                                                              padding: EdgeInsets.only(
                                                                  left: MediaQuery.of(context).size.height * 0.00,
                                                                  right: 0,
                                                                  top: MediaQuery.of(context).size.height * 0.0,
                                                                  bottom: MediaQuery.of(context).size.height * 0.00),
                                                              child: Row(
                                                                // mainAxisSize: MainAxisSize.max,
                                                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: <Widget>[
                                                                    Expanded(
                                                                      // flex: 1,
                                                                      child:
                                                                      Column(
                                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                                          children: <Widget>[
                                                                            Container(padding: EdgeInsets.only(
                                                                                left: MediaQuery.of(context).size.height * 0.00,
                                                                                right: MediaQuery.of(context).size.height * 0.005,
                                                                                top: MediaQuery.of(context).size.height * 0.0,
                                                                                bottom: MediaQuery.of(context).size.height * 0.005),
                                                                              child:
                                                                              Text( "Hospital Name",
                                                                                style: TextStyle(
                                                                                  // color: Colors.blue[600],
                                                                                    color: Colors.black38,
                                                                                    fontWeight: FontWeight.bold,
                                                                                    fontSize: MediaQuery.of(context)
                                                                                        .size
                                                                                        .height *
                                                                                        0.024),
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
                                                          left: MediaQuery.of(context).size.height * 0.005,
                                                          right: MediaQuery.of(context).size.height * 0.005,
                                                          top: MediaQuery.of(context).size.height * 0.00,
                                                          bottom: MediaQuery.of(context).size.height * 0.0),
                                                      width: double.infinity,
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
                                                                // mainAxisSize: MainAxisSize.max,
                                                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: <Widget>[
                                                                    Expanded(
                                                                      // flex: 1,
                                                                      child:
                                                                      Column(
                                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                                          children: <Widget>[
                                                                            Container(padding: EdgeInsets.only(
                                                                                left: MediaQuery.of(context).size.height * 0.00,
                                                                                right: MediaQuery.of(context).size.height * 0.005,
                                                                                top: MediaQuery.of(context).size.height * 0.0,
                                                                                bottom: MediaQuery.of(context).size.height * 0.005),
                                                                              child:
                                                                              Text(  getdetails.hospName !=
                                                                                  null
                                                                                  ? "${getdetails.hospName}"
                                                                                  : "Hospital Name",
                                                                                style: TextStyle(
                                                                                  // color: Colors.blue[600],
                                                                                    color: Colors.black87,
                                                                                    fontWeight: FontWeight.bold,
                                                                                    fontSize: MediaQuery.of(context)
                                                                                        .size
                                                                                        .height *
                                                                                        0.026),
                                                                              ),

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
                        displayfinallistmainaftersearch.length > 0 ? true : false ,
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
                                //    loadmoreval = loadmoreval + 1 ;
                                //    DoAPICallForPatientDischargeFeedback();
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
                                    DoAPICallForPatientDischargeFeedback();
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











  void DoAPICallForPatientDischargeFeedback() {

    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {

        progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
            var user = await apiService.getdischargefeedbacklist("$loadmoreval");
            try {
              if (user.getdischargefeedreslist.isNotEmpty) {
                setState(() {
                  getdisfeedlist = user.getdischargefeedreslist;
                  for (int i = 0; i < getdisfeedlist.length; i++) {
                    displayfinallistmainaftersearch.add(getdisfeedlist[i]);
                    getdisfeedlistforaftersearch.add(getdisfeedlist[i]);
                  }
                });
                progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(" Data Found"));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }
            } catch (_) {
              excep = user;
               errormessage = excep.message;
              if (errormessage!.isNotEmpty) {
                progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(errormessage!), backgroundColor: Colors.deepOrange );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }
            }

          // setState(() {
          //   getdisfeedlist = user.getdischargefeedreslist;
          //   for (int i = 0; i < getdisfeedlist.length; i++) {
          //     displayfinallistmainaftersearch.add(getdisfeedlist[i]);
          //     getdisfeedlistforaftersearch.add(getdisfeedlist[i]);
          //
          //   }
          // });
          // progressDialog?.dismiss();
          //
          //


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
