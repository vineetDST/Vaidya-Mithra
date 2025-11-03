import 'dart:convert';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter_native_image/flutter_native_image.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';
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
import 'dart:async';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';


class MedicoPatientVisitScreen3rd extends StatefulWidget {


  List<OnBedPatientVisitDetails> onBedPatientvisitdetails ;
  String hospitalidval;
  String Statusidval;
  String statustextval;

  MedicoPatientVisitScreen3rd(this.onBedPatientvisitdetails, this.hospitalidval, this.Statusidval, this.statustextval, {Key? key})
      : super(key: key);

  @override
  _MedicoPatientVisitScreen3rdState createState() => _MedicoPatientVisitScreen3rdState();
}

class _MedicoPatientVisitScreen3rdState extends State<MedicoPatientVisitScreen3rd> {
  APIService apiService = new APIService();
  CustomAlert customalert = new CustomAlert();
  ExceptionHandle excep = ExceptionHandle();
  ConnectivityService connectivityservice = new ConnectivityService();
  OnBedPatientVisitDetails _medcoPatientVisitDetailssub = new OnBedPatientVisitDetails();
  final scaffoldKey = GlobalKey<ScaffoldState>();
  // OnBedPatientDetailsListMain onbedPtientListMain;
  // List<OnBedPatientDetailsList> onbedPtientList;


  OnBedPatientDetailsListMainLatest onbedPtientListMain = new OnBedPatientDetailsListMainLatest();

  List<OnBedList> onbedPtientListaftersearch = [];

  OnBedList getdetails = new OnBedList();


  OnBedPatientDetailsMain? onbedPtientMain;

  ProgressDialog? progressDialog;


  String? ifselected;

  XFile? CameraimageURI;
  File? CameraimageResizedForBase64;
  String? CameraphotoBase64;
  String? CameraImagefileName;
  XFile? _compressedCFile;


  XFile? CameraimageURI1;
  File? CameraimageResizedForBase641;
  String? CameraphotoBase641;
  String? CameraImagefileName1;
  XFile? _compressedC1File;


  XFile? CameraimageURI2;
  File? CameraimageResizedForBase642;
  String? CameraphotoBase642;
  String? CameraImagefileName2;
  XFile? _compressedC2File;


  XFile? GalleryimageURI;
  XFile? GalleryimageResizedForBase64;
  String? GalleryphotoBase64;
  String? GalleryImagefileName;
  String? GalleryImagefileNamewithoutpicker;



  File? FinalimageURI;
  File? Finalimage1URI;
  File? Finalimage2URI;

  String? FinalimageBase64;
  String? Finalimage1Base64;
  String? Finalimage2Base64;




  String? ErrorMessage;
  static LatLng? latLng;
  LocationData? currentLocation;
  String? currentlat ;
  String? currentlang ;


  String? add2ndimg;
  String? add3ndimg;

  String disablesubmitbutton = "";

  TextEditingController BeforeAdmissionamtController = TextEditingController();
  TextEditingController AtTimeAdmissionamtController = TextEditingController();
  TextEditingController AfterAdmissionamtController = TextEditingController();
  TextEditingController searchEditTextController = TextEditingController();


  @override
  void initState() {


    if (widget.onBedPatientvisitdetails != null) {
      for (int i = 0; i < widget.onBedPatientvisitdetails.length; i++) {
        _medcoPatientVisitDetailssub = widget.onBedPatientvisitdetails[0];
      }
    }

    getLocation();

    super.initState();
  }




  static const _chars = 'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
  Random _rnd = Random();
  String getRandomString(int length) => String.fromCharCodes(Iterable.generate(
      length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));

  String? randomvalonBedVisitFileName;
  String? nameforonBedVisitFileName;

  String? randomvalMoneyCollectedFileName;
  String? nameforMoneyCollectedFileName;



  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    onbedPtientListMain = new OnBedPatientDetailsListMainLatest();
    onbedPtientMain = new OnBedPatientDetailsMain();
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




