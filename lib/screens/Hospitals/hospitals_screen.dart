import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ysr_mithra/alerts/customhospitalspecialitieslistalert.dart';
import 'package:ysr_mithra/maps/googlemapsmain.dart';
import 'package:ysr_mithra/models/displayfinallist.dart';
import 'package:ysr_mithra/models/displayfinallistmain.dart';
import 'package:ysr_mithra/models/getdistricts.dart';
import 'package:ysr_mithra/models/getdistrictsmain.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysr_mithra/models/getspecialities.dart';
import 'package:ysr_mithra/models/getspecialitiesmain.dart';
import 'package:ysr_mithra/models/hospital_mithra_contactnumber.dart';
import 'package:ysr_mithra/screens/Hospitals/specialities_bloc.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';

import '../../models/GetMandalListMain.dart';

class HospitalScreen extends StatefulWidget {
  @override
  _HospitalScreenState createState() => _HospitalScreenState();
}

class _HospitalScreenState extends State<HospitalScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  ConnectivityService connectivityservice = new ConnectivityService();
  APIService apiService = new APIService();
  TextEditingController searchEditTextController = TextEditingController();
  List<GetDistricts> districtlistmain = [];
  GetDistricts? getdistricts;
  List<GetSpecialities> specialitieslistmain = [];
  GetSpecialities? getspecialities;
  String? myselecteddistrict;
  String? myselectedmandal;
  String? myselectedspeciality;
  String? mystatetype;
  List<GetFinalList> displayfinallistmain = [];
  List<GetFinalList> displayfinallistmainaftersearch = [] ;
  CustomAlert customalertfortoken = new CustomAlert();
  GetFinalList gethospitalsnew = new GetFinalList();
  ExceptionHandle excep = new ExceptionHandle();
  List<MandalMasterList> mandallistmain = [];
  MandalMasterList? gemandallistmain;
  ProgressDialog? progressDialog;
  String? ErrorMessage ;

  List stateList = [
    "Andhra Pradesh",
    "Karnataka",
    "Tamil Nadu",
    "Telangana",
  ];

  // NOT USED
  GetFinalList displayfinallist = new GetFinalList();
  CustomHospitalsSpecialitiesListAlert customalert =
      new CustomHospitalsSpecialitiesListAlert();

  @override
  void initState() {
    super.initState();
  }

  void filterSearchResults(String query) {
    displayfinallistmainaftersearch.clear();
    if (query.isNotEmpty) {
      for (int i = 0; i < displayfinallistmain.length; i++) {
        displayfinallist = displayfinallistmain[i];
        // if (displayfinallist.hospName.toLowerCase().contains(query.toLowerCase())   || displayfinallist.specialityName.toLowerCase().contains(query.toLowerCase())   ) {

        if ((displayfinallist.hospName ?? '')
            .toLowerCase()
            .contains(query.toLowerCase())) {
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

  SpecialitiesBLoC specialitiesBLoC = new SpecialitiesBLoC();

  static Future<void> openMap(double latitude, double longitude) async {
    String googleUrl =
        'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
    if (await canLaunch(googleUrl) != null) {
      await launch(googleUrl);
    } else {
      throw 'Could not open the map.';
    }
  }

  @override
  Widget build(BuildContext context) {

    double screenWidth = MediaQuery.of(context).size.width;
    double scale = MediaQuery.of(context).size.shortestSide;
    SizeConfig().init(context);
    // FocusScope.of(context).requestFocus(new FocusNode());

    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);
    getdistricts = new GetDistricts();
    gemandallistmain = MandalMasterList();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
          title: Text(
            "Hospitals",
            overflow: TextOverflow.ellipsis,
          ),
          centerTitle: true,
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
          ]),
      body: Material(
        child: StreamBuilder<dynamic>(
            stream: specialitiesBLoC.userSpecialities,
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                specialitieslistmain = snapshot.data.getspecialities;
                for (int i = 0; i < snapshot.data.getspecialities.length; i++) {
                  getspecialities = specialitieslistmain[i];
                }

                try {
                  if (snapshot.data.getspecialities.isEmpty) {
                    specialitieslistmain = snapshot.data.getspecialities;
                    for (int i = 0;
                        i < snapshot.data.getspecialities.length;
                        i++) {
                      getspecialities = specialitieslistmain[i];
                    }
                  }
                } catch (_) {
                  excep = snapshot.data;

                  if (excep.message != null) {
                    ErrorMessage = excep.message;
                    Fluttertoast.showToast(
                        msg: ErrorMessage ?? '', toastLength: Toast.LENGTH_LONG);
                    /* final snackBar = SnackBar(content: Text(excep.message));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                  */
                    return Container();
                  } else {
                    customalertfortoken.showError(context);
                    return Container();
                  }
                }

                specialitieslistmain = snapshot.data.getspecialities;
                for (int i = 0; i < snapshot.data.getspecialities.length; i++) {
                  getspecialities = specialitieslistmain[i];
                }

                /*  return Material(
                  child: FutureBuilder<GetDistrictMain>(
                    future: apiService.getdistrictslist(),
                    builder: (context, snapshot) {

                      if (snapshot.hasData) {
                        districtlistmain = snapshot.data.getdistricts;
                        for (int i = 0;
                            i < snapshot.data.getdistricts.length;
                            i++) {
                          getdistricts = districtlistmain[i];
                        }*/

                // REPLACE COLUMN WITH LISTVIEW IF U NEED FULL SCREEN CROLL
                return Column(
                  children: <Widget>[
                    Container(
                      height: SizeConfig.blockSizeVertical * 26,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage("assets/banner_dropdown.png"),
                              fit: BoxFit.cover)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                SizedBox(
                                    height: SizeConfig.blockSizeVertical * 02),
                                Expanded(
                                  flex: 1,
                                  child: Container(
                                    padding: EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.065,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.065,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.005,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.010),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.012),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(spreadRadius: 1),
                                        ],
                                      ),
                                      padding: EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.015,
                                          right: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.015,
                                          top: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.005),
                                      // color: Colors.white,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: <Widget>[
                                          Expanded(
                                            child: DropdownButtonHideUnderline(
                                              child: ButtonTheme(
                                                alignedDropdown: true,
                                                child: DropdownButton<String>(
                                                  isExpanded: true,
                                                  value: mystatetype,
                                                  iconSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.040,
                                                  icon: (null),
                                                  style: TextStyle(
                                                    color: Colors.black54,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022,
                                                  ),
                                                  hint: Text(
                                                    'Select State',
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                  onChanged: (String? newValue) {
                                                    setState(() {
                                                      mystatetype = newValue;
                                                      myselecteddistrict = null;
                                                      myselectedmandal = null;
                                                      myselectedspeciality =
                                                          null;
                                                      displayfinallistmainaftersearch
                                                          .clear();
                                                      DoAPICallForDistSpeci();
                                                      progressDialog?.showMaterial(
                                                          title: "Loading Data",
                                                          message:
                                                              "Please wait");
                                                      // print(mystatetype);
                                                    });
                                                  },
                                                  items: stateList?.map((item) {
                                                        return new DropdownMenuItem(
                                                          child: new Text(
                                                            item,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                          value:
                                                              item.toString(),
                                                        );
                                                      })?.toList() ??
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
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.065,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.065,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.005,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.010),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.012),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(spreadRadius: 1),
                                        ],
                                      ),
                                      padding: EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.015,
                                          right: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.015,
                                          top: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.005),
                                      // color: Colors.white,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: <Widget>[
                                          Expanded(
                                            child: DropdownButtonHideUnderline(
                                              child: ButtonTheme(
                                                alignedDropdown: true,
                                                child: DropdownButton<String>(
                                                  isExpanded: true,
                                                  value: myselecteddistrict,
                                                  iconSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.040,
                                                  // icon: (null),
                                                  style: TextStyle(
                                                    color: Colors.black54,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022,
                                                  ),
                                                  hint: Text(
                                                    'Select District',
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                  onChanged: (String? newValue) {
                                                    setState(() {
                                                      myselecteddistrict =
                                                          newValue;
                                                      myselectedspeciality =
                                                          null;
                                                      myselectedmandal = null;
                                                      DoAPICall();
                                                      progressDialog?.showMaterial(
                                                          title: "Loading Data",
                                                          message:
                                                              "Please wait");
                                                      print(myselecteddistrict);
                                                    });
                                                  },
                                                  items: districtlistmain
                                                          ?.map((getdistricts) {
                                                        String slocname =
                                                            getdistricts.distId ?? '';
                                                        print(slocname);
                                                        return new DropdownMenuItem(
                                                          child: new Text(
                                                            getdistricts.distName !=
                                                                    null
                                                                ? "${getdistricts.distName}"
                                                                : "District Name",
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                          value: getdistricts
                                                              .distId
                                                              .toString(),
                                                        );
                                                      })?.toList() ??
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
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.065,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.065,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.005,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.010),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.012),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(spreadRadius: 1),
                                        ],
                                      ),
                                      padding: EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.015,
                                          right: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.015,
                                          top: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.005),
                                      // color: Colors.white,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: <Widget>[
                                          Expanded(
                                            child: DropdownButtonHideUnderline(
                                              child: ButtonTheme(
                                                alignedDropdown: true,
                                                child: DropdownButton<String>(
                                                  isExpanded: true,
                                                  value: myselectedmandal,
                                                  iconSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.040,
                                                  // icon: (null),
                                                  style: TextStyle(
                                                    color: Colors.black54,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022,
                                                  ),
                                                  hint: Text(
                                                    'Select Mandal',
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                  onChanged: (String? newValue) {
                                                    setState(() {
                                                      myselectedmandal =
                                                          newValue;
                                                      myselectedspeciality =
                                                          null;
                                                      DoAPICall();
                                                      progressDialog?.showMaterial(
                                                          title: "Loading Data",
                                                          message:
                                                              "Please wait");
                                                      print(myselectedmandal);
                                                    });
                                                  },

                                                  items: mandallistmain?.map(
                                                          (gemandallistmain) {
                                                        String slocname =
                                                            gemandallistmain
                                                                .lgdCode ?? '';
                                                        print(slocname);
                                                        return new DropdownMenuItem(
                                                          child: new Text(
                                                            gemandallistmain
                                                                        .mandal !=
                                                                    null
                                                                ? "${gemandallistmain.mandal}"
                                                                : "District Name",
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                          value:
                                                              gemandallistmain
                                                                  .lgdCode
                                                                  .toString(),
                                                        );
                                                      })?.toList() ??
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
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.065,
                                        right:
                                            MediaQuery.of(context).size.height *
                                                0.065,
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.005,
                                        bottom:
                                            MediaQuery.of(context).size.height *
                                                0.010),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.012),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(spreadRadius: 1),
                                        ],
                                      ),
                                      padding: EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.015,
                                          right: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.015,
                                          top: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.005),
                                      // color: Colors.white,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: <Widget>[
                                          Expanded(
                                            child: DropdownButtonHideUnderline(
                                              child: ButtonTheme(
                                                alignedDropdown: true,
                                                child: DropdownButton<String>(
                                                  isExpanded: true,
                                                  value: myselectedspeciality,
                                                  iconSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.040,
                                                  icon: (null),
                                                  style: TextStyle(
                                                    color: Colors.black54,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022,
                                                  ),
                                                  hint: Text(
                                                    'Select Speciality',
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                  onChanged: (String? newValue) {
                                                    setState(() {
                                                      myselectedspeciality =
                                                          newValue;
                                                      DoAPICall();
                                                      progressDialog?.showMaterial(
                                                          title: "Loading Data",
                                                          message:
                                                              "Please wait");
                                                      print(myselectedspeciality);

                                                    });
                                                  },
                                                  items: specialitieslistmain
                                                          ?.map(
                                                              (getspecialities) {
                                                        return new DropdownMenuItem(
                                                          child: new Text(
                                                            getspecialities
                                                                        .disMainName !=
                                                                    null
                                                                ? "${getspecialities.disMainName}"
                                                                : "Speciality Name",
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                          value: getspecialities
                                                              .disMainId
                                                              .toString(),
                                                        );
                                                      })?.toList() ??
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
                              ],
                            ),
                          ),
                          SizedBox(
                            height: SizeConfig.blockSizeVertical * 01,
                          ),
                        ],
                      ),
                    ),

                    // For Search
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal:
                              MediaQuery.of(context).size.height * 0.007,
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
                                    MediaQuery.of(context).size.height *
                                        0.007)),
                                borderSide: BorderSide(color: Colors.grey),
                              ),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(
                                          MediaQuery.of(context).size.height *
                                              0.007)),
                                  borderSide: BorderSide(color: Colors.grey)),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal:
                                      MediaQuery.of(context).size.height *
                                          0.022,
                                  vertical: MediaQuery.of(context).size.height *
                                      0.016),
                              hintText: "Search",
                              // border: InputBorder.none,
                              prefixIcon: IconButton(
                                  onPressed: () {}, icon: Icon(Icons.search)),
                            ),
                          ),
                        ),
                      ),
                    ),

                    /*  Visibility(
                      visible: displayfinallistmainaftersearch.isEmpty ||
                              displayfinallistmainaftersearch == null
                          ? true
                          : false,
                      child: Container(
                          margin: EdgeInsets.only(
                              top: 5, left: 15, right: 10, bottom: 5),
                          child: Center(
                              child: Text(
                                  'Please Select Correct District and Speciality',
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.025,
                                  )))),
                    ),*/

                    Expanded(
                      child: ListView.builder(
                        physics: ScrollPhysics(),
                        // physics: const AlwaysScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: displayfinallistmainaftersearch.length,
                        itemBuilder: (BuildContext context, int index) {
                          for (int i = 0;
                              i < displayfinallistmainaftersearch.length;
                              i++) {
                            gethospitalsnew =
                                displayfinallistmainaftersearch[i];
                          }

                          return Container(
                            padding: EdgeInsets.symmetric(
                                horizontal:
                                    MediaQuery.of(context).size.height * 0.006,
                                vertical: 0.0),
                            color: Colors.blueGrey[50],
                            child: Card(
                              color: Colors.white,
                              child: Container(
                                height: SizeConfig.blockSizeVertical * 18.5,
                                padding: EdgeInsets.only(
                                    left: MediaQuery.of(context).size.height *
                                        0.006,
                                    right: MediaQuery.of(context).size.height *
                                        0.006,
                                    top: MediaQuery.of(context).size.height *
                                        0.006,

                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Expanded(
                                      flex: 1,
                                      child: Text(
                                        gethospitalsnew.hospName != null
                                            ? displayfinallistmainaftersearch[
                                                    index]
                                                .hospName ?? "Hospital Name"
                                            : "Hospital Name",
                                        // gethospitalsnew.hospName == null ? "Hospital Name" :  displayfinallistmainaftersearch[index].hospName ?? '',
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.022,
                                            color: Colors.black87),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Container(
                                          padding: EdgeInsets.only(
                                              top: 0,
                                              bottom: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.006),
                                          child: Text(
                                            gethospitalsnew.district != null
                                                ? displayfinallistmainaftersearch[
                                                        index]
                                                    .district ?? "District Name"
                                                : "District Name",
                                            style: TextStyle(
                                                fontWeight: FontWeight.normal,
                                                color: Colors.black45,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.022),
                                            overflow: TextOverflow.ellipsis,
                                          )),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: <Widget>[
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.only(
                                                    top: 0, bottom: 0),
                                                child: GestureDetector(
                                                  onTap: () async {
                                                    GetMithraContactNumber(
                                                        displayfinallistmainaftersearch[
                                                                index]
                                                            .hospId ?? '');
                                                  },
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceEvenly,
                                                    children: <Widget>[
                                                      Text(
                                                        "Mithra Contact  ",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.022),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                      CircleAvatar(
                                                        child: Icon(
                                                          Icons.call,
                                                          size: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.014,
                                                          color: Colors.white,
                                                        ),
                                                        minRadius:
                                                            MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.014,
                                                        backgroundColor: Colors
                                                            .blue.shade600,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                padding: EdgeInsets.only(
                                                    top: MediaQuery.of(context)
                                                            .size
                                                            .height *
                                                        0.012,
                                                    bottom:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.012),
                                                child: GestureDetector(
                                                  onTap: () {
                                                    if (displayfinallistmainaftersearch[
                                                                index]
                                                            .hospContactNo !=
                                                        null) {
                                                      // launch(('tel:{9482510560}'));
                                                      launch(("tel:  " +
                                                          (displayfinallistmainaftersearch[
                                                                  index]
                                                              .hospContactNo ?? '')
                                                      ));
                                                    } else {
                                                      Fluttertoast.showToast(
                                                          msg:
                                                              "Hospital Contact not Found",
                                                          toastLength: Toast
                                                              .LENGTH_SHORT);
                                                    }
                                                  },
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceAround,
                                                    children: <Widget>[
                                                      Text(
                                                        "Hospital Contact  ",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.022),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                      CircleAvatar(
                                                        child: Icon(
                                                          Icons.call,
                                                          size: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.014,
                                                          color : Colors.white,
                                                        ),
                                                        minRadius:
                                                            MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.014,
                                                        backgroundColor: Colors
                                                            .blue.shade600,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: <Widget>[
                                              Container(
                                                padding: EdgeInsets.only(
                                                    top: 0, bottom: 0),
                                                child: GestureDetector(
                                                  onTap: () {
                                                    customalert.showSpecialities(
                                                        context,
                                                        displayfinallistmainaftersearch[
                                                                index]
                                                            .hospId ?? '');
                                                  },
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: <Widget>[
                                                      Text(
                                                        "Specialities",
                                                        textAlign:
                                                            TextAlign.start,
                                                        style: TextStyle(
                                                            color: Colors.blue,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.022),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),



                                              IconButton(
                                                  icon: Icon(
                                                    Icons.directions,
                                                    color: Colors.orangeAccent,
                                                    size: MediaQuery.of(context)
                                                            .size
                                                            .height *
                                                        0.052,
                                                  ),
                                                  onPressed: () async {
                                                    if (displayfinallistmainaftersearch[
                                                                    index]
                                                                .lattitude !=
                                                            null &&
                                                        displayfinallistmainaftersearch[
                                                                    index]
                                                                .longtitude !=
                                                            null) {
                                                      openMap(
                                                          double.parse(
                                                              displayfinallistmainaftersearch[
                                                                      index]
                                                                  .lattitude ?? ''),
                                                          double.parse(
                                                              displayfinallistmainaftersearch[
                                                                      index]
                                                                  .longtitude ?? ''));


                                                    } else {
                                                      Fluttertoast.showToast(
                                                          msg:
                                                              'LatLng Not Found for this Hospital',
                                                          toastLength: Toast
                                                              .LENGTH_LONG);
                                                    }
                                                  }),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                          // return Container(
                          //   padding: EdgeInsets.symmetric(
                          //     horizontal: screenWidth * 0.015,
                          //     vertical: 0.0,
                          //   ),
                          //   color: Colors.blueGrey[50],
                          //   child: Card(
                          //     color: Colors.white,
                          //     child: Padding(
                          //       padding: EdgeInsets.all(screenWidth * 0.015),
                          //       child: Column(
                          //         crossAxisAlignment: CrossAxisAlignment.start,
                          //         children: <Widget>[
                          //           // Hospital Name
                          //           Text(
                          //             gethospitalsnew.hospName != null
                          //                 ? displayfinallistmainaftersearch[index].hospName ?? "Hospital Name"
                          //                 : "Hospital Name",
                          //             overflow: TextOverflow.ellipsis,
                          //             style: TextStyle(
                          //               fontWeight: FontWeight.bold,
                          //               fontSize: scale * 0.045,
                          //               color: Colors.black87,
                          //             ),
                          //           ),
                          //           SizedBox(height: screenWidth * 0.005),
                          //
                          //           // District Name
                          //           Text(
                          //             gethospitalsnew.district != null
                          //                 ? displayfinallistmainaftersearch[index].district ?? "District Name"
                          //                 : "District Name",
                          //             style: TextStyle(
                          //               fontWeight: FontWeight.normal,
                          //               color: Colors.black45,
                          //               fontSize: scale * 0.045,
                          //             ),
                          //             overflow: TextOverflow.ellipsis,
                          //           ),
                          //           SizedBox(height: screenWidth * 0.00),
                          //
                          //           // Contacts and Specialities Row
                          //           Container(
                          //             color : Colors.red,
                          //             child: Row(
                          //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //               children: <Widget>[
                          //                 // Left Column (Mithra & Hospital Contact)
                          //                 Column(
                          //                   mainAxisAlignment: MainAxisAlignment.start,
                          //                   children: <Widget>[
                          //                     GestureDetector(
                          //                       onTap: () async {
                          //                         GetMithraContactNumber(
                          //                                                         displayfinallistmainaftersearch[
                          //                                                                 index]
                          //                                                             .hospId ?? '');
                          //
                          //                       },
                          //                       child: Row(
                          //                         children: <Widget>[
                          //                           Text(
                          //                             "Mithra Contact  ",
                          //                             style: TextStyle(
                          //                               color: Colors.black,
                          //                               fontSize: scale * 0.045,
                          //                             ),
                          //                             overflow: TextOverflow.ellipsis,
                          //                           ),
                          //                       CircleAvatar(
                          //                                                       child: Icon(
                          //                                                         Icons.call,
                          //                                                         size: MediaQuery.of(
                          //                                                                     context)
                          //                                                                 .size
                          //                                                                 .height *
                          //                                                             0.014,
                          //                                                         color: Colors.white,
                          //                                                       ),
                          //                                                       minRadius:
                          //                                                           MediaQuery.of(
                          //                                                                       context)
                          //                                                                   .size
                          //                                                                   .height *
                          //                                                               0.014,
                          //                                                       backgroundColor: Colors
                          //                                                           .blue.shade600,
                          //                                                     ),
                          //                         ],
                          //                       ),
                          //                     ),
                          //
                          //                     GestureDetector(
                          //                           onTap: () {
                          //                 if (displayfinallistmainaftersearch[
                          //                             index]
                          //                         .hospContactNo !=
                          //                     null) {
                          //                   // launch(('tel:{9482510560}'));
                          //                   launch(("tel:  " +
                          //                       (displayfinallistmainaftersearch[
                          //                               index]
                          //                           .hospContactNo ?? '')
                          //                   ));
                          //                 } else {
                          //                   Fluttertoast.showToast(
                          //                       msg:
                          //                           "Hospital Contact not Found",
                          //                       toastLength: Toast
                          //                           .LENGTH_SHORT);
                          //                 }
                          //               },
                          //                       child: Row(
                          //                         children: <Widget>[
                          //                           Text(
                          //                             "Hospital Contact  ",
                          //                             style: TextStyle(
                          //                               color: Colors.black,
                          //                               fontSize: scale * 0.045,
                          //                             ),
                          //                             overflow: TextOverflow.ellipsis,
                          //                           ),
                          //                       CircleAvatar(
                          //                                                       child: Icon(
                          //                                                         Icons.call,
                          //                                                         size: MediaQuery.of(
                          //                                                                     context)
                          //                                                                 .size
                          //                                                                 .height *
                          //                                                             0.014,
                          //                                                         color: Colors.white,
                          //                                                       ),
                          //                                                       minRadius:
                          //                                                           MediaQuery.of(
                          //                                                                       context)
                          //                                                                   .size
                          //                                                                   .height *
                          //                                                               0.014,
                          //                                                       backgroundColor: Colors
                          //                                                           .blue.shade600,
                          //                                                     ),
                          //                         ],
                          //                       ),
                          //                     ),
                          //                   ],
                          //                 ),
                          //
                          //                 // Right Column (Specialities & Direction)
                          //                 Column(
                          //                   crossAxisAlignment: CrossAxisAlignment.start,
                          //                   children: <Widget>[
                          //                     GestureDetector(
                          //                       onTap: () {
                          //                         customalert.showSpecialities(
                          //                                                         context,
                          //                                                         displayfinallistmainaftersearch[
                          //                                                                 index]
                          //                                                             .hospId ?? '');
                          //                       },
                          //                       child: Text(
                          //                         "Specialities",
                          //                         style: TextStyle(
                          //                           color: Colors.blue,
                          //                           fontWeight: FontWeight.bold,
                          //                           fontSize: scale * 0.045,
                          //                         ),
                          //                         overflow: TextOverflow.ellipsis,
                          //                       ),
                          //                     ),
                          //                     // IconButton(
                          //                     //   icon: Icon(
                          //                     //     Icons.directions,
                          //                     //     color: Colors.orangeAccent,
                          //                     //     size: scale * 0.1,
                          //                     //   ),
                          //                     //   onPressed: () async {
                          //                     //     if (displayfinallistmainaftersearch[index].lattitude != null &&
                          //                     //         displayfinallistmainaftersearch[index].longtitude != null) {
                          //                     //       openMap(
                          //                     //         double.parse(displayfinallistmainaftersearch[index].lattitude ?? '0'),
                          //                     //         double.parse(displayfinallistmainaftersearch[index].longtitude ?? '0'),
                          //                     //       );
                          //                     //     } else {
                          //                     //       Fluttertoast.showToast(
                          //                     //         msg: 'LatLng Not Found for this Hospital',
                          //                     //         toastLength: Toast.LENGTH_LONG,
                          //                     //       );
                          //                     //     }
                          //                     //   },
                          //                     // ),
                          //                     IconButton(
                          //                                               icon: Icon(
                          //                                                 Icons.directions,
                          //                                                 color: Colors.orangeAccent,
                          //                                                 size: MediaQuery.of(context)
                          //                                                         .size
                          //                                                         .height *
                          //                                                     0.052,
                          //                                               ),
                          //                                               onPressed: () async {
                          //                                                 if (displayfinallistmainaftersearch[
                          //                                                                 index]
                          //                                                             .lattitude !=
                          //                                                         null &&
                          //                                                     displayfinallistmainaftersearch[
                          //                                                                 index]
                          //                                                             .longtitude !=
                          //                                                         null) {
                          //                                                   openMap(
                          //                                                       double.parse(
                          //                                                           displayfinallistmainaftersearch[
                          //                                                                   index]
                          //                                                               .lattitude ?? ''),
                          //                                                       double.parse(
                          //                                                           displayfinallistmainaftersearch[
                          //                                                                   index]
                          //                                                               .longtitude ?? ''));
                          //
                          //
                          //                                                 } else {
                          //                                                   Fluttertoast.showToast(
                          //                                                       msg:
                          //                                                           'LatLng Not Found for this Hospital',
                          //                                                       toastLength: Toast
                          //                                                           .LENGTH_LONG);
                          //                                                 }
                          //                                               }),
                          //
                          //                   ],
                          //                 ),
                          //               ],
                          //             ),
                          //           ),
                          //         ],
                          //       ),
                          //     ),
                          //   ),
                          // );

                        },
                      ),
                    ),

                    // createListView(context),
                  ],
                );

                /*}
                      return Center(child: CircularProgressIndicator());
                    },
                  ),
                );*/

                /*   // below for hospital list
                        }
                        return Center(
                            child: CircularProgressIndicator());
                      }),
                );*/

              }

              return Center(child: CircularProgressIndicator());
            }),
      ),
    );
  }

  void DoAPICall() {
    displayfinallistmain.clear();
    displayfinallistmainaftersearch.clear();
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = myselecteddistrict ?? ''; 
        String s2 = myselectedspeciality ?? '';

        //==========> Based On only mandal

        if (myselectedmandal != null && myselectedspeciality == null) {
          // final DisplayFinalListMain user = await apiService.getHospitalslistondistrict(myselecteddistrict);
          var user =
              await apiService.getHospitalslistonmandal(myselectedmandal ?? '');

          try {
            if (user.getdisplayfinallist.isNotEmpty) {
              setState(() {
                displayfinallistmain = user.getdisplayfinallist;
                //for search
                for (int i = 0; i < displayfinallistmain.length; i++) {
                  setState(() {
                    displayfinallistmainaftersearch
                        .add(displayfinallistmain[i]);
                  });
                }

                DoAPICallforMandaldetails(myselecteddistrict ?? '');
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
            }
          }
        }

        //==========> Based On mandal and speciality

        else if (myselectedmandal != null && myselectedspeciality != null) {
          // final DisplayFinalListMain user = await apiService.getHospitalslistondistrict(myselecteddistrict);
          var user = await apiService.getHospitalslistonmandalspeciality(
              myselectedmandal ?? '', myselectedspeciality ?? '');

          try {
            if (user.getdisplayfinallist.isNotEmpty) {
              setState(() {
                displayfinallistmain = user.getdisplayfinallist;
                //for search
                for (int i = 0; i < displayfinallistmain.length; i++) {
                  setState(() {
                    displayfinallistmainaftersearch
                        .add(displayfinallistmain[i]);
                  });
                }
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
            }
          }
        }

        //==========> Based On only district

        else if (myselecteddistrict != null && myselectedspeciality == null) {
          final DisplayFinalListMain user =
              await apiService.getHospitalslistondistrict(myselecteddistrict ?? '');

          setState(() {
            displayfinallistmain = user.getdisplayfinallist!;

            //for search
            for (int i = 0; i < displayfinallistmain.length; i++) {
              setState(() {
                displayfinallistmainaftersearch.add(displayfinallistmain[i]);
              });
            }
          });
          DoAPICallforMandaldetails(myselecteddistrict ?? '');
          progressDialog?.dismiss();

          if ((user.getdisplayfinallist ?? []).isEmpty) {
            displayfinallistmain.clear();
            displayfinallistmainaftersearch.clear();
            final snackBar = SnackBar(
                content: Text(
              "No Data Found",
              overflow: TextOverflow.ellipsis,
            ));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }

          if (user == "invalid_token") {
            // customalert.showError(context);
            return Container();
          }
          /* Fluttertoast.showToast(
              msg: "Hospitals List Based on District",
              toastLength: Toast.LENGTH_SHORT);*/
        } else if (myselecteddistrict == null && myselectedspeciality != null) {
          progressDialog?.dismiss();
        } else {
          //========> Based On Both District and Speciality
          final DisplayFinalListMain user =
              await apiService.getHospitalslistondistrictonspeciality(
                  myselecteddistrict ?? '', myselectedspeciality ?? '');

          setState(() {
            displayfinallistmain = user.getdisplayfinallist ?? [];
          });
          // for search
          for (int i = 0; i < displayfinallistmain.length; i++) {
            setState(() {
              displayfinallistmainaftersearch.add(displayfinallistmain[i]);
            });
          }
          progressDialog?.dismiss();

          if ((user.getdisplayfinallist ?? []).isEmpty) {
            displayfinallistmain.clear();
            displayfinallistmainaftersearch.clear();
            final snackBar = SnackBar(content: Text("No Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }

          if (user == "invalid_token") {
            // customalert.showError(context);
            return Container();
          }
          /*  Fluttertoast.showToast(
              msg: "Hospitals List Based on District and Speciality",
              toastLength: Toast.LENGTH_SHORT);*/
        }
      } else {
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallforMandaldetails(String districtId) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.getMandallist(districtId);

        try {
          if (user.gemandallistmain.isNotEmpty) {
            setState(() {
              mandallistmain = user.gemandallistmain;
            });

            final snackBar = SnackBar(content: Text(" Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } catch (_) {
          excep = user;
          String errormessage = excep.error ?? '';
          if (errormessage != null) {

            final snackBar = SnackBar(content: Text(errormessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }
        // setState(() {
        //   mandallistmain = user.gemandallistmain;
        // });
      } else {

        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void DoAPICallForDistSpeci() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = mystatetype ?? '';
        String s2 = myselectedspeciality ?? '';

        //==========> Based On State get District and Speciality
        if (mystatetype != null && mystatetype == "Andhra Pradesh") {
          final GetDistrictMain user =
              await apiService.getdistrictslistbystate("6");

          if ((user.getdistricts ?? []).isNotEmpty) {
            districtlistmain = user.getdistricts ?? [];
            setState(() {
              for (int i = 0; i < districtlistmain.length; i++) {
                getdistricts = districtlistmain[i];
              }
            });
            progressDialog?.dismiss();
          } else {
            final snackBar = SnackBar(content: Text("No Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } else if (mystatetype != null && mystatetype == "Karnataka") {
          final GetDistrictMain user =
              await apiService.getdistrictslistbystate("8");
        print("apiService.getdistrictslistbystate: ${user}");
          if ((user.getdistricts ?? []).isNotEmpty) {
            districtlistmain = user.getdistricts ?? [];
            setState(() {
              for (int i = 0; i < districtlistmain.length; i++) {
                getdistricts = districtlistmain[i];
              }
            });
            progressDialog?.dismiss();
          } else {
            final snackBar = SnackBar(content: Text("No Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } else if (mystatetype != null && mystatetype == "Telangana") {
          final GetDistrictMain user =
              await apiService.getdistrictslistbystate("7");

          if ((user.getdistricts ?? []).isNotEmpty) {
            districtlistmain = user.getdistricts ?? [];
            setState(() {
              for (int i = 0; i < districtlistmain.length; i++) {
                getdistricts = districtlistmain[i];
              }
            });
            progressDialog?.dismiss();
          } else {
            final snackBar = SnackBar(content: Text("No Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        } else if (mystatetype != null && mystatetype == "Tamil Nadu") {
          final GetDistrictMain user =
              await apiService.getdistrictslistbystate("9");

          if ((user.getdistricts ?? []).isNotEmpty) {
            districtlistmain = user.getdistricts ?? [];
            setState(() {
              for (int i = 0; i < districtlistmain.length; i++) {
                getdistricts = districtlistmain[i];
              }
            });
            progressDialog?.dismiss();
          } else {
            final snackBar = SnackBar(content: Text("No Data Found"));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        }
      } else {
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }

  void GetMithraContactNumber(String HospitalId) {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        final HospitalContactNumber user =
            await apiService.GetMithracontactNumber(HospitalId);

        if (user.message != null && user.message != "") {
          Fluttertoast.showToast(
              msg: user!.message!, toastLength: Toast.LENGTH_SHORT);
        } else {
          // launch(('tel:{9482510560}'));
          launch(("tel:  " + user!.mobileNo!));
        }
      } else {
        final snackBar = SnackBar(content: Text("no internet"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }
}
