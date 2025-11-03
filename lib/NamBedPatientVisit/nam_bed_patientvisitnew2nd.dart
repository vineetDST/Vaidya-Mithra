import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
// import 'package:flutter_native_image/flutter_native_image.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:location/location.dart';
import 'package:ysr_mithra/NamBedPatientVisit/nam_bed_patientvisitnew3rd.dart';
import 'package:ysr_mithra/models/onbed_patient_submit_response_list.dart';
import 'package:ysr_mithra/models/onbed_patient_visit_details_main.dart';
import 'package:ysr_mithra/models/onbed_patientdetails_list_main.dart';
import 'package:ysr_mithra/models/onbed_patients_detail_list_mainlatest.dart';
import 'package:ysr_mithra/models/onbedpatients_detailsmain.dart';
import 'package:ysr_mithra/screens/Navigation/navigation_home_screen.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';

class NamBedPatientVisitScreen2nd extends StatefulWidget {
  List<OnBedPatientDetailsList> onbedPtientList;

  NamBedPatientVisitScreen2nd(this.onbedPtientList, {Key? key})
      : super(key: key);

  @override
  _NamBedPatientVisitScreenState createState() =>
      _NamBedPatientVisitScreenState();
}

class _NamBedPatientVisitScreenState
    extends State<NamBedPatientVisitScreen2nd> {
  APIService apiService = new APIService();
  CustomAlert customalert = new CustomAlert();
  ExceptionHandle excep = ExceptionHandle();
  ConnectivityService connectivityservice = new ConnectivityService();
  List<OnBedPatientVisitDetails> onBedPatientvisitdetails = [];
  OnBedPatientVisitDetails _onBedPatientVisitDetailssub =
      new OnBedPatientVisitDetails();
  final scaffoldKey = GlobalKey<ScaffoldState>();
  // OnBedPatientDetailsListMain onbedPtientListMain;
  // List<OnBedPatientDetailsList> onbedPtientList;

  OnBedPatientDetailsListMainLatest onbedPtientListMain =
      new OnBedPatientDetailsListMainLatest();

  List<OnBedPatientDetailsList> onbedPtientListaftersearch = [];

  OnBedPatientDetailsList getdetails = new OnBedPatientDetailsList();

  OnBedPatientDetailsMain? onbedPtientMain;

  List<OnBedPatientDetailsList> getonbedpatientdetaillistwithoutstas = [];

  int loadmoreval = 0;

  ProgressDialog? progressDialog;
  int _10sub1iquestionvalue = -1;
  int _10sub1iiquestionvalue = -1;
  int _10sub1iiiquestionvalue = -1;

  String? _10sub1iquestionvaluesend;
  String? _10sub1iiquestionvaluesend;
  String? _10sub1iiiquestionvaluesend;

  int _moneysub1iquestionvalue = -1;
  int _moneysub1iiquestionvalue = -1;
  int _moneysub1iiiquestionvalue = -1;

  String? _moneysub1iquestionvaluesend;
  String? _moneysub1iiquestionvaluesend;
  String? _moneysub1iiiquestionvaluesend;

  String? selectedcasenumber;

  String? ifselected;

  XFile? CameraimageURI;
  XFile? CameraimageResizedForBase64;
  String? CameraphotoBase64;
  String? CameraImagefileName;

  XFile? GalleryimageURI;
  XFile? GalleryimageResizedForBase64;
  String? GalleryphotoBase64;
  String? GalleryImagefileName;
  String? GalleryImagefileNamewithoutpicker;

  String? ErrorMessage;
  static LatLng? latLng;
  LocationData? currentLocation;
  String? currentlat;
  String? currentlang;

  String? onbedpatientcounr;
  String? onbedpatientupdated;
  String? onbedpatienttobeupdated;

  String bannerclicked = "";

  TextEditingController BeforeAdmissionamtController = TextEditingController();
  TextEditingController AtTimeAdmissionamtController = TextEditingController();
  TextEditingController AfterAdmissionamtController = TextEditingController();
  TextEditingController searchEditTextController = TextEditingController();
  @override
  void initState() {
    // for (int i = 0; i < widget.onbedPtientList.length; i++) {
    //   setState(() {
    //     onbedPtientListaftersearch.add(widget.onbedPtientList[i]);
    //   });
    // }

    allPatients = List.from(widget.onbedPtientList);
    onbedPtientListaftersearch = List.from(allPatients);

    super.initState();
  }

  void _handle10sub1iquestionchanges(int? value) {
    setState(() {
      _10sub1iquestionvalue = value ?? -1;
      switch (_10sub1iquestionvalue) {
        case 0:
          _10sub1iquestionvaluesend = "YES";
          break;
        case 1:
          _10sub1iquestionvaluesend = "NO";
          break;
      }
    });
  }

  void _handle10sub1iiquestionchanges(int? value) {
    setState(() {
      _10sub1iiquestionvalue = value ?? -1;
      switch (_10sub1iiquestionvalue) {
        case 0:
          _10sub1iiquestionvaluesend = "YES";
          break;
        case 1:
          _10sub1iiquestionvaluesend = "NO";
          break;
      }
    });
  }

  void _handle10sub1iiiquestionchanges(int? value) {
    setState(() {
      _10sub1iiiquestionvalue = value ?? -1;
      switch (_10sub1iiiquestionvalue) {
        case 0:
          _10sub1iiiquestionvaluesend = "YES";
          break;
        case 1:
          _10sub1iiiquestionvaluesend = "NO";
          break;
      }
    });
  }

  void _handlemoneysub1iquestionchanges(int? value) {
    setState(() {
      _moneysub1iquestionvalue = value ?? -1;
      switch (_moneysub1iquestionvalue) {
        case 0:
          _moneysub1iquestionvaluesend = "YES";
          break;
        case 1:
          _moneysub1iquestionvaluesend = "NO";
          break;
      }
    });
  }

  void _handlemoneysub1iiquestionchanges(int? value) {
    setState(() {
      _moneysub1iiquestionvalue = value ?? -1;
      switch (_moneysub1iiquestionvalue) {
        case 0:
          _moneysub1iiquestionvaluesend = "YES";
          break;
        case 1:
          _moneysub1iiquestionvaluesend = "NO";
          break;
      }
    });
  }

  void _handlemoneysub1iiiquestionchanges(int? value) {
    setState(() {
      _moneysub1iiiquestionvalue = value ?? -1;
      switch (_moneysub1iiiquestionvalue) {
        case 0:
          _moneysub1iiiquestionvaluesend = "YES";
          break;
        case 1:
          _moneysub1iiiquestionvaluesend = "NO";
          break;
      }
    });
  }

  static const _chars =
      'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
  Random _rnd = Random();
  String getRandomString(int length) => String.fromCharCodes(Iterable.generate(
      length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));

  String? randomvalonBedVisitFileName;
  String? nameforonBedVisitFileName;

  // void filterSearchResults(String query) {
  //   onbedPtientListaftersearch.clear();
  //   if (query.isNotEmpty) {
  //     for (int i = 0; i < widget.onbedPtientList.length; i++) {
  //       getdetails = widget.onbedPtientList[i];
  //       // if (displayfinallist.hospName.toLowerCase().contains(query.toLowerCase())   || displayfinallist.specialityName.toLowerCase().contains(query.toLowerCase())   ) {
  //
  //       if ((getdetails.patientName ?? '')
  //           .toLowerCase()
  //           .contains(query.toLowerCase()) ||
  //           (getdetails.caseId ?? '').toLowerCase().contains(query.toLowerCase())) {
  //         setState(() {
  //           onbedPtientListaftersearch.add(widget.onbedPtientList[i]);
  //           int i1 = onbedPtientListaftersearch.length;
  //           int i2 = onbedPtientListaftersearch.length;
  //         });
  //       }
  //     }
  //   } else {
  //     for (int i = 0; i < widget.onbedPtientList.length; i++) {
  //       setState(() {
  //         onbedPtientListaftersearch.add(widget.onbedPtientList[i]);
  //       });
  //     }
  //   }
  // }

  void filterSearchResults(String query) {
    List<OnBedPatientDetailsList> results = [];

    if (query.isNotEmpty) {
      results = allPatients.where((patient) {
        final name = (patient.patientName ?? '').toLowerCase();
        final caseId = (patient.caseId ?? '').toLowerCase();
        return name.contains(query.toLowerCase()) ||
            caseId.contains(query.toLowerCase());
      }).toList();
    } else {
      results = List.from(allPatients); // reset to all
    }

    setState(() {
      onbedPtientListaftersearch = results;
    });
  }


  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    onbedPtientListMain = new OnBedPatientDetailsListMainLatest();
    onbedPtientMain = new OnBedPatientDetailsMain();

    print(GalleryphotoBase64);

    setState(() {
      if (_moneysub1iquestionvaluesend == "YES" ||
          _moneysub1iiquestionvaluesend == "YES" ||
          _moneysub1iiiquestionvaluesend == "YES") {
        ifselected = "Selected";
      } else {
        ifselected = "Not";
      }
    });

    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Colors.grey.shade300,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
          title: Text("On Bed Patient"),
          centerTitle: true,
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,

          actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
          ]),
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
                        print('First text field asds: $value');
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
                          itemCount: onbedPtientListaftersearch.length,
                          itemBuilder: (BuildContext context, int index) {
                            OnBedPatientDetailsList getdetails =
                                onbedPtientListaftersearch[index];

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
                                  DoAPICallForOnBedPatientDetails(
                                      onbedPtientListaftersearch[index]
                                              .caseId ??
                                          '');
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
                                                    getdetails.cardNo != null
                                                        ? getdetails.cardNo!
                                                        : 'Card Number',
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
                                                          getdetails.patientName !=
                                                                  null
                                                              ? ":  ${getdetails.patientName}"
                                                              : ": Name",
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

              // Visibility(
              //   visible: onbedPtientListaftersearch.length > 0 ? true : false,
              //   child: Column(
              //       mainAxisAlignment: MainAxisAlignment.center,
              //       crossAxisAlignment: CrossAxisAlignment.center,
              //       children: <Widget>[
              //         Container(
              //             width: MediaQuery.of(context).size.height * 0.240,
              //             height: MediaQuery.of(context).size.height * 0.070,
              //             margin: EdgeInsets.only(
              //                 left: MediaQuery.of(context).size.height * 0.020,
              //                 right: MediaQuery.of(context).size.height * 0.00,
              //                 bottom:
              //                     MediaQuery.of(context).size.height * 0.003,
              //                 top: MediaQuery.of(context).size.height * 0.003),
              //             decoration: BoxDecoration(
              //                 borderRadius: BorderRadius.circular(
              //                     MediaQuery.of(context).size.height * 0.015),
              //                 gradient: LinearGradient(
              //                     begin: Alignment.centerLeft,
              //                     end: Alignment.centerRight,
              //                     stops: [
              //                       0.5,
              //                       0.9
              //                     ],
              //                     colors: [
              //                       Color(0xff025877),
              //                       Color(0xff025877),
              //                     ])),
              //             alignment: Alignment.center,
              //             // child: FlatButton(
              //             //   onPressed: () async {
              //             //
              //             //     // DoAPICall();
              //             //
              //             //     loadmoreval = loadmoreval + 1 ;
              //             //
              //             //     DoAPICallForFullOnBedPatientDetailsList();
              //             //
              //             //
              //             //     progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
              //             //
              //             //
              //             //
              //             //   },
              //             //   child: Text("Load More",
              //             //       textAlign: TextAlign.center,
              //             //       style: TextStyle(
              //             //           color: Colors.white,
              //             //           fontSize: MediaQuery.of(context).size.height * 0.026)),
              //             // ),
              //             child: TextButton(
              //               onPressed: () async {
              //                 loadmoreval = loadmoreval + 1;
              //                 DoAPICallForFullOnBedPatientDetailsList();
              //               },
              //               child: Text(
              //                 "Load More",
              //                 textAlign: TextAlign.center,
              //                 style: TextStyle(
              //                   color: Colors.white,
              //                   fontSize:
              //                       MediaQuery.of(context).size.height * 0.026,
              //                 ),
              //               ),
              //             )),
              //       ]),
              // ),
            ]),
          ),
        ),
      ),
    );
  }

  Future getImageFromCamera() async {
    //Opens Android/iOS camera and waits for user to take a picture.
    // var image = await ImagePicker.pickImage(source: ImageSource.camera);

    var image = await ImagePicker().pickImage(source: ImageSource.camera);

    if (image == null) return;

    // for base64 type below 2 lines
    // CameraimageResizedForBase64 = await FlutterNativeImage.compressImage(
    //     image.path,
    //     quality: 100,
    //     targetWidth: 120,
    //     targetHeight: 120);

    CameraimageResizedForBase64 = await FlutterImageCompress.compressAndGetFile(
      image.path,
      "${image.path}_compressed.jpg",
      quality: 100,
      minWidth: 120,
      minHeight: 120,
    );

    setState(() async {
      CameraimageURI = image;
      CameraImagefileName = image.path.split('/').last;
      print(CameraImagefileName);
      print(CameraimageURI);
      // below 3 lines for base 64
      // List<int> imageBytes = image.readAsBytesSync();

      List<int> imageBytes = await image.readAsBytes();
      CameraphotoBase64 = base64Encode(imageBytes);
      print(CameraphotoBase64);
    });
  }

  Future getImageFromGallery() async {
    //Opens Android/iOS Photo Gallery and waits for user to select an image
    // var image = await ImagePicker.pickImage(source: ImageSource.gallery);

    var image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image == null) return;

    // for base64 type below 2 lines
    // GalleryimageResizedForBase64 = await FlutterNativeImage.compressImage(
    //     image.path,
    //     quality: 100,
    //     targetWidth: 120,
    //     targetHeight: 120);
    GalleryimageResizedForBase64 =
        await FlutterImageCompress.compressAndGetFile(
      image.path,
      "${image.path}_compressed.jpg",
      quality: 100,
      minWidth: 120,
      minHeight: 120,
    );
    setState(() async {
      GalleryimageURI = image;
      GalleryImagefileName = image.path.split('/').last;
      GalleryImagefileNamewithoutpicker = (GalleryImagefileName ?? '')
          .substring(12, (GalleryImagefileName ?? '').length);
      print(GalleryImagefileName);
      print(GalleryImagefileNamewithoutpicker);
      print(GalleryimageURI);
      print(GalleryimageResizedForBase64);
      // below 3 lines for base 64
      // List<int> imageBytes = image.readAsBytesSync();

      List<int> imageBytes = await image.readAsBytes();
      GalleryphotoBase64 = base64Encode(imageBytes);
      print(GalleryphotoBase64);
    });
  }

  getLocation() async {
    var location = new Location();
    location.onLocationChanged.listen((currentLocation) {
      if (currentLocation.latitude != null &&
          currentLocation.longitude != null) {
        print("currentLocation");
        print(currentLocation.latitude);
        print(currentLocation.longitude);
        setState(() {
          latLng =
              LatLng(currentLocation.latitude!, currentLocation.longitude!);
          currentlat = latLng!.latitude.toString();
          currentlang = latLng!.longitude.toString();
        });
      }
    });
  }

  List<OnBedPatientDetailsList> allPatients = []; // master list

  void DoAPICallForFullOnBedPatientDetailsList() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        progressDialog?.showMaterial(
            title: "Loading Data", message: "Please wait");
        var user =
            await apiService.getOnBedPatientVistLitDetails("$loadmoreval");

        try {
          if (user.getonbedpatientdetaillist.isNotEmpty) {
            setState(() {

              allPatients.addAll(user.getonbedpatientdetaillist);

              // refresh filtered list (default = show all)
              onbedPtientListaftersearch = List.from(allPatients);

              // getonbedpatientdetaillistwithoutstas =
              //     user.getonbedpatientdetaillist;
              //
              // //for search
              // for (int i = 0;
              //     i < getonbedpatientdetaillistwithoutstas.length;
              //     i++) {
              //   setState(() {
              //     onbedPtientListaftersearch
              //         .add(getonbedpatientdetaillistwithoutstas[i]);
              //   });
              // }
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
        // setState(() {
        //   getonbedpatientdetaillistwithoutstas = user.getonbedpatientdetaillist;
        //
        //   //for search
        //   for (int i = 0;
        //       i < getonbedpatientdetaillistwithoutstas.length;
        //       i++) {
        //     setState(() {
        //       onbedPtientListaftersearch
        //           .add(getonbedpatientdetaillistwithoutstas[i]);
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

  void DoAPICallForOnBedPatientDetails(String CaseIdNo) {
    print(onBedPatientvisitdetails.length);
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = CaseIdNo;

        if (CaseIdNo == "" || CaseIdNo == null) {
          progressDialog?.dismiss();
          final snackBar =
              SnackBar(content: Text("No Response For this Case "));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        } else {
          if (CaseIdNo != null) {
            var user = await apiService.getOnBedPatientVistDetails(CaseIdNo);

            try {
              if (user.getonbedpatientvisitdetails.isNotEmpty) {
                setState(() {
                  onBedPatientvisitdetails = user.getonbedpatientvisitdetails;
                    // if (onBedPatientvisitdetails != null) {
                      for (int i = 0; i < onBedPatientvisitdetails.length; i++) {
                        _onBedPatientVisitDetailssub = onBedPatientvisitdetails[0];
                      }
                    // }
                  });

                progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(" Data Found"));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (BuildContext context) {
                      return NamBedPatientVisitScreen3rd(
                          user.getonbedpatientvisitdetails);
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
            //   onBedPatientvisitdetails = user.getonbedpatientvisitdetails;
            //
            //   if (onBedPatientvisitdetails != null) {
            //     for (int i = 0; i < onBedPatientvisitdetails.length; i++) {
            //       _onBedPatientVisitDetailssub = onBedPatientvisitdetails[0];
            //     }
            //   }
            // });
            // progressDialog?.dismiss();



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

  void validateentriesatsubmit() {
    randomvalonBedVisitFileName = getRandomString(5);
    nameforonBedVisitFileName = (_onBedPatientVisitDetailssub.caseId ?? '') +
        (randomvalonBedVisitFileName ?? '') +
        ".jpeg";

    connectivityservice.checkconnectivity().then((intenet) {
      if (intenet != null && intenet) {
        if (_10sub1iquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select if Treatment Provided',
              toastLength: Toast.LENGTH_LONG);
        } else if (_10sub1iiquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select if Food Provided',
              toastLength: Toast.LENGTH_LONG);
        } else if (_10sub1iiiquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select Facilites', toastLength: Toast.LENGTH_LONG);
        } else if (_moneysub1iquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select if Before Admission',
              toastLength: Toast.LENGTH_LONG);
        } else if (_moneysub1iquestionvaluesend == "YES" &&
            BeforeAdmissionamtController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Before Admission Amount',
              toastLength: Toast.LENGTH_LONG);
        } else if (_moneysub1iiquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select if Time of Admission',
              toastLength: Toast.LENGTH_LONG);
        } else if (_moneysub1iiquestionvaluesend == "YES" &&
            AtTimeAdmissionamtController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter Time of Admission Amount',
              toastLength: Toast.LENGTH_LONG);
        } else if (_moneysub1iiiquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select if After Admission',
              toastLength: Toast.LENGTH_LONG);
        } else if (_moneysub1iiiquestionvaluesend == "YES" &&
            AfterAdmissionamtController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please Enter After Admission Amount',
              toastLength: Toast.LENGTH_LONG);
        } else if (CameraphotoBase64 == null) {
          Fluttertoast.showToast(
              msg: 'Please Capture Bed Patient Photo',
              toastLength: Toast.LENGTH_LONG);
        } else if (ifselected == "Selected" && GalleryphotoBase64 == null) {
          Fluttertoast.showToast(
              msg: 'Please Select Amount Collected Attachment',
              toastLength: Toast.LENGTH_LONG);
        } else {
          // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
          connectivityservice.checkconnectivity().then((intenet) async {
            if (intenet != null && intenet) {
              progressDialog?.showMaterial(
                  title: "Submitting Data", message: "Please wait");

              final OnBedPatientSubmitResponseList user =
                  await apiService.submitforOnBedPatient(
                      _onBedPatientVisitDetailssub.caseId != null
                          ? _onBedPatientVisitDetailssub.caseId!
                          : "",
                      _onBedPatientVisitDetailssub.patientName != null
                          ? _onBedPatientVisitDetailssub.patientName!
                          : "",
                      _10sub1iquestionvaluesend ?? '',
                      _10sub1iiquestionvaluesend ?? '',
                      _10sub1iiiquestionvaluesend ?? '',
                      _moneysub1iquestionvaluesend ?? '',
                      _moneysub1iiquestionvaluesend ?? '',
                      _moneysub1iiiquestionvaluesend ?? '',
                      BeforeAdmissionamtController.text,
                      AtTimeAdmissionamtController.text,
                      AfterAdmissionamtController.text,
                      currentlat ?? '',
                      currentlang ?? '',

                      /* CameraImagefileName, CameraphotoBase64,
                  GalleryImagefileNamewithoutpicker, GalleryphotoBase64*/

                      nameforonBedVisitFileName ?? '',
                      CameraphotoBase64 ?? '',
                      nameforonBedVisitFileName ?? '',
                      GalleryphotoBase64 ?? '');

              if (user.message != null) {
                progressDialog?.dismiss();

                final snackBar = SnackBar(
                  duration: const Duration(minutes: 5),
                  behavior: SnackBarBehavior.floating,
                  content: Text(
                    user.message!,
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.normal,
                      fontSize: MediaQuery.of(context).size.height * 0.024,
                    ),
                  ),
                  action: SnackBarAction(
                    label: "OK",
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                          builder: (BuildContext context) =>
                              NavigationHomeScreen("Bed"),
                        ),
                        (Route route) => false,
                      );
                    },
                  ),
                );

                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              } else if (user.status != null) {
                progressDialog?.dismiss();

                final snackBar = SnackBar(
                  duration: const Duration(minutes: 5),
                  behavior: SnackBarBehavior.floating,
                  content: Text(
                    user.status!,
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.normal,
                      fontSize: MediaQuery.of(context).size.height * 0.024,
                    ),
                  ),
                  action: SnackBarAction(
                    label: "OK",
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                          builder: (BuildContext context) =>
                              NavigationHomeScreen("Bed"),
                        ),
                        (Route route) => false,
                      );
                    },
                  ),
                );

                ScaffoldMessenger.of(context).showSnackBar(snackBar);

                /* progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(user.status));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
                Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                  builder: (BuildContext context) => NavigationHomeScreen("Main"),), (Route route) => false,);*/
              } else {
                progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text("No Data Found"));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }
            } else {
              progressDialog?.dismiss();
              final snackBar =
                  SnackBar(content: Text("No Internet, Check Connectivity!"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          });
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