              Container(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[



                      Container(
                        margin: EdgeInsets.all(MediaQuery.of(context).size.height * 0.012),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                            gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                stops: [
                                  0.5,
                                  0.9
                                ],
                                colors: [
                                  Colors.green[400]!,
                                  Colors.green[300]!
                                ])),
                        child: Container(
                          padding:  EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.012, right: 0, top: MediaQuery.of(context).size.height * 0.012, bottom: 0),
                          height: SizeConfig.blockSizeVertical * 27,
                          // flex: 3,
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceAround,
                            children: <Widget>[
                              Expanded(

                                flex: 2,
                                child: Container(
                                  // padding: const EdgeInsets.only(left: 10),
                                  // height: 150,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment:
                                    MainAxisAlignment.end,
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                          // padding: EdgeInsets.only(top: 0),
                                            child: Text("Case No",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: MediaQuery.of(context).size.height * 0.022))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                          // padding: EdgeInsets.only(top: 0),
                                            child: Text("Patient Name",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: MediaQuery.of(context).size.height * 0.022))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                          // padding: EdgeInsets.only(bottom: 0),
                                            child: Text("Case Status",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: MediaQuery.of(context).size.height * 0.022))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                          // padding: EdgeInsets.only(bottom: 0),
                                            child: Text("Gender",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: MediaQuery.of(context).size.height * 0.022))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                          // padding: EdgeInsets.only(bottom: 0),
                                            child: Text("Age",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: MediaQuery.of(context).size.height * 0.022))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                          // padding: EdgeInsets.only(bottom: 0),
                                            child: Text(
                                                "Admission Date",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: MediaQuery.of(context).size.height * 0.022))),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 3,
                                child: Container(
                                  // padding: const EdgeInsets.only(left: 10),
                                  // height: 150,
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                          // alignment: Alignment.centerLeft,
                                          // padding: EdgeInsets.only(top: 0),
                                            child: Text(
                                              _medcoPatientVisitDetailssub
                                                  .caseId !=
                                                  null
                                                  ? ":  ${_medcoPatientVisitDetailssub.caseId}"
                                                  : ":  NA",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: MediaQuery.of(context).size.height * 0.022),
                                              overflow:
                                              TextOverflow.ellipsis,
                                            )),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                          // alignment: Alignment.centerLeft,
                                          // padding: EdgeInsets.only(bottom: 0),
                                            child: Text(
                                                _medcoPatientVisitDetailssub
                                                    .patientName !=
                                                    null
                                                    ? ":  ${_medcoPatientVisitDetailssub.patientName}"
                                                    : ":  Name",
                                                overflow: TextOverflow
                                                    .ellipsis,
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: MediaQuery.of(context).size.height * 0.022))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                          // padding: EdgeInsets.only(bottom: 0),
                                            child: Text(
                                                _medcoPatientVisitDetailssub
                                                    .caseStatus !=
                                                    null
                                                    ? ":  ${_medcoPatientVisitDetailssub.caseStatus}"
                                                    : ":  Case Status",
                                                overflow: TextOverflow
                                                    .ellipsis,
                                                style: TextStyle(
                                                    color:
                                                    Colors.black87,
                                                    fontSize: MediaQuery.of(context).size.height * 0.022))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                          // padding: EdgeInsets.only(bottom: 0),
                                            child: Text(
                                                _medcoPatientVisitDetailssub
                                                    .gender !=
                                                    null
                                                    ? ":  ${_medcoPatientVisitDetailssub.gender}"
                                                    : ":  Gender",
                                                style: TextStyle(
                                                    color:
                                                    Colors.black87,
                                                    fontSize: MediaQuery.of(context).size.height * 0.022),
                                                overflow: TextOverflow
                                                    .ellipsis)),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                          // padding: EdgeInsets.only(bottom: 0),
                                            child: Text(
                                                _medcoPatientVisitDetailssub
                                                    .age !=
                                                    null
                                                    ? ":  ${_medcoPatientVisitDetailssub.age}"
                                                    : ":  Age",
                                                style: TextStyle(
                                                    color:
                                                    Colors.black87,
                                                    fontSize: MediaQuery.of(context).size.height * 0.022))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                          // padding: EdgeInsets.only(bottom: 0),
                                            child: Text(
                                                _medcoPatientVisitDetailssub
                                                    .admissionDate !=
                                                    null
                                                    ? ":  ${_medcoPatientVisitDetailssub.admissionDate}"
                                                    : ":  NA",
                                                style: TextStyle(
                                                    color:
                                                    Colors.black87,
                                                    fontSize: MediaQuery.of(context).size.height * 0.022),
                                                overflow: TextOverflow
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


















                      Container(
                        margin:
                        EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.012,
                            bottom: MediaQuery.of(context).size.height * 0.012,
                            right: MediaQuery.of(context).size.height * 0.012),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                          color: Colors.blue[100],
                          boxShadow: [
                            BoxShadow(color: Colors.blue[700]!, spreadRadius: 1),
                          ],
                        ),
                        alignment: Alignment.center,
                        padding:  EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.012),
                        height: SizeConfig.blockSizeVertical * 06,
                        // color: Colors.grey[200],
                        child: Text('Attachments :',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: MediaQuery.of(context).size.height * 0.025,
                            )),
                      ),








                      Container(
                        margin:
                        EdgeInsets.only(top: 0, bottom: 0, left: MediaQuery.of(context).size.height * 0.00),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                                padding: EdgeInsets.only(
                                    top:  MediaQuery.of(context).size.height * 0.006,
                                    bottom: MediaQuery.of(context).size.height * 0.006,
                                    left: MediaQuery.of(context).size.height * 0.012),
                                child: Text("Upload ${widget.statustextval}" ,
                                    style: TextStyle(
                                        color: Colors.blue[900],
                                        fontWeight: FontWeight.bold,
                                        fontSize: MediaQuery.of(context).size.height * 0.026))),



                            // 1st Attachment
                            Row(

                                mainAxisAlignment:
                                MainAxisAlignment.start,
                                crossAxisAlignment:
                                CrossAxisAlignment.center,
                                children: [


                                  GestureDetector(
                                      onTap: () {
                                        getImageFromCamera();
                                      },
                                      child:
                                      Container(

                                    margin: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height * 0.010,
                                      right:  MediaQuery.of(context).size.height * 0.002,
                                      top: MediaQuery.of(context).size.height * 0.002,
                                      bottom: MediaQuery.of(context).size.height * 0.025,
                                    ),

                                    decoration: BoxDecoration(
                                      borderRadius:
                                      BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                      color: Colors.grey[200],
                                    ),
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.only(
                                        left: 0.0),
                                    height:  SizeConfig.blockSizeVertical * 09,
                                    child: FinalimageURI == null ?
                                    Image.asset('assets/camera_icon_new.png') :

                                    new CircleAvatar(backgroundImage: new FileImage(FinalimageURI!),
                                        radius: MediaQuery.of(context).size.height * 0.045),


                                   /* FlatButton(
                                      color: Colors.white,
                                      onPressed: ()  {
                                        // getLocation();

                                        // showBottomSheet();

                                         getImageFromCamera();

                                      },
                                      child:
                                      FinalimageURI == null ?
                                      Image.asset('assets/camera_icon_new.png') :

                                      new CircleAvatar(backgroundImage: new FileImage(FinalimageURI),
                                          radius: MediaQuery.of(context).size.height * 0.045),
                                    ),*/
                                  ),
                                  ),



                                  Visibility(
                                    visible:  CameraphotoBase64 == null && GalleryphotoBase64 == null ? true : false,
                                    child:
                                    Text('Capture Image',
                                        textAlign: TextAlign.start,
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context).size.height * 0.025,
                                        )),),



                                  Visibility(
                                    visible:  CameraphotoBase64 == null && GalleryphotoBase64 == null ? false : true,
                                    child:
                                    Text('Image Chosen  ',
                                        textAlign: TextAlign.start,
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context).size.height * 0.025,
                                        )),),



                                  Visibility(
                                    visible: CameraphotoBase64 == null && GalleryphotoBase64 == null ? false : true,
                                    child:
                                    ClipOval(
                                      child: Container(
                                        padding:
                                        const EdgeInsets.all(2.2),
                                        color: Colors.green[900],
                                        child: Icon(Icons.check,
                                            color: Colors.white,
                                            size:  MediaQuery.of(context).size.height * 0.020),
                                      ),
                                    ),),




                                  Visibility(
                                    visible: CameraphotoBase64 == null && GalleryphotoBase64 == null ? false : true,
                                    child:
                                    Container(
                                      margin: EdgeInsets.only(
                                        left:  MediaQuery.of(context)
                                            .size
                                            .height *
                                            0.020,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius:
                                        BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                        color: Colors.red[200],
                                      ),
                                      alignment: Alignment.center,
                                      padding: const EdgeInsets.only(
                                          left: 0.0),
                                      height:  SizeConfig.blockSizeVertical * 05,
                                      width: SizeConfig.blockSizeVertical * 05,
                                      // child:
                                      // FlatButton(
                                      //     padding: EdgeInsets.all(0),
                                      //     color: Colors.white,
                                      //     onPressed: ()  {
                                      //       getImageFromCamera();
                                      //
                                      //     },
                                      //     child:
                                      //     CameraimageURI == null ?
                                      //     Image.asset('assets/remove.png', ) :
                                      //     new Image.asset('assets/remove.png')
                                      //
                                      // ),
                                      child: TextButton(
                                        onPressed: () {
                                          getImageFromCamera();
                                        },
                                        style: TextButton.styleFrom(
                                          padding: EdgeInsets.all(0),
                                          backgroundColor: Colors.white,
                                        ),
                                        child: CameraimageURI == null
                                            ? Image.asset('assets/remove.png')
                                            : new Image.asset('assets/remove.png'),
                                      ),

                                    ),
                                  ),








                                  Visibility(
                                    visible: CameraphotoBase64 == null && GalleryphotoBase64 == null ? false : true,
                                    child:
                                    Container(
                                      margin: EdgeInsets.only(
                                        left:  MediaQuery.of(context)
                                            .size
                                            .height *
                                            0.010,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius:
                                        BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                        color: Colors.red[200],
                                      ),
                                      alignment: Alignment.center,
                                      padding: const EdgeInsets.only(
                                          left: 0.0),
                                      height:  SizeConfig.blockSizeVertical * 05,
                                      width: SizeConfig.blockSizeVertical * 05,
                                      // child:
                                      //
                                      // FlatButton(
                                      //     padding: EdgeInsets.all(0),
                                      //     color: Colors.white,
                                      //     onPressed: ()  {
                                      //
                                      //       setState(() {
                                      //         add2ndimg = "Add";
                                      //       });
                                      //     },
                                      //     child:
                                      //     CameraimageURI == null ?
                                      //     Image.asset('assets/addmore.png', ) :
                                      //     new Image.asset('assets/addmore.png')
                                      // ),
                                      child: TextButton(
                                        onPressed: () {
                                          setState(() {
                                            add2ndimg = "Add";
                                          });
                                        },
                                        style: TextButton.styleFrom(
                                          padding: EdgeInsets.all(0),
                                          backgroundColor: Colors.white,
                                        ),
                                        child: CameraimageURI == null
                                            ? Image.asset('assets/addmore.png')
                                            : Image.asset('assets/addmore.png'),
                                      ),

                                    ),
                                  ),








                                ]),







                           // 2nd Image
                            Visibility(
                              visible:  add2ndimg == "Add" ? true : false,
                              child:

                            Row(

                                mainAxisAlignment:
                                MainAxisAlignment.start,
                                crossAxisAlignment:
                                CrossAxisAlignment.center,
                                children: [


                                GestureDetector(
                                onTap: () {
                                  getImageFromCamera1();
                            },
                                child:
                                  Container(
                                    margin: EdgeInsets.only(
                                      left: MediaQuery.of(context).size.height * 0.010,
                                      right:  MediaQuery.of(context).size.height * 0.002,
                                      top: MediaQuery.of(context).size.height * 0.002,
                                      bottom: MediaQuery.of(context).size.height * 0.025,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius:
                                      BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                      color: Colors.grey[200],
                                    ),
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.only(
                                        left: 0.0),
                                    height:  SizeConfig.blockSizeVertical * 09,
                                    child:

                                    Finalimage1URI == null ?
                                    Image.asset('assets/camera_icon_new.png') :

                                    new CircleAvatar(backgroundImage: new FileImage(Finalimage1URI!),
                                        radius: MediaQuery.of(context).size.height * 0.045),




                                   /* FlatButton(
                                      color: Colors.white,
                                      onPressed: ()  {
                                        // getLocation();

                                        // showBottomSheet();

                                        getImageFromCamera1();

                                      },
                                      child:
                                      Finalimage1URI == null ?
                                      Image.asset('assets/camera_icon_new.png') :

                                      new CircleAvatar(backgroundImage: new FileImage(Finalimage1URI),
                                          radius: MediaQuery.of(context).size.height * 0.045),


                                    ),*/

                                  ),
                                ),


                                  Visibility(
                                    visible:  CameraphotoBase641 == null && GalleryphotoBase64 == null ? true : false,
                                    child:
                                    Text('Capture Image',
                                        textAlign: TextAlign.start,
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context).size.height * 0.025,
                                        )),),

                                  Visibility(
                                    visible:  CameraphotoBase641 == null && GalleryphotoBase64 == null ? false : true,
                                    child:
                                    Text('Image Chosen  ',
                                        textAlign: TextAlign.start,
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context).size.height * 0.025,
                                        )),),

                                  Visibility(
                                    visible: CameraphotoBase641 == null && GalleryphotoBase64 == null ? false : true,
                                    child:
                                    ClipOval(
                                      child: Container(
                                        padding:
                                        const EdgeInsets.all(2.2),
                                        color: Colors.green[900],
                                        child: Icon(Icons.check,
                                            color: Colors.white,
                                            size:  MediaQuery.of(context).size.height * 0.020),
                                      ),
                                    ),),











                                  Visibility(
                                    visible: CameraphotoBase641 == null && GalleryphotoBase64 == null ? false : true,
                                    child:

                                    Container(

                                      margin: EdgeInsets.only(
                                        left:  MediaQuery.of(context)
                                            .size
                                            .height *
                                            0.020,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius:
                                        BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                        color: Colors.red[200],
                                      ),
                                      alignment: Alignment.center,
                                      padding: const EdgeInsets.only(
                                          left: 0.0),
                                      height:  SizeConfig.blockSizeVertical * 05,
                                      width: SizeConfig.blockSizeVertical * 05,
                                      // child:
                                      //
                                      // FlatButton(
                                      //     padding: EdgeInsets.all(0),
                                      //     color: Colors.white,
                                      //     onPressed: ()  {
                                      //       // getLocation();
                                      //
                                      //       //showBottomSheet();
                                      //
                                      //       getImageFromCamera1();
                                      //
                                      //     },
                                      //     child:
                                      //
                                      //
                                      //     CameraimageURI == null ?
                                      //     Image.asset('assets/remove.png', ) :
                                      //
                                      //     new Image.asset('assets/remove.png')
                                      //
                                      //
                                      // ),
                                      child: TextButton(
                                        onPressed: () {
                                          // getLocation();
                                          // showBottomSheet();

                                          getImageFromCamera1();
                                        },
                                        style: TextButton.styleFrom(
                                          padding: EdgeInsets.all(0),
                                          backgroundColor: Colors.white,
                                        ),
                                        child: CameraimageURI == null
                                            ? Image.asset('assets/remove.png')
                                            : new Image.asset('assets/remove.png'),
                                      ),

                                    ),

                                  ),





                                  Visibility(
                                    visible: CameraphotoBase641 == null && GalleryphotoBase64 == null ? false : true,
                                    child:

                                    Container(

                                      margin: EdgeInsets.only(
                                        left:  MediaQuery.of(context)
                                            .size
                                            .height *
                                            0.010,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius:
                                        BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                        color: Colors.red[200],
                                      ),
                                      alignment: Alignment.center,
                                      padding: const EdgeInsets.only(
                                          left: 0.0),
                                      height:  SizeConfig.blockSizeVertical * 05,
                                      width: SizeConfig.blockSizeVertical * 05,
                                      // child:
                                      //
                                      // FlatButton(
                                      //     padding: EdgeInsets.all(0),
                                      //     color: Colors.white,
                                      //     onPressed: ()  {
                                      //
                                      //       setState(() {
                                      //         add3ndimg = "Add";
                                      //       });
                                      //     },
                                      //     child:
                                      //
                                      //
                                      //     CameraimageURI == null ?
                                      //     Image.asset('assets/addmore.png', ) :
                                      //
                                      //     new Image.asset('assets/addmore.png')
                                      //
                                      //
                                      // ),
                                      child: TextButton(
                                        onPressed: () {
                                          setState(() {
                                            add3ndimg = "Add";
                                          });
                                        },
                                        style: TextButton.styleFrom(
                                          padding: EdgeInsets.all(0),
                                          backgroundColor: Colors.white,
                                        ),
                                        child: CameraimageURI == null
                                            ? Image.asset('assets/addmore.png')
                                            : Image.asset('assets/addmore.png'),
                                      ),

                                    ),
                                  ),


















                                ]),


      ),

















                            // 3rd Image
                            Visibility(
                              visible:  add3ndimg == "Add" ? true : false,
                              child:

                            Row(

                                mainAxisAlignment:
                                MainAxisAlignment.start,
                                crossAxisAlignment:
                                CrossAxisAlignment.center,
                                children: [


                                GestureDetector(
                                onTap: () {
                                  getImageFromCamera2();
                            },
                                child:
                                Container(
                                  margin: EdgeInsets.only(
                                    left: MediaQuery.of(context).size.height * 0.010,
                                    right:  MediaQuery.of(context).size.height * 0.002,
                                    top: MediaQuery.of(context).size.height * 0.002,
                                    bottom: MediaQuery.of(context).size.height * 0.025,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius:
                                    BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                    color: Colors.grey[200],
                                  ),
                                  alignment: Alignment.center,
                                  padding: const EdgeInsets.only(
                                      left: 0.0),
                                  height:  SizeConfig.blockSizeVertical * 09,
                                  child:

                                    Finalimage2URI == null ?
                                    Image.asset('assets/camera_icon_new.png') :

                                    new CircleAvatar(backgroundImage: new FileImage(Finalimage2URI!),
                                        radius: MediaQuery.of(context).size.height * 0.045),



                                   /* FlatButton(
                                      color: Colors.white,
                                      onPressed: ()  {
                                        // getLocation();

                                        // showBottomSheet();

                                        getImageFromCamera2();

                                      },
                                      child:
                                      Finalimage2URI == null ?
                                      Image.asset('assets/camera_icon_new.png') :

                                      new CircleAvatar(backgroundImage: new FileImage(Finalimage2URI),
                                          radius: MediaQuery.of(context).size.height * 0.045),


                                    ),*/

                                  ),
                                ),



                                  Visibility(
                                    visible:  CameraphotoBase642 == null && GalleryphotoBase64 == null ? true : false,
                                    child:
                                    Text('Capture Image',
                                        textAlign: TextAlign.start,
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context).size.height * 0.025,
                                        )),),




                                  Visibility(
                                    visible:  CameraphotoBase642 == null && GalleryphotoBase64 == null ? false : true,
                                    child:
                                    Text('Image Chosen  ',
                                        textAlign: TextAlign.start,
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context).size.height * 0.025,
                                        )),),




                                  Visibility(
                                    visible: CameraphotoBase642 == null && GalleryphotoBase64 == null ? false : true,
                                    child:
                                    ClipOval(
                                      child: Container(
                                        padding:
                                        const EdgeInsets.all(2.2),
                                        color: Colors.green[900],
                                        child: Icon(Icons.check,
                                            color: Colors.white,
                                            size:  MediaQuery.of(context).size.height * 0.020),
                                      ),
                                    ),),








                                  Visibility(
                                    visible: CameraphotoBase642 == null && GalleryphotoBase64 == null ? false : true,
                                    child:

                                    Container(

                                      margin: EdgeInsets.only(
                                        left:  MediaQuery.of(context)
                                            .size
                                            .height *
                                            0.020,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius:
                                        BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                        color: Colors.red[200],
                                      ),
                                      alignment: Alignment.center,
                                      padding: const EdgeInsets.only(
                                          left: 0.0),
                                      height:  SizeConfig.blockSizeVertical * 05,
                                      width: SizeConfig.blockSizeVertical * 05,
                                      // child:
                                      //
                                      // FlatButton(
                                      //     padding: EdgeInsets.all(0),
                                      //     color: Colors.white,
                                      //     onPressed: ()  {
                                      //       // getLocation();
                                      //
                                      //       //showBottomSheet();
                                      //
                                      //       getImageFromCamera2();
                                      //
                                      //     },
                                      //     child:
                                      //
                                      //
                                      //     CameraimageURI == null ?
                                      //     Image.asset('assets/remove.png', ) :
                                      //
                                      //     new Image.asset('assets/remove.png')
                                      //
                                      //
                                      // ),
                                      child: TextButton(
                                        onPressed: () {
                                          getImageFromCamera2();
                                        },
                                        style: TextButton.styleFrom(
                                          padding: EdgeInsets.all(0),
                                          backgroundColor: Colors.white,
                                        ),
                                        child: CameraimageURI == null
                                            ? Image.asset('assets/remove.png')
                                            : Image.asset('assets/remove.png'),
                                      ),

                                    ),
                                  ),


                                ]),

                            ),















                          ],
                        ),
                      ),
























        Visibility(
            visible: disablesubmitbutton == "true"
                ? false
                : true,
            child:

                      Container(
                        margin: EdgeInsets.symmetric(
                            vertical:  MediaQuery.of(context).size.height * 0.005,
                            horizontal: MediaQuery.of(context).size.height * 0.132),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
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
                        height:SizeConfig.blockSizeVertical * 07,
                        // child: FlatButton(
                        //   onPressed: () async {
                        //     validateentriesatsubmit();
                        //   },
                        //   child: Text("SUBMIT",
                        //       textAlign: TextAlign.center,
                        //       style: TextStyle(
                        //           color: Colors.white, fontSize: MediaQuery.of(context).size.height * 0.025)),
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
                              fontSize: MediaQuery.of(context).size.height * 0.025,
                            ),
                          ),
                        ),

                      ),
        )






                    ]),
              ),






















            ]),
          ),
        ),
      ),
    );
  }




  Future getImageFromCamera() async {

    var imageo = await ImagePicker().pickImage(source: ImageSource.camera);
    if( imageo == null) return ;
    var image = await FlutterImageCompress.compressAndGetFile(
      XFile(imageo.path).path,
      XFile(imageo.path).path + 'compressed.jpg',
      quality: 40,
    );
    if( image == null) return ;


    setState(() {
      _compressedCFile = image;
    });

    if( _compressedCFile != null) {
      File file = File(_compressedCFile!.path);
      int sizeInBytes = file.lengthSync();
      double sizeInMb = sizeInBytes / (1024 * 1024);
      print('${sizeInMb} in compressed MB');

      if (sizeInMb > .3){
        Fluttertoast.showToast(msg: "Image Size is Large", toastLength: Toast.LENGTH_LONG);
      } else{

        List<int> imageBytes = await image.readAsBytes();

        setState(() {
          CameraimageURI = XFile(image.path);
          FinalimageURI = File(CameraimageURI!.path);

          CameraphotoBase64 = base64Encode(imageBytes);
          FinalimageBase64 = CameraphotoBase64;
          print(CameraphotoBase64);
        });
      }
    }
    else {
      print('Compressed file is null.');
    }









/*

    //------------- Initially worked before compress----------->>>>>>>>>>>>

    var image = await ImagePicker().pickImage(source: ImageSource.camera);
    List<int> imageBytes = await image.readAsBytes();

    setState(() {
      CameraimageURI = image;

      FinalimageURI = File(CameraimageURI.path);
      CameraImagefileName = image.path.split('/').last;
      print(CameraImagefileName);
      print(CameraimageURI);
      // below 3 lines for base 64
      // List<int> imageBytes = image.readAsBytesSync();

      CameraphotoBase64 = base64Encode(imageBytes);

      FinalimageBase64 = CameraphotoBase64;
      print(CameraphotoBase64);
    });

    //------------------------------------------------------>>>>>>>>>>>>>
*/




  }



  Future getImageFromCamera1() async {

    var imageo = await ImagePicker().pickImage(source: ImageSource.camera);
    if (imageo == null) return;

    var image = await FlutterImageCompress.compressAndGetFile(
      XFile(imageo.path).path,
      XFile(imageo.path).path + 'compressed.jpg',
      quality: 40,
    );
    if (image == null) return;

    setState(() {
      _compressedC1File = image;
    });

    if( _compressedC1File != null) {
      File file = File(_compressedC1File!.path);
      int sizeInBytes = file.lengthSync();
      double sizeInMb = sizeInBytes / (1024 * 1024);
      print('${sizeInMb} in compressed 2nd MB');

      if (sizeInMb > .3){
        Fluttertoast.showToast(msg: "Image Size is Large", toastLength: Toast.LENGTH_LONG);
      } else{

        List<int> imageBytes = await image.readAsBytes();

        setState(() {
          CameraimageURI1 = XFile(image.path);
          Finalimage1URI = File(CameraimageURI1!.path);

          CameraphotoBase641 = base64Encode(imageBytes);
          Finalimage1Base64= CameraphotoBase641;
          print(CameraphotoBase641);
        });
      }
    }
    else {
      print('Compressed file is null.');
    }





  }


  Future getImageFromCamera2() async {

    var imageo = await ImagePicker().pickImage(source: ImageSource.camera);

    if (imageo == null) return;
    var image = await FlutterImageCompress.compressAndGetFile(
      XFile(imageo.path).path,
      XFile(imageo.path).path + 'compressed.jpg',
      quality: 40,
    );

    if (image == null) return;
    setState(() {
      _compressedC2File = image;
    });

    if( _compressedC2File != null) {
      File file = File(_compressedC2File!.path);

      int sizeInBytes = file.lengthSync();
      double sizeInMb = sizeInBytes / (1024 * 1024);
      print('${sizeInMb} in compressed 3rd MB');

      if (sizeInMb > .3){
        Fluttertoast.showToast(msg: "Image Size is Large", toastLength: Toast.LENGTH_LONG);
      } else{

        List<int> imageBytes = await image.readAsBytes();

        setState(() {
          CameraimageURI2 = XFile(image.path);
          Finalimage2URI = File(CameraimageURI2!.path);

          CameraphotoBase642 = base64Encode(imageBytes);
          Finalimage2Base64 = CameraphotoBase642;
          print(CameraphotoBase642);
        });
      }
    }
    else {
      print('Compressed file is null.');
    }





  }

  Future getImageFromGallery() async {
    //Opens Android/iOS Photo Gallery and waits for user to select an image
    // var image = await ImagePicker.pickImage(source: ImageSource.gallery);

    var image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if(image == null) return ;
    // for base64 type below 2 lines
    // GalleryimageResizedForBase64 = await FlutterNativeImage.compressImage(
    //     image.path,
    //     quality: 100,
    //     targetWidth: 120,
    //     targetHeight: 120);

      GalleryimageResizedForBase64 = await FlutterImageCompress.compressAndGetFile(
      image.path,
      "${image.path}_compressed.jpg",
      quality: 100,
      minWidth: 120,
      minHeight: 120,
    );
    setState(() async{
      GalleryimageURI = image;
      GalleryImagefileName = image.path.split('/').last;
      GalleryImagefileNamewithoutpicker = (GalleryImagefileName ?? '').substring(12, (GalleryImagefileName ?? '').length);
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

  /*  location.getLocation().then(
          (location) {
        currentLocation = location;
      },
    );*/


    location.onLocationChanged.listen((  currentLocation) {

      /*print("currentLocation");
      print(currentLocation.latitude);
      print(currentLocation.longitude);*/

    if(currentLocation.latitude != null && currentLocation.longitude != null) {
      latLng =  LatLng(currentLocation.latitude!, currentLocation.longitude!);
      currentlat =   currentLocation.latitude.toString();
      currentlang =   currentLocation.longitude.toString();
    }
    else {
      print("Location data not available.");
    }




      /*if (mounted == true) {
        setState(() {

          latLng =  LatLng(currentLocation.latitude, currentLocation.longitude);
          currentlat =   latLng.latitude.toString();
          currentlang =   latLng.longitude.toString();

        }
        );
      }*/






    }
    );

  }












  void validateentriesatsubmit() {

   /* randomvalonBedVisitFileName = getRandomString(5);
    nameforonBedVisitFileName = "OnBed" + _medcoPatientVisitDetailssub.caseId + randomvalonBedVisitFileName + ".jpg" ;

    randomvalMoneyCollectedFileName = getRandomString(5);
    nameforMoneyCollectedFileName = "MoneyCollected" + _medcoPatientVisitDetailssub.caseId + randomvalonBedVisitFileName + ".jpg" ;
*/

    connectivityservice.checkconnectivity().then((intenet) {
      if (intenet != null && intenet) {
        if (CameraphotoBase64 == null && CameraphotoBase641 == null && CameraphotoBase642 == null) {
          Fluttertoast.showToast(msg: 'Please Capture minimum 1 attachment', toastLength: Toast.LENGTH_LONG);
        }

        else if (ifselected == "Selected" && GalleryphotoBase64 == null ) {
          Fluttertoast.showToast(msg: 'Please Select Amount Collected Attachment', toastLength: Toast.LENGTH_LONG);
        }


        else {


          // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
          connectivityservice.checkconnectivity().then((intenet) async {
            if (intenet != null && intenet) {
              progressDialog?.showMaterial(
                  title: "Submitting Data", message: "Please wait");

              final OnBedPatientSubmitResponseList user = await apiService.submitforMedcoPatientdata(
                  _medcoPatientVisitDetailssub.patientId != null ? _medcoPatientVisitDetailssub.patientId! : "",
                  _medcoPatientVisitDetailssub.patientName != null ? _medcoPatientVisitDetailssub.patientName! : "",
                  widget.hospitalidval,
                  widget.Statusidval,

                  currentlat ?? '',
                  currentlang ?? '',

                  CameraphotoBase64 ?? '',
                  CameraphotoBase641 ?? '',
                  CameraphotoBase642 ?? ''
              );

              if (user.message != null) {
                progressDialog?.dismiss();



                final snackBar = SnackBar(
                  duration: const Duration(minutes: 5),
                  behavior: SnackBarBehavior.floating,
                  content: Text(user.message!,  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.normal,
                    fontSize:   MediaQuery.of(context).size.height * 0.024,
                  ),),
                  action: SnackBarAction(
                    label:"OK",
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                        builder: (BuildContext context) => NavigationHomeScreen("MedcoOnBed"),), (Route route) => false,);
                    },
                  ),
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);


               /* Fluttertoast.showToast(msg: user.message , toastLength: Toast.LENGTH_SHORT);
                Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                  builder: (BuildContext context) => NavigationHomeScreen("MedcoOnBed"),), (Route route) => false,);*/



              } else if (user.status != null) {
                progressDialog?.dismiss();

                setState(() {
                  disablesubmitbutton = "true";
                });

                final snackBar = SnackBar(
                  duration: const Duration(minutes: 5),
                  behavior: SnackBarBehavior.floating,
                  content: Text(user.status!,  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.normal,
                    fontSize:   MediaQuery.of(context).size.height * 0.024,
                  ),),
                  action: SnackBarAction(
                    label:"OK",
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                        builder: (BuildContext context) => NavigationHomeScreen("MedcoOnBed"),), (Route route) => false,);
                    },
                  ),
                );

                ScaffoldMessenger.of(context).showSnackBar(snackBar);





                /* Fluttertoast.showToast(msg: user.message , toastLength: Toast.LENGTH_SHORT);
                Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                  builder: (BuildContext context) => NavigationHomeScreen("MedcoOnBed"),), (Route route) => false,);*/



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
