import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:video_compress/video_compress.dart';
import 'package:ysr_mithra/Components/progress_dialog.dart';
import 'package:ysr_mithra/Components/video_compress_api.dart';
import 'package:ysr_mithra/models/PDischargeFeedBean.dart';
import 'package:ysr_mithra/models/Quality_Assessment_bean.dart';
import 'package:ysr_mithra/models/dischargefeedbackdetails.dart';
import 'package:ysr_mithra/models/getmithradetails.dart';
import 'package:ysr_mithra/models/getmithradetailsmain.dart';
import 'package:ysr_mithra/models/getspecialities.dart';
import 'package:flutter/services.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:ysr_mithra/models/login_model.dart';
import 'package:ysr_mithra/screens/Login/login_screen.dart';
import 'package:ysr_mithra/screens/Navigation/navigation_home_screen.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';
import 'package:ysr_mithra/utils/user_secure_storage.dart';
import 'package:location/location.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:image_picker/image_picker.dart';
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
import 'package:intl/intl.dart';
import 'package:flutter_svg/flutter_svg.dart';




class PatientDischargeFeedbackSubmit extends StatefulWidget {

  String hospitalid ;

  PatientDischargeFeedbackSubmit(this.hospitalid, {Key? key})
      : super(key: key);


  @override
  _PatientDischargeFeedbackSubmitState createState() => _PatientDischargeFeedbackSubmitState();
}

class _PatientDischargeFeedbackSubmitState extends State<PatientDischargeFeedbackSubmit> {

  // static final GlobalKey<FormFieldState<String>> _remarksFormKey = GlobalKey<FormFieldState<String>>();


  // GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  APIService apiService = new APIService();
  ExceptionHandle excep = new ExceptionHandle();
  ProgressDialog? progressDialog;
  CustomAlert customalert = new CustomAlert();
  DateTime? nowtime;
   final scaffoldKey = GlobalKey<ScaffoldState>();

  static final GlobalKey<FormFieldState<String>> _remarksFormKey = GlobalKey<FormFieldState<String>>();


  String? Currenttimevalue;
  LoginRequestModel loginRequestModel = new LoginRequestModel();
  ConnectivityService connectivityservice = new ConnectivityService();
  TextEditingController firstEditTextController = TextEditingController();
  TextEditingController secondEditTextController = TextEditingController();


  TextEditingController surg_amt_moneyController = TextEditingController();
  TextEditingController med_amt_moneyController = TextEditingController();
  TextEditingController inv_amt_moneyController = TextEditingController();
  TextEditingController total_amt_moneyController = TextEditingController();


  TextEditingController remarksEditTextController = TextEditingController();
  String? useridValue;

  List<GetSpecialities> specialitieslistmain = [];
  GetSpecialities? getspecialities;
  PDischargeFeedBean? user;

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

  String? patientName;
  String? hospName;
  String? admissionDate;
  String? dischargedate;
  String? hospitalidname;

  String? caseIdsend;

  String? ErrorMessage;




  XFile? FinalProfileimageURI;
  File? FinalProfileimageResizedForBase64;
  String? FinalProfilephotoBase64 = null;
  String? FinalProfileImagefileName;
  String? FinalProfileImagefileNamewithoutpicker;
  XFile? _compressedCFile;


  XFile? FinalProfilephotoURI;
  File? FinalProfilephotoResizedForBase64;
  String? FinalProfileimgBase64 = null;
  String? FinalProfilephotofileName;
  String? FinalProfilephotofileNamewithoutpicker;
  XFile? _compressedCFilephoto;

  static LatLng? latLng;
  String currentlat = "" ;
  String currentlang = "";
  String? hospitalid;



  String? surg_amt_money ;
  String? med_amt_money ;
  String? inv_amt_money ;
  String? total_amt_money;


  int? surg_amt_moneyint;
  int? med_amt_moneyint ;
  int? inv_amt_moneyint ;
  int? total_amt_moneyint;


  final ImagePicker _picker = ImagePicker();

  VideoPlayerController? _controller;

  int? videoSize;

  var sizefinal;

  String? videoPath;

  GenThumbnailImage? _futureImage;

  MediaInfo? compressedVideoInfo;







  Widget _previewVideo() {
    if (_controller == null) {
      return const Text(
        'You have not yet captured a video',
        textAlign: TextAlign.center,
      );
    }

    return Padding(
      padding: EdgeInsets.only(
          left: MediaQuery.of(context).size.height * 0.005,
          right: MediaQuery.of(context).size.height * 0.005,
          top: MediaQuery.of(context).size.height * 0.005,
          bottom:  MediaQuery.of(context).size.height * 0.030,
      ),
      child: AspectRatioVideo(_controller!),
    );
  }



  Future<void> _playVideo(PickedFile file) async {

    if (file != null && mounted) {
      print("Loading Video");
      await _disposeVideoController();
       VideoPlayerController controller;
      /*if (kIsWeb) {
        controller = VideoPlayerController.network(file.path);
      } else {*/
      controller = VideoPlayerController.file(File(file.path));
      //}
      _controller = controller;
      // In web, most browsers won't honor a programmatic call to .play
      // if the video has a sound track (and is not muted).
      // Mute the video so it auto-plays in web!
      // This is not needed if the call to .play is the result of user
      // interaction (clicking on a "play" button, for example).

      //await controller.setVolume(volume);


     /* await controller.initialize();
      await controller.setLooping(true);
      await controller.play();*/
      setState(() {});
    }
    else
    {
      print("Loading Video error");
    }
  }
  Future<void> _disposeVideoController() async {
    /*  if (_toBeDisposed != null) {
      await _toBeDisposed!.dispose();
    }
    _toBeDisposed = _controller;*/
    _controller = null;
  }








  Future compressVideo(File fileVideo ) async{
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) =>Dialog(child: ProgressDialogWidget()));
    final info =await VideoCompressApi.compressVideo(fileVideo);
    if(info == null) return ;
    File file = File(info.path ?? '');

    setState(() {
      compressedVideoInfo=info;
      print(compressedVideoInfo);
      List<int> imageBytes = file.readAsBytesSync();
      FinalProfilephotoBase64 = base64Encode(imageBytes);
      print(FinalProfilephotoBase64);
      print(FinalProfilephotoBase64);
    });
    Navigator.of(context).pop();
  }





  // SharedPreferences prefs;

  @override
  void initState() {
    // getSharedPrefs();


    /*if(currentlat == "" && currentlang == "" ){
      getLocation();
    }*/

    getLocation();

/*
    if (widget.hospitalid != null) {
     hospitalid = widget.hospitalid;
      }*/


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




  // getLocation() async {
  //   var location = new Location();
  //   location.onLocationChanged().listen((  currentLocation) {
  //     print("currentLocation");
  //     print(currentLocation.latitude);
  //     print(currentLocation.longitude);
  //    if (mounted) {
  //       setState(() {
  //         latLng =  LatLng(currentLocation.latitude, currentLocation.longitude);
  //         currentlat =   latLng.latitude.toString();
  //         currentlang =   latLng.longitude.toString();
  //       });
  //     }
  //    /* setState(() {
  //       latLng =  LatLng(currentLocation.latitude, currentLocation.longitude);
  //       currentlat =   latLng.latitude.toString();
  //       currentlang =   latLng.longitude.toString();
  //     });*/
  //   });
  // }
  getLocation() async {
    var location = Location();

    location.onLocationChanged.listen((currentLocation) {
      if (currentLocation.latitude != null && currentLocation.longitude != null) {
        print("Latitude: ${currentLocation.latitude}, Longitude: ${currentLocation.longitude}");

        if (mounted) {
          setState(() {
            latLng = LatLng(
              currentLocation.latitude!,
              currentLocation.longitude!,
            );
            currentlat = latLng!.latitude.toString();
            currentlang = latLng!.longitude.toString();
          });
        }
      } else {
        print("Location data not available.");
      }
    });
  }
  void _handle1questionchanges(int value) {
    setState(() {
      _1questionvalue = value;
      switch (_1questionvalue) {
        case 0:
          _1questionvaluesend = "R01";
/*          Fluttertoast.showToast(
              msg: 'Correct !', toastLength: Toast.LENGTH_SHORT);*/
          break;

        case 1:
          _1questionvaluesend = "R02";
/*         Fluttertoast.showToast(
              msg: 'Try again !', toastLength: Toast.LENGTH_SHORT);*/
          break;

        case 2:
          _1questionvaluesend = "R03";
/*         Fluttertoast.showToast(
              msg: 'Try again !', toastLength: Toast.LENGTH_SHORT);*/
          break;
      }
    });
  }

  void _handle2questionchanges(int value2) {
    setState(() {
      _2questionvalue = value2;
      switch (_2questionvalue) {
        case 5:
          _2questionvaluesend = "R04";
          break;

        case 0:
          _2questionvaluesend = "R05";
          break;
      }
    });
  }

  void _handle3questionchanges(int value) {
    setState(() {
      _3questionvalue = value;
      switch (_3questionvalue) {
        case 10:
          _3questionvaluesend = "R06";
          break;
        case 0:
          _3questionvaluesend = "R07";
          break;
      }
    });
  }

  void _handle4questionchanges(int value) {
    setState(() {
      _4questionvalue = value;
      switch (_4questionvalue) {
        case 0:
          _4questionvaluesend = "R08";
          break;
        case 1:
          _4questionvaluesend = "R09";
          break;

      }
    });
  }

  void _handle5questionchanges(int value) {
    setState(() {
      _5questionvalue = value;
      switch (_5questionvalue) {
        case 0:
          _5questionvaluesend = "R10";
          break;
        case 1:
          _5questionvaluesend = "R11";
          break;
      }
    });
  }

  void _handle6questionchanges(int value) {
    setState(() {
      _6questionvalue = value;
      switch (_6questionvalue) {
        case 0:
          _6questionvaluesend = "R12";
          break;
        case 1:
          _6questionvaluesend = "R13";
          break;
      }
    });
  }

  void _handle7questionchanges(int value) {

    setState(() {
      _7questionvalue = value;
      switch (_7questionvalue) {
        case 0:
          _7questionvaluesend = "R14";
          break;
        case 1:
          _7questionvaluesend = "R16";
          break;
        case 2:
          _7questionvaluesend = "R18";
          break;
      }
    });
  }

  void _handle8questionchanges(int value) {
    setState(() {
      _8questionvalue = value;
      switch (_8questionvalue) {
        case 0:
          _8questionvaluesend = "R19";
          break;
        case 1:
          _8questionvaluesend = "R21";
          break;
        case 2:
          _8questionvaluesend = "R23";
          break;
      }
    });
  }

  void _handle9questionchanges(int value) {
    setState(() {
      _9questionvalue = value;
      switch (_9questionvalue) {
        case 0:
          _9questionvaluesend = "R24";
          break;
        case 1:
          _9questionvaluesend = "R26";
          break;
        case 2:
          _9questionvaluesend = "R28";
          break;
      }
    });
  }

  void _handle10sub1iquestionchanges(int value) {
    setState(() {
      _10sub1iquestionvalue = value;
      switch (_10sub1iquestionvalue) {
        case 0:
          _10sub1iquestionvaluesend = "R29";
          break;
        case 1:
          _10sub1iquestionvaluesend = "R31";
          break;
        case 2:
          _10sub1iquestionvaluesend = "R33";
          break;
      }
    });
  }

  void _handle10sub1iiquestionchanges(int value) {
    setState(() {
      _10sub1iiquestionvalue = value;
      switch (_10sub1iiquestionvalue) {
        case 0:
          _10sub1iiquestionvaluesend = "R34";
          break;
        case 1:
          _10sub1iiquestionvaluesend = "R36";
          break;
        case 2:
          _10sub1iiquestionvaluesend = "R38";
          break;
      }
    });
  }

  void _handle10sub1iiiquestionchanges(int value) {
    setState(() {
      _10sub1iiiquestionvalue = value;
      switch (_10sub1iiiquestionvalue) {
        case 0:
          _10sub1iiiquestionvaluesend = "R39";
          break;
        case 1:
          _10sub1iiiquestionvaluesend = "R41";
          break;
        case 2:
          _10sub1iiiquestionvaluesend = "R42";
          break;
      }
    });
  }

  void _handle10sub2iquestionchanges(int value) {
    setState(() {
      _10sub2iquestionvalue = value;
      switch (_10sub2iquestionvalue) {
        case 0:
          _10sub2iquestionvaluesend = "R43";
          break;
        case 1:
          _10sub2iquestionvaluesend = "R45";
          break;
        case 2:
          _10sub2iquestionvaluesend = "R46";
          break;
      }
    });
  }




  Future getImageFromCamera() async {

    /*//Opens Android/iOS camera and waits for user to take a picture.
    var image = await ImagePicker.pickImage(source: ImageSource.camera);
    // for base64 type below 2 lines
    CameraimageResizedForBase64 = await FlutterNativeImage.compressImage(
        image.path,
        quality: 100,
        targetWidth: 120,
        targetHeight: 120);

    setState(() {
      CameraimageURI = image;
      CameraImagefileName = image.path.split('/').last;
      print(CameraImagefileName);
      print(CameraimageURI);
      // below 3 lines for base 64
      List<int> imageBytes = image.readAsBytesSync();
      CameraphotoBase64 = base64Encode(imageBytes);
      print(CameraphotoBase64);
    });

*/



    var imageo = await ImagePicker().pickImage(source: ImageSource.camera);

    if (imageo == null) return;

    var image = await FlutterImageCompress.compressAndGetFile(
      XFile(imageo.path).path,
      XFile(imageo.path).path + 'compressed.jpg',
      // imageo.path,
      // '${imageo.path}compressed.jpg',
      quality: 40,
    );


    if (image == null) return;
    setState(() {
      _compressedCFile = image;
    });

    if( _compressedCFile != null){
      File file = File(_compressedCFile!.path);
      int sizeInBytes = file.lengthSync();
      double sizeInMb = sizeInBytes / (1024 * 1024);
      print('${sizeInMb} in compressed MB');
  print(sizeInMb > .3);
      if (sizeInMb > .3){
        Fluttertoast.showToast(msg: "Image Size is Large", toastLength: Toast.LENGTH_LONG);
      } else {
        print("inside else");
        List<int> imageBytes = await image?.readAsBytes() ?? [];
print("base64Encode(imageBytes): ${base64Encode(imageBytes)}");
print("asdasd1231321312");
        setState(() {
          FinalProfileimageURI = XFile(image.path);
          // FinalimageURI = File(CameraimageURI.path);

          FinalProfilephotoBase64 = base64Encode(imageBytes);
          // FinalimageBase64 = CameraphotoBase64;
          print("FinalProfilephotoBase64: ${FinalProfilephotoBase64}");
        });
      }
    }
    else {
      print('Compressed file is null.');
    }



  }











  Future getPhotoFromCamera() async {



    var imageo = await ImagePicker().pickImage(source: ImageSource.camera);

print("imageo: $imageo");
    if (imageo == null) return;
    var image = await FlutterImageCompress.compressAndGetFile(
      XFile(imageo.path).path,
      XFile(imageo.path).path + 'compressed.jpg',
      quality: 40,
    );

    if (image == null) return;

    setState(() {
      _compressedCFilephoto = image;
    });
    if(_compressedCFilephoto != null){
      File file = File(_compressedCFile!.path);
      int sizeInBytes = file.lengthSync();
      double sizeInMb = sizeInBytes / (1024 * 1024);
      print('${sizeInMb} in compressed MB');

      if (sizeInMb > .3){
        Fluttertoast.showToast(msg: "Image Size is Large", toastLength: Toast.LENGTH_LONG);
      } else {
        List<int> imageBytes = await image?.readAsBytes() ?? [] ;

        setState(() {
          FinalProfilephotoURI = XFile(image.path);
          // FinalimageURI = File(CameraimageURI.path);

          FinalProfileimgBase64 = base64Encode(imageBytes);
          // FinalimageBase64 = CameraphotoBase64;
          print("FinalProfileimgBase64: $FinalProfileimgBase64");
        });
      }
    }
    else {
      print('Compressed file is null.');
    }



    /*setState(() async{
      FinalProfilephotoURI = image;
      FinalProfilephotofileName = image.path.split('/').last;
      print(FinalProfilephotofileName);
      print(FinalProfilephotoURI);
      // below 3 lines for base 64
      // List<int> imageBytes = image.readAsBytesSync();

      List<int> imageBytes = await image.readAsBytes();


      FinalProfileimgBase64 = base64Encode(imageBytes);
      print(FinalProfileimgBase64);
    });*/






  }






  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    progressDialog = ProgressDialog(context: context, barrierDismissible: false);

    TextStyle style16headerkey =
    new TextStyle(inherit: true, fontSize: 16.0, color: Colors.white);
    TextStyle style16valuekey =
    new TextStyle(inherit: true, fontSize: 16.0, color: Colors.black);
    TextStyle style20headeralert =
    new TextStyle(inherit: true, fontSize: 20.0, color: Colors.redAccent);
    TextStyle style17QName =
    new TextStyle(inherit: true, fontSize: 17.0, color: Colors.black);

    return

     /* WillPopScope(
        onWillPop: () {
      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
        builder: (BuildContext context) => NavigationHomeScreen("PatientDischargeFeed"),), (Route route) => false,);
    },
    child:*/


      Scaffold(
       resizeToAvoidBottomInset: false,

       key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(

        backgroundColor: Colors.white70,
        iconTheme: IconThemeData(color: Colors.black),

        title: Text(
          "చికిత్సపై పేషెంట్ అభిప్రాయ సేకరణ పత్రము",
          style: new TextStyle(
            fontSize: 18.0,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        // leading: Icon(Icons.menu),
        // backgroundColor: Colors.redAccent,

        /* actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
          ]*/

      ),
      body: Material(
        child: FutureBuilder<dynamic>(
          future: apiService.getdischargefeedbackdetails(widget.hospitalid),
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
                if (snapshot.data.getdischargefeedreslist.isEmpty) {
                  List<DistFeedDetails> list = snapshot.data.getdischargefeedreslist;
                  DistFeedDetails getdetails = list[0];
                  patientName = getdetails.patientName;
                  hospName = getdetails.hospName;
                  admissionDate = getdetails.admissionDate;
                  dischargedate = getdetails.dischargeDate;
                  caseIdsend = getdetails.caseId;
                }
              }
              catch (_) {
                excep = snapshot.data;

                if (excep.message != null) {
                  ErrorMessage = excep.message;
                  Fluttertoast.showToast(
                      msg: ErrorMessage!, toastLength: Toast.LENGTH_LONG);
                  /* final snackBar = SnackBar(content: Text(excep.message));
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                  */
                  return Container();
                } else {
                  customalert.showError(context);
                  return Container();
                }
              }

              List<DistFeedDetails> list = snapshot.data
                  .getdischargefeedreslist;
              DistFeedDetails getdetails = list[0];
              patientName = getdetails.patientName;
              hospName = getdetails.hospName;
              admissionDate = getdetails.admissionDate;
              dischargedate = getdetails.dischargeDate;
              caseIdsend = getdetails.caseId;

              return

                Material(
                    child:Scrollbar(
                child: Form(
                  child:

                    ListView(
                  children: <Widget>[


                    Container(

                      margin: EdgeInsets.all(
                          MediaQuery
                              .of(context)
                              .size
                              .height * 0.002),

                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              stops: [0.5, 0.9],
                              colors: [Colors.white, Colors.white])),


                      child:


                      Card(


                        // color: Colors.green[500],
                        // color: Colors.blueGrey[50],
                        // color:    [Colors.green[400], Colors.green[300]],
                        child:

                        Container(

                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  stops: [0.5, 0.9],
                                  colors: [
                                    Colors.blue[400]!,
                                    Colors.blue[300]!
                                  ])),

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
                                  .height * 0.003),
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

                                  /*  margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/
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
                                                  .height * 0.010),
                                          child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment: MainAxisAlignment
                                                  .start,
                                              crossAxisAlignment: CrossAxisAlignment
                                                  .start,
                                              children: <Widget>[


                                                Expanded(
                                                  flex: 4,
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
                                                                  0.00,
                                                              right: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height * 0.0,
                                                              bottom: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005),
                                                          child:
                                                          Text("పేషెంట్ పేరు",
                                                            style: TextStyle(
                                                              // color: Colors.blue[600],
                                                                color: Colors
                                                                    .black,
                                                                fontWeight: FontWeight
                                                                    .bold,
                                                                fontSize: MediaQuery
                                                                    .of(context)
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
                                                                  0.005,
                                                              right: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.00,
                                                              bottom: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.0),
                                                          width: double
                                                              .infinity,
                                                          child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment
                                                                  .start,
                                                              mainAxisAlignment: MainAxisAlignment
                                                                  .start,
                                                              children: <
                                                                  Widget>[

                                                                Container(
                                                                  padding: EdgeInsets
                                                                      .only(
                                                                      left: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00,
                                                                      right: 0,
                                                                      top: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.0,
                                                                      bottom: MediaQuery
                                                                          .of(
                                                                          context)
                                                                          .size
                                                                          .height *
                                                                          0.00),
                                                                  child: Row(
                                                                      mainAxisSize: MainAxisSize
                                                                          .max,
                                                                      mainAxisAlignment: MainAxisAlignment
                                                                          .start,
                                                                      crossAxisAlignment: CrossAxisAlignment
                                                                          .start,
                                                                      children: <
                                                                          Widget>[


                                                                        Expanded(
                                                                          flex: 1,
                                                                          child:
                                                                          Column(
                                                                              mainAxisAlignment: MainAxisAlignment
                                                                                  .start,
                                                                              crossAxisAlignment: CrossAxisAlignment
                                                                                  .start,
                                                                              children: <
                                                                                  Widget>[
                                                                                Container(
                                                                                  padding: EdgeInsets
                                                                                      .only(
                                                                                      left: MediaQuery
                                                                                          .of(
                                                                                          context)
                                                                                          .size
                                                                                          .height *
                                                                                          0.00,
                                                                                      right: MediaQuery
                                                                                          .of(
                                                                                          context)
                                                                                          .size
                                                                                          .height *
                                                                                          0.005,
                                                                                      top: MediaQuery
                                                                                          .of(
                                                                                          context)
                                                                                          .size
                                                                                          .height *
                                                                                          0.0,
                                                                                      bottom: MediaQuery
                                                                                          .of(
                                                                                          context)
                                                                                          .size
                                                                                          .height *
                                                                                          0.005),
                                                                                  child:
                                                                                  Text(
                                                                                    ":",
                                                                                    style: TextStyle(
                                                                                        color: Colors
                                                                                            .black,
                                                                                        fontWeight: FontWeight
                                                                                            .bold,
                                                                                        fontSize: MediaQuery
                                                                                            .of(
                                                                                            context)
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
                                                                              mainAxisAlignment: MainAxisAlignment
                                                                                  .start,
                                                                              crossAxisAlignment: CrossAxisAlignment
                                                                                  .start,
                                                                              children: <
                                                                                  Widget>[


                                                                                Text(
                                                                                  patientName !=
                                                                                      null
                                                                                      ? "${patientName}"
                                                                                      : "Patient Name",
                                                                                  style: TextStyle(
                                                                                      color: Colors
                                                                                          .black,
                                                                                      // fontWeight: FontWeight.bold,
                                                                                      fontSize: MediaQuery
                                                                                          .of(
                                                                                          context)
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

                                  /*  margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/
                                  child: Column(
                                      crossAxisAlignment: CrossAxisAlignment
                                          .start,
                                      mainAxisAlignment: MainAxisAlignment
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
                                                  .height * 0.010),
                                          child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment: MainAxisAlignment
                                                  .start,
                                              crossAxisAlignment: CrossAxisAlignment
                                                  .start,
                                              children: <Widget>[


                                                Expanded(
                                                  flex: 4,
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
                                                                  0.00,
                                                              right: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height * 0.0,
                                                              bottom: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005),
                                                          child:
                                                          Text("ఆసుపత్రి పేరు",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontWeight: FontWeight
                                                                    .bold,
                                                                // color: Colors.blue[600],
                                                                fontSize: MediaQuery
                                                                    .of(context)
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
                                                      mainAxisAlignment: MainAxisAlignment
                                                          .start,
                                                      crossAxisAlignment: CrossAxisAlignment
                                                          .start,
                                                      children: <Widget>[
                                                        Text(
                                                          hospName != null
                                                              ? ": ${hospName}"
                                                              : "Hospital Name",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black,
                                                              // fontWeight: FontWeight.bold,
                                                              fontSize: MediaQuery
                                                                  .of(context)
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

                                  /*  margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/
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
                                                  .height * 0.010),
                                          child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment: MainAxisAlignment
                                                  .start,
                                              crossAxisAlignment: CrossAxisAlignment
                                                  .start,
                                              children: <Widget>[


                                                Expanded(
                                                  flex: 4,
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
                                                                  0.00,
                                                              right: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height * 0.0,
                                                              bottom: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005),
                                                          child:
                                                          Text("అడ్మిషన్ తేది",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontWeight: FontWeight
                                                                    .bold,
                                                                // color: Colors.blue[600],
                                                                fontSize: MediaQuery
                                                                    .of(context)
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
                                                      mainAxisAlignment: MainAxisAlignment
                                                          .start,
                                                      crossAxisAlignment: CrossAxisAlignment
                                                          .start,
                                                      children: <Widget>[
                                                        Text(
                                                          admissionDate != null
                                                              ? ": ${admissionDate}"
                                                              : "Admission date",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black,
                                                              // fontWeight: FontWeight.bold,
                                                              fontSize: MediaQuery
                                                                  .of(context)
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

                                  /*  margin: EdgeInsets.all(
                                        MediaQuery.of(context).size.height *
                                            0.005),*/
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
                                                  .height * 0.010),
                                          child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment: MainAxisAlignment
                                                  .start,
                                              crossAxisAlignment: CrossAxisAlignment
                                                  .start,
                                              children: <Widget>[


                                                Expanded(
                                                  flex: 4,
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
                                                                  0.00,
                                                              right: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005,
                                                              top: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height * 0.0,
                                                              bottom: MediaQuery
                                                                  .of(context)
                                                                  .size
                                                                  .height *
                                                                  0.005),
                                                          child:
                                                          Text(
                                                            "డిశ్చార్జ్ తేది",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontWeight: FontWeight
                                                                    .bold,
                                                                // color: Colors.blue[600],
                                                                fontSize: MediaQuery
                                                                    .of(context)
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
                                                      mainAxisAlignment: MainAxisAlignment
                                                          .start,
                                                      crossAxisAlignment: CrossAxisAlignment
                                                          .start,
                                                      children: <Widget>[
                                                        Text(
                                                          dischargedate !=
                                                              null
                                                              ? ": ${dischargedate}"
                                                              : "Discharge date",
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black,
                                                              // fontWeight: FontWeight.bold,
                                                              fontSize: MediaQuery
                                                                  .of(context)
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


                    Container(
                        margin: EdgeInsets.only(
                            top: MediaQuery
                                .of(context)
                                .size
                                .height * 0.006,
                            left: MediaQuery
                                .of(context)
                                .size
                                .height * 0.016,
                            right: MediaQuery
                                .of(context)
                                .size
                                .height * 0.012,
                            bottom:
                            MediaQuery
                                .of(context)
                                .size
                                .height * 0.006),
                        child: Text(
                            "డాII ఎన్ టి ఆర్ వైద్య సేవ పథకం క్రింద మీరు పొందిన చికిత్స గురించిన మీ అమూల్యమైన అభిప్రాయాన్ని అందించి మరింత నాణ్యమైన సేవలను మీకందించడానికి తోడ్పడండి",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                                inherit: true, fontSize: 20.0, color: Colors
                                .black))),
                    // color: Colors.deepPurple, fontSize: 16))),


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
                          MediaQuery
                              .of(context)
                              .size
                              .height * 0.012),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding: EdgeInsets.only(
                                  top: MediaQuery
                                      .of(context)
                                      .size
                                      .height *
                                      0.006,
                                  bottom: MediaQuery
                                      .of(context)
                                      .size
                                      .height *
                                      0.006,
                                  left: MediaQuery
                                      .of(context)
                                      .size
                                      .height *
                                      0.008),
                              child: Text(
                                  "1. ఆసుపత్రికి వచ్చినప్పటినుంచి బెడ్ కేటాయింపుకు తీసుకున్న సమయం?",
                                  style: style17QName)),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[


                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("0 నుండి 30 నిమిషాలు",
                                    style: TextStyle(
                                      color: _1questionvaluesend == "R01"
                                          ? Colors.white
                                          : Colors.black,

                                    )
                                ),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _1questionvaluesend == "R01"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle1questionchanges(0),
                              ),

                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("30 నుండి 60 నిమిషాలు",
                                    style: TextStyle(
                                      color: _1questionvaluesend == "R02"
                                          ? Colors.white
                                          : Colors.black,

                                    )
                                ),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _1questionvaluesend == "R02"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle1questionchanges(1),
                              ),

                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("ఒక గంట కంటే ఎక్కువ",
                                    style: TextStyle(
                                      color: _1questionvaluesend == "R03"
                                          ? Colors.white
                                          : Colors.black,

                                    )
                                ),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _1questionvaluesend == "R03"
                                    ? Colors.red
                                    : Colors.white,
                                onPressed: () => _handle1questionchanges(2),
                              ),


                              /*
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
                                  ]),*/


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
                                  "2. మీరు ఆసుపత్రిలో చేరడానికి వైద్యమిత్ర సహాయం చేశారా?",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[


                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("బాగుంది",
                                    style: TextStyle(
                                      color: _2questionvaluesend == "R04"
                                          ? Colors.white
                                          : Colors.black,

                                    )
                                ),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _2questionvaluesend == "R04"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle2questionchanges(5),
                              ),

                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("బాగాలేదు",
                                    style: TextStyle(
                                      color: _2questionvaluesend == "R05"
                                          ? Colors.white
                                          : Colors.black,

                                    )
                                ),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _2questionvaluesend == "R05"
                                    ? Colors.red
                                    : Colors.white,
                                onPressed: () => _handle2questionchanges(0),
                              ),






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
                                  "3. ఆసుపత్రికి చేరిన సమయం నుండి డిశ్చార్జ్ అయ్యే వరకు డబ్బు వసూలు చేయకుండా ఆసుపత్రి అన్ని సేవలను (సంప్రదింపులు/ శస్త్రచికిత్స) ఉచితంగా అందించారా ?",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[




                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("అవును",  style: TextStyle(
                                    color: _3questionvaluesend == "R06"
                                        ? Colors.white
                                        : Colors.black,

                                )
                                ),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _3questionvaluesend == "R06"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle3questionchanges(10),
                              ),

                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("కాదు",
                                    style: TextStyle(
                                      color: _3questionvaluesend == "R07"
                                          ? Colors.white
                                          : Colors.black,

                                    )
                                ),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _3questionvaluesend == "R07"
                                    ? Colors.red
                                    : Colors.white,
                                onPressed: () => _handle3questionchanges(0),
                              ),







                            ],
                          ),
                        ],
                      ),
                    ),









                    Visibility(
                      visible: _3questionvaluesend == "R07"
                          ? true
                          : false,
                      child: Container(
                        padding:  EdgeInsets.symmetric(
                            vertical: 0, horizontal: MediaQuery.of(context)
                            .size
                            .height *
                            0.024),
                        child: Column(
                            mainAxisAlignment:
                            MainAxisAlignment.start,
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: <Widget>[

                              Container(
                                margin: EdgeInsets.only(
                                    bottom: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.012,
                                    right: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.120),
                                decoration: BoxDecoration(
                                  borderRadius:
                                  BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                  color: Colors.grey[200],
                                ),
                                alignment: Alignment.centerLeft,
                                padding:
                                EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.018),
                                height: SizeConfig.blockSizeVertical * 07,
                                child: TextFormField(
                                  controller:
                                  surg_amt_moneyController,
                                  autofocus: false,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(
                                        10),
                                    FilteringTextInputFormatter.allow(
                                        RegExp('[0-9]'))
                                  ],
                                  // controller: NWHAarogyamithracontactNo,
                                  keyboardType: TextInputType.number,

                                  onChanged: (value) {

                                    if(value.isNotEmpty){

                                      setState(() {
                                        surg_amt_money = value;
                                        med_amt_money = med_amt_moneyController.text != "" ? med_amt_moneyController.text : "0" ;
                                        inv_amt_money = inv_amt_moneyController.text != "" ? inv_amt_moneyController.text : "0" ;

                                        surg_amt_moneyint = int.parse(surg_amt_money!);
                                        med_amt_moneyint = int.parse(med_amt_money!);
                                        inv_amt_moneyint = int.parse(inv_amt_money!);
                                        total_amt_moneyint = surg_amt_moneyint! + med_amt_moneyint! + inv_amt_moneyint! ;

                                        total_amt_money = total_amt_moneyint.toString();
                                        total_amt_moneyController.text = total_amt_money!;
                                      });

                                    }
                                    else {

                                      setState(() {
                                        surg_amt_money = surg_amt_moneyController.text;
                                        med_amt_money = med_amt_moneyController.text;

                                        surg_amt_moneyint  = 0;
                                        med_amt_moneyint = int.parse(med_amt_money!);
                                        inv_amt_moneyint = 0 ;
                                        total_amt_moneyint = surg_amt_moneyint! + med_amt_moneyint! + inv_amt_moneyint! ;

                                        total_amt_money = total_amt_moneyint.toString();
                                        total_amt_moneyController.text = total_amt_money!;
                                      });

                                    }


                                  },

                                  decoration: new InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "ఖర్చు ఎంత అయినదో తెలపండి",
                                    hintStyle: TextStyle(
                                        color: Colors.black26,
                                        fontSize: MediaQuery.of(context).size.height * 0.025),
                                  ),
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: MediaQuery.of(context).size.height * 0.025),
                                ),
                              ),
                            ]),
                      ),
                    ),





                    //Early question 5 Now question 4
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                              EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "4. డాక్టర్ గారు సూచించిన మందులన్నీ ఉచితంగా ఇవ్వబడ్డాయి?",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[


                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("అవును",
                                    style: TextStyle(
                                      color:_5questionvaluesend == "R10"
                                          ? Colors.white
                                          : Colors.black,
                                    )
                                ),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _5questionvaluesend == "R10"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle5questionchanges(0),
                              ),

                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("కాదు",
                                    style: TextStyle(
                                      color: _5questionvaluesend == "R11"
                                          ? Colors.white
                                          : Colors.black,
                                    )
                                ),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _5questionvaluesend == "R11"
                                    ? Colors.red
                                    : Colors.white,
                                onPressed: () => _handle5questionchanges(1),
                              ),



                            ],
                          ),
                        ],
                      ),
                    ),








                    Visibility(
                      visible: _5questionvaluesend == "R11"
                          ? true
                          : false,
                      child: Container(
                        padding:  EdgeInsets.symmetric(
                            vertical: 0, horizontal: MediaQuery.of(context)
                            .size
                            .height *
                            0.024),
                        child: Column(
                            mainAxisAlignment:
                            MainAxisAlignment.start,
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: <Widget>[

                              Container(
                                margin: EdgeInsets.only(
                                    bottom: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.012,
                                    right: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.120),
                                decoration: BoxDecoration(
                                  borderRadius:
                                  BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                  color: Colors.grey[200],
                                ),
                                alignment: Alignment.centerLeft,
                                padding:
                                EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.018),
                                height: SizeConfig.blockSizeVertical * 07,
                                child: TextFormField(
                                  controller: med_amt_moneyController,
                                  autofocus: false,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(
                                        10),
                                    FilteringTextInputFormatter.allow(
                                        RegExp('[0-9]'))
                                  ],
                                  // controller: NWHAarogyamithracontactNo,
                                  keyboardType: TextInputType.number,

                                  onChanged: (value) {

                                    if(value.isNotEmpty){

                                      setState(() {
                                        surg_amt_money = surg_amt_moneyController.text;
                                        med_amt_money = med_amt_moneyController.text;
                                        inv_amt_money = value;

                                        surg_amt_moneyint = int.parse(surg_amt_money!);
                                        med_amt_moneyint = int.parse(med_amt_money!);
                                        inv_amt_moneyint = int.parse(inv_amt_money!);
                                        total_amt_moneyint = surg_amt_moneyint! + med_amt_moneyint! + inv_amt_moneyint! ;

                                        total_amt_money = total_amt_moneyint.toString();
                                        total_amt_moneyController.text = total_amt_money!;
                                      });

                                    }
                                    else {

                                      setState(() {
                                        surg_amt_money = surg_amt_moneyController.text;
                                        med_amt_money = med_amt_moneyController.text;

                                        surg_amt_moneyint  = int.parse(surg_amt_money!);
                                        med_amt_moneyint = int.parse(med_amt_money!);
                                        inv_amt_moneyint = 0 ;
                                        total_amt_moneyint = surg_amt_moneyint! + med_amt_moneyint! + inv_amt_moneyint! ;

                                        total_amt_money = total_amt_moneyint.toString();
                                        total_amt_moneyController.text = total_amt_money!;
                                      });

                                    }


                                  },


                                  decoration: new InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "ఖర్చు ఎంత అయినదో తెలపండి",
                                    hintStyle: TextStyle(
                                        color: Colors.black26,
                                        fontSize: MediaQuery.of(context).size.height * 0.025),
                                  ),
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: MediaQuery.of(context).size.height * 0.025),
                                ),
                              ),
                            ]),
                      ),
                    ),



                    //Earlier question 6 Now question 5
                    Container(
                      margin: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                              EdgeInsets.only(top: 5, bottom: 10, left: 7),
                              child: Text(
                                  "5. డాక్టర్ గారు సూచించిన అన్ని ల్యాబ్ డయాగ్నొస్టిక్ పరీక్షలు ఉచితంగా చేయబడ్డాయా?",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[

                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("అవును",
                                    style: TextStyle(
                                      color: _6questionvaluesend == "R12"
                                          ? Colors.white
                                          : Colors.black,
                                    )
                                ),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _6questionvaluesend == "R12"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle6questionchanges(0),
                              ),

                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("కాదు",
                                    style: TextStyle(
                                      color: _6questionvaluesend == "R13"
                                          ? Colors.white
                                          : Colors.black,
                                    )
                                ),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _6questionvaluesend == "R13"
                                    ? Colors.red
                                    : Colors.white,
                                onPressed: () => _handle6questionchanges(1),
                              ),



                            ],
                          ),
                        ],
                      ),
                    ),













                    Visibility(
                      visible: _6questionvaluesend == "R13"
                          ? true
                          : false,
                      child: Container(
                        padding:  EdgeInsets.symmetric(
                            vertical: 0, horizontal: MediaQuery.of(context)
                            .size
                            .height *
                            0.024),
                        child: Column(
                            mainAxisAlignment:
                            MainAxisAlignment.start,
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: <Widget>[

                              Container(
                                margin: EdgeInsets.only(
                                    bottom: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.012,
                                    right: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.120),
                                decoration: BoxDecoration(
                                  borderRadius:
                                  BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                  color: Colors.grey[200],
                                ),
                                alignment: Alignment.centerLeft,
                                padding:
                                EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.018),
                                height: SizeConfig.blockSizeVertical * 07,
                                child: TextFormField(
                                  controller:
                                  inv_amt_moneyController,
                                  autofocus: false,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(
                                        10),
                                    FilteringTextInputFormatter.allow(
                                        RegExp('[0-9]'))
                                  ],
                                  // controller: NWHAarogyamithracontactNo,
                                  keyboardType: TextInputType.number,

                                  onChanged: (value) {

                                    if(value.isNotEmpty){

                                      setState(() {
                                        surg_amt_money = surg_amt_moneyController.text;
                                        med_amt_money = med_amt_moneyController.text;
                                        inv_amt_money = value;

                                        surg_amt_moneyint = int.parse(surg_amt_money!);
                                        med_amt_moneyint = int.parse(med_amt_money!);
                                        inv_amt_moneyint = int.parse(inv_amt_money!);
                                        total_amt_moneyint = surg_amt_moneyint! + med_amt_moneyint! + inv_amt_moneyint! ;

                                        total_amt_money = total_amt_moneyint.toString();
                                        total_amt_moneyController.text = total_amt_money!;
                                      });

                                    }
                                    else {

                                      setState(() {
                                        surg_amt_money = surg_amt_moneyController.text;
                                        med_amt_money = med_amt_moneyController.text;

                                        surg_amt_moneyint  = int.parse(surg_amt_money!!);
                                        med_amt_moneyint = int.parse(med_amt_money!);
                                        inv_amt_moneyint = 0 ;
                                        total_amt_moneyint = surg_amt_moneyint! + med_amt_moneyint! + inv_amt_moneyint! ;

                                        total_amt_money = total_amt_moneyint.toString();
                                        total_amt_moneyController.text = total_amt_money!;
                                      });

                                    }


                                  },

                                  decoration: new InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "ఖర్చు ఎంత అయినదో తెలపండి",
                                    hintStyle: TextStyle(
                                        color: Colors.black26,
                                        fontSize: MediaQuery.of(context).size.height * 0.025),
                                  ),
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: MediaQuery.of(context).size.height * 0.025),

                                ),
                              ),
                            ]),
                      ),
                    ),












                    Visibility(
                      visible: _6questionvaluesend == "R13"
                          ? true
                          : false,
                      child: Container(
                        padding:  EdgeInsets.symmetric(
                            vertical: 0, horizontal: MediaQuery.of(context)
                            .size
                            .height *
                            0.024),
                        child: Column(
                            mainAxisAlignment:
                            MainAxisAlignment.start,
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: <Widget>[
                              Text("మొత్తం అయిన ఖర్చు.",
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                      color: Colors.blue[800],
                                      fontSize: MediaQuery.of(context).size.height * 0.025)),
                              Container(
                                margin: EdgeInsets.only(
                                    bottom: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.012,
                                    right: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.120),
                                decoration: BoxDecoration(
                                  borderRadius:
                                  BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                  color: Colors.grey[200],
                                ),
                                alignment: Alignment.centerLeft,
                                padding:
                                EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.018),
                                height: SizeConfig.blockSizeVertical * 07,
                                child: TextFormField(
                                  controller: total_amt_moneyController,
                                  readOnly : true,
                                  autofocus: false,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(
                                        10),
                                    FilteringTextInputFormatter.allow(
                                        RegExp('[0-9]'))
                                  ],
                                  // controller: NWHAarogyamithracontactNo,
                                  keyboardType: TextInputType.number,
                                  decoration: new InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "మొత్తం ఖర్చు రూ",
                                    hintStyle: TextStyle(
                                        color: Colors.black26,
                                        fontSize: MediaQuery.of(context).size.height * 0.025),
                                  ),
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: MediaQuery.of(context).size.height * 0.025),
                                ),
                              ),
                            ]),
                      ),
                    ),












                    //Earlier question 4 Now 6
                    Container(
                      margin: EdgeInsets.only(left: 10, right: 10, bottom: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                              EdgeInsets.only(top: 5, bottom: 10, left: 7),
                              child: Text(
                                  "6. ఆసుపత్రి లో ఏవైనా సదుపాయాలు లేవన్న కారణంగా మిమ్మల్ని వేరే ఆసుపత్రి కి పంపించారా ?",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[

                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("అవును",
                                    style: TextStyle(
                                      color: _4questionvaluesend == "R08"
                                          ? Colors.white
                                          : Colors.black,

                                    )
                                  ),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _4questionvaluesend == "R08"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle4questionchanges(0),
                              ),

                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("కాదు",
                                    style: TextStyle(
                                      color: _4questionvaluesend == "R09"
                                          ? Colors.white
                                          : Colors.black,
                                    )
                                ),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _4questionvaluesend == "R09"
                                    ? Colors.red
                                    : Colors.white,
                                onPressed: () => _handle4questionchanges(1),
                              ),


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
                              child: Text("7. ఆసుపత్రిలో అందించే ఈ క్రింది వ్యక్తుల సేవలతో మీరు ఎంత సంతృప్తి చెందారు:",
                                  style: style17QName)),

                          Container(
                              padding:
                              EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text("వైద్యమిత్ర సేవలు",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[


                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("బాగుంది"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _7questionvaluesend == "R18"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle7questionchanges(2),
                              ),




                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("పర్వాలేదు"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _7questionvaluesend == "R16"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle7questionchanges(1),
                              ),



                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("బాగాలేదు"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _7questionvaluesend == "R14"
                                    ? Colors.red
                                    : Colors.white,
                                onPressed: () => _handle7questionchanges(0),
                              ),







                            ],
                          ),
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
                                  "డాక్టర్ గారి సేవలు",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[



                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("బాగుంది"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _8questionvaluesend == "R23"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle8questionchanges(2),
                              ),




                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("పర్వాలేదు"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _8questionvaluesend == "R21"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle8questionchanges(1),
                              ),


                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("బాగాలేదు"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _8questionvaluesend == "R19"
                                    ? Colors.red
                                    : Colors.white,
                                onPressed: () => _handle8questionchanges(0),
                              ),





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
                                  "నర్సింగ్ సిబ్బంది సేవలు",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[


                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("బాగుంది"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _9questionvaluesend == "R28"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle9questionchanges(2),
                              ),



                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("పర్వాలేదు"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _9questionvaluesend == "R26"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle9questionchanges(1),
                              ),



                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("బాగాలేదు"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _9questionvaluesend == "R24"
                                    ? Colors.red
                                    : Colors.white,
                                onPressed: () => _handle9questionchanges(0),
                              ),






                            ],
                          )
                        ],
                      ),
                    ),






                    //question 10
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
                                  "ఆహార నాణ్యత మరియు సమయపాలనం",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[


                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("బాగుంది"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _10sub1iquestionvaluesend == "R33"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle10sub1iquestionchanges(2),
                              ),


                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("పర్వాలేదు"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _10sub1iquestionvaluesend == "R31"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle10sub1iquestionchanges(1),
                              ),



                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("బాగాలేదు"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _10sub1iquestionvaluesend == "R29"
                                    ? Colors.red
                                    : Colors.white,
                                onPressed: () => _handle10sub1iquestionchanges(0),
                              ),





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
                              child: Text("ఆసుపత్రి నందు పారిశుధ్యం మరియు మరుగుదొడ్ల శుభ్రత",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[


                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("బాగుంది"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _10sub1iiquestionvaluesend == "R38"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle10sub1iiquestionchanges(2),
                              ),




                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("పర్వాలేదు"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _10sub1iiquestionvaluesend == "R36"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle10sub1iiquestionchanges(1),
                              ),



                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("బాగాలేదు"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _10sub1iiquestionvaluesend == "R34"
                                    ? Colors.red
                                    : Colors.white,
                                onPressed: () => _handle10sub1iiquestionchanges(0),
                              ),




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
                              child: Text("పారామెడికల్ స్టాఫ్ (ల్యాబ్ / ఎక్స్‌రే / ఫార్మసిస్ట్) సేవలు",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[


                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("బాగుంది"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _10sub1iiiquestionvaluesend == "R42"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle10sub1iiiquestionchanges(2),
                              ),



                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("పర్వాలేదు"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _10sub1iiiquestionvaluesend == "R41"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle10sub1iiiquestionchanges(1),
                              ),


                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("బాగాలేదు"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _10sub1iiiquestionvaluesend == "R39"
                                    ? Colors.red
                                    : Colors.white,
                                onPressed: () => _handle10sub1iiiquestionchanges(0),
                              ),





                            ],
                          )
                        ],
                      ),
                    ),





                    //question 10 sub 2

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
                                  "హౌస్ కీపింగ్ స్టాఫ్ మరియు వార్డ్ బాయ్స్ సేవలు",
                                  style: style17QName)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[


                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("బాగుంది"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _10sub2iquestionvaluesend == "R46"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle10sub2iquestionchanges(2),
                              ),




                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("పర్వాలేదు"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _10sub2iquestionvaluesend == "R45"
                                    ? Colors.green
                                    : Colors.white,
                                onPressed: () => _handle10sub2iquestionchanges(1),
                              ),


                              ActionChip(
                                shape: StadiumBorder(side: BorderSide()),
                                label: Text("బాగాలేదు"),
                                labelStyle: TextStyle(
                                    color: Colors.black, fontSize: MediaQuery
                                    .of(context)
                                    .size
                                    .height * 0.023),
                                backgroundColor: _10sub2iquestionvaluesend == "R43"
                                    ? Colors.red
                                    : Colors.white,
                                onPressed: () => _handle10sub2iquestionchanges(0),
                              ),





                            ],
                          ),
                        ],
                      ),
                    ),
















                  Visibility(
                    visible: _3questionvaluesend == "R07"
                        ? true
                        : false,
                    child:
                    Container(
                      padding: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.015,
                          right: MediaQuery.of(context).size.height * 0.005,
                          top: MediaQuery.of(context).size.height * 0.005,
                          bottom: MediaQuery.of(context).size.height * 0.010),
                      width: double.infinity,
                      // height: SizeConfig.blockSizeVertical * 15,

                     margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),

                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                              padding: EdgeInsets.only(
                                  left: MediaQuery.of(context).size.height * 0.00,
                                  right: 0,
                                  top: MediaQuery.of(context).size.height * 0.0,
                                  bottom: MediaQuery.of(context).size.height * 0.005),
                              child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: <Widget>[
                                    Expanded(
                                      flex: 2,
                                      child:
                                      Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Container(
                                              padding: EdgeInsets.only(
                                                  left: MediaQuery.of(context).size.height * 0.00,
                                                  right: MediaQuery.of(context).size.height * 0.005,
                                                  top: MediaQuery.of(context).size.height * 0.0,
                                                  bottom: MediaQuery.of(context).size.height * 0.005),
                                              child:
                                              Text( "వ్యాఖ్యలు : ",
                                                style: TextStyle(
                                                  // color: Colors.blue[600],
                                                    color: Colors.black,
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
                                              padding: new EdgeInsets.only(
                                                  left: MediaQuery.of(context).size.height * 0.025,
                                                  right: MediaQuery.of(context).size.height * 0.025,
                                                  top: MediaQuery.of(context).size.height * 0.005,
                                                  bottom: MediaQuery.of(context).size.height * 0.00),
                                              child: new TextFormField(
                                                textInputAction: TextInputAction.done,
                                                autofocus: false,
                                                keyboardType: TextInputType.multiline,
                                                maxLines: 2,
                                                 controller: remarksEditTextController,
                                                textCapitalization: TextCapitalization.characters,
                                                style: TextStyle(color: Colors.black),
                                                // onSaved: (input) => loginRequestModel.email = input,
                                                decoration: new InputDecoration(
                                                  isDense: true,
                                                  contentPadding: EdgeInsets.fromLTRB(
                                                    MediaQuery.of(context).size.height * 0.025,
                                                    MediaQuery.of(context).size.height * 0.015,
                                                    MediaQuery.of(context).size.height * 0.025,
                                                    MediaQuery.of(context).size.height * 0.015,
                                                  ),
                                                  filled: true,
                                                  fillColor: Colors.white10,
                                                  hintText: "వ్యాఖ్యలు",
                                                  hintStyle: TextStyle(color: Colors.black26),
                                                  focusedBorder: OutlineInputBorder(
                                                    borderRadius: BorderRadius.circular(5.0),
                                                    borderSide: BorderSide(color: Colors.lightBlue),
                                                  ),
                                                  enabledBorder: OutlineInputBorder(
                                                    borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                                    borderSide: BorderSide(color: Colors.grey),
                                                  ),
                                                  // prefixIcon: Icon(Icons.person, color: Colors.black45,),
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
                  ),




























                    Visibility(
            visible: _3questionvaluesend == "R07"
            ? true
                : false,
            child:
                    Container(
                      margin: EdgeInsets.all(5),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                              EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "Photo with Location",
                                  style: TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.025,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black))),
                        ],
                      ),
                    ),
            ),



                        Visibility(
            visible: _3questionvaluesend == "R07"
            ? true
                : false,
            child:
                    Container(
                      margin: EdgeInsets.symmetric(
                          vertical:  MediaQuery.of(context).size.height * 0.0,
                          horizontal: MediaQuery.of(context).size.height * 0.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                        color: Colors.blue[200],
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(left: 0.0),
                      child:
                      Card(
                          color: Colors.blue[200],
                          child:
                          Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  height: MediaQuery.of(context).size.height * 0.230,
                                  decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                          stops: [0.5, 0.9],
                                          colors: [Colors.white70, Colors.white70])),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: <Widget>[
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                                        children: <Widget>[
                                          GestureDetector(
                                            onTap: () {
                                              // print("getPhotoFromCamera")
                                              // showBottomSheet();
                                              getPhotoFromCamera();
                                            },
                                            child:
                                            CircleAvatar(
                                              minRadius: MediaQuery.of(context).size.height * 0.082,
                                              backgroundColor: Colors.white,
                                              child:
                                              FinalProfilephotoURI == null ?
                                              Image.asset('assets/ic_profile_edit.png',
                                                height: MediaQuery.of(context).size.height * 0.150,
                                                width: MediaQuery.of(context).size.height * 0.150,) :
                                              new CircleAvatar(backgroundImage: new FileImage(File(FinalProfilephotoURI!.path)), radius: MediaQuery.of(context).size.height * 0.075),

                                            ),
                                          ),

                                        ],
                                      ),
                                      SizedBox(
                                        height: MediaQuery.of(context).size.height * 0.010,
                                      ),

                                      Visibility(
                                        visible:  FinalProfileimgBase64 == null ? true : false,
                                        child:
                                        Text('Add Photo',
                                            textAlign: TextAlign.start,
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context).size.height * 0.025,
                                            )),),
                                      Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: <Widget>[
                                            Visibility(
                                              visible:  FinalProfileimgBase64 == null ? false : true,
                                              child:
                                              Text('Photo Added 1 ',
                                                  textAlign: TextAlign.start,
                                                  style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: MediaQuery.of(context).size.height * 0.025,
                                                  )),),

                                            Visibility(
                                              visible: FinalProfileimgBase64 == null ? false : true,
                                              child:
                                              ClipOval(
                                                child: Container(
                                                  padding:
                                                  const EdgeInsets.all(2.2),
                                                  color: Colors.red,
                                                  child: Icon(Icons.check,
                                                      color: Colors.white,
                                                      size:  MediaQuery.of(context).size.height * 0.020),
                                                ),
                                              ),),
                                          ]
                                      ),


                                    ],
                                  ),
                                ),
                              ])
                      ),
                    ),
                        ),













                    Container(
                      margin: EdgeInsets.all(5),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                              EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text("Selfie with Location",

                                  // "Size: $sizefinal KB",


                                  style: TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.025,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black))),
                        ],
                      ),
                    ),


                    Container(

                      margin: EdgeInsets.symmetric(
                          vertical:  MediaQuery.of(context).size.height * 0.0,
                          horizontal: MediaQuery.of(context).size.height * 0.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                        color: Colors.blue[200],
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(left: 0.0),
                      child:
                      Card(
                          color: Colors.blue[200],
                          child:
                          Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  height: MediaQuery.of(context).size.height * 0.240,
                                  decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                          stops: [0.5, 0.9],
                                          colors: [Colors.white70, Colors.white70])),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: <Widget>[
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                                        children: <Widget>[
                                          GestureDetector(
                                            onTap: () {
                                              print('asdsa');
                                              // showBottomSheet();
                                              getImageFromCamera();
                                            },
                                            child:
                                            CircleAvatar(
                                              minRadius: MediaQuery.of(context).size.height * 0.082,
                                              backgroundColor: Colors.white,
                                              child:
                                              FinalProfileimageURI == null ?
                                              Image.asset('assets/ic_profile_edit.png',
                                                height: MediaQuery.of(context).size.height * 0.150,
                                                width: MediaQuery.of(context).size.height * 0.150,) :
                                              new CircleAvatar(backgroundImage: new FileImage(File(FinalProfileimageURI!.path)), radius: MediaQuery.of(context).size.height * 0.075),

                                            ),
                                          ),

                                        ],
                                      ),
                                      SizedBox(
                                        height: MediaQuery.of(context).size.height * 0.010,
                                      ),

                                      Visibility(
                                        visible:  FinalProfilephotoBase64 == null ? true : false,
                                        child:
                                        Text('Add Selfie',
                                            textAlign: TextAlign.start,
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold,
                                              fontSize: MediaQuery.of(context).size.height * 0.025,
                                            )),),
                                      Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: <Widget>[
                                            Visibility(
                                              visible:  FinalProfilephotoBase64 == null ? false : true,
                                              child:
                                              Text('Selfie Added  ',
                                                  textAlign: TextAlign.start,
                                                  style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: MediaQuery.of(context).size.height * 0.025,
                                                  )),),

                                            Visibility(
                                              visible: FinalProfilephotoBase64 == null ? false : true,
                                              child:
                                              ClipOval(
                                                child: Container(
                                                  padding:
                                                  const EdgeInsets.all(2.2),
                                                  color: Colors.green,
                                                  child: Icon(Icons.check,
                                                      color: Colors.white,
                                                      size:  MediaQuery.of(context).size.height * 0.020),
                                                ),
                                              ),),
                                          ]
                                      ),



                                      

                                      Text('Latitude:' + currentlat+ "  " + "Longitude:" + currentlang,
                                          textAlign: TextAlign.start,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                            fontSize: MediaQuery.of(context).size.height * 0.015,
                                          ))
                                      

                                    ],
                                  ),
                                ),
                              ])
                      ),
                    ),



/*

                    Container(
                      margin: EdgeInsets.all(5),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                              padding:
                              EdgeInsets.only(top: 5, bottom: 5, left: 7),
                              child: Text(
                                  "Capture Video",

                                  // "Size: $sizefinal KB",


                                  style: TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.025,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black))),
                        ],
                      ),
                    ),

*/




                   /* Container(
                      padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.height * 0.005,
                        right: MediaQuery.of(context).size.height * 0.005,
                        top: MediaQuery.of(context).size.height * 0.005,
                        bottom: MediaQuery.of(context).size.height * 0.005,
                      ),
                      margin:EdgeInsets.only(
                        left: MediaQuery.of(context).size.height * 0.005,
                        right: MediaQuery.of(context).size.height * 0.005,
                        top: MediaQuery.of(context).size.height * 0.005,
                        bottom: MediaQuery.of(context).size.height * 0.255,
                      ) ,
                      height:MediaQuery.of(context).size.height * 0.015 ,
                      child: (_futureImage != null) ? _futureImage : Container(),
                    ),

*/



                /*    Visibility(

                      visible:  _futureImage == null ? false : true,
                      child:
                      Container(
                        child: _futureImage ,

                      ),

                    ),*/








                /*  Visibility(
                    visible:  FinalProfilephotoBase64 == null ? true : false,
                    child:
                    IconButton(
                      onPressed: () async{
                         PickedFile pickedfile = await _picker.getVideo(
                            source: ImageSource.camera, maxDuration: const Duration(seconds: 30));
                         File file = File(pickedfile.path);
                         // getVideoSize(file);

                         compressVideo(file);

                        setState(() {

                        *//*  // below 3 lines for base 64
                         List<int> imageBytes = file.readAsBytesSync();
                          FinalProfilephotoBase64 = base64Encode(imageBytes);
                          print(FinalProfilephotoBase64);
                         print(FinalProfilephotoBase64);*//*


                         videoPath = pickedfile.path;
                         _futureImage = GenThumbnailImage(
                           thumbnailRequest: ThumbnailRequest(
                             video: videoPath,
                           ),
                         );

                        });
                           _playVideo(pickedfile);

                        print("Video Path ${file.path}");
                      },
                      icon: Icon(Icons.video_call_rounded,),
                    ),

                  ),



                    _previewVideo(),

                    // _thumbnailWidget(),
*/






                    Container(
                          margin: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.132,
                            right: MediaQuery.of(context).size.height * 0.132,
                            top: MediaQuery.of(context).size.height * 0.075,
                            bottom: MediaQuery.of(context).size.height * 0.005,
                          ) ,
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
                          height: MediaQuery
                              .of(context)
                              .size
                              .height * 0.070,
                          // child: FlatButton(
                          //   onPressed: () async {
                          //      validateentriesatsubmit();
                          //   },
                          //   child: Text("సమర్పించు",
                          //       textAlign: TextAlign.center,
                          //       style: TextStyle(
                          //           color: Colors.white, fontSize: 18)),
                          // ),
                      child: TextButton(
                        onPressed: () async {
                          validateentriesatsubmit();
                        },
                        child: Text(
                          "సమర్పించు",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                        ),
                      ),

                    ),







                  ],
                 ),
                ),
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

    // ),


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
        }


        else if (_3questionvalue == 0 && surg_amt_moneyController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please enter సంప్రదింపులు/ శస్త్రచికిత్స ఖర్చు ', toastLength: Toast.LENGTH_SHORT);
        }


        // earlier it was 5t question
        else if (_5questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 4th Questions ',
              toastLength: Toast.LENGTH_SHORT);
        }

        else if (_5questionvalue == 1 && med_amt_moneyController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please enter మందుల ఖర్చు ', toastLength: Toast.LENGTH_SHORT);
        }


        //earlier it was 6th question
        else if (_6questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 5th Questions ',
              toastLength: Toast.LENGTH_SHORT);
        }


        else if (_6questionvalue == 1 && inv_amt_moneyController.text == "") {
          Fluttertoast.showToast(
              msg: 'Please enter ల్యాబ్ డయాగ్నొస్టిక్ ఖర్చు', toastLength: Toast.LENGTH_SHORT);
        }


        //earlier it was 4th question
        else if (_4questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select 6th Questions ',
              toastLength: Toast.LENGTH_SHORT);
        }



        else if (_7questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select ఆరోగ్యమిత్ర సేవలు',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_8questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select డాక్టర్ గారి సేవలు  ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_9questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select నర్సింగ్ సిబ్బంది సేవలు ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_10sub1iquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select ఆహార నాణ్యత మరియు సమయపాలనం',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_10sub1iiquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select ఆసుపత్రి నందు పారిశుధ్యం మరియు మరుగుదొడ్ల శుభ్రత ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_10sub1iiiquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select పారామెడికల్ స్టాఫ్ (ల్యాబ్ / ఎక్స్‌రే / ఫార్మసిస్ట్) సేవలు ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_10sub2iquestionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select హౌస్ కీపింగ్ స్టాఫ్ మరియు వార్డ్ బాయ్స్ సేవలు ',
              toastLength: Toast.LENGTH_SHORT);
        } else if (_3questionvalue == 0 && FinalProfileimgBase64 == null) {
          Fluttertoast.showToast(
              msg: 'Please select Photo', toastLength: Toast.LENGTH_SHORT);
        } else if (FinalProfilephotoBase64 == null) {
          Fluttertoast.showToast(
              msg: 'Please select Selfie', toastLength: Toast.LENGTH_SHORT);
        }  else {
          /*  Fluttertoast.showToast(
              msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);*/

          connectivityservice.checkconnectivity().then((intenet) async {
            if (intenet != null && intenet) {

              progressDialog?.showMaterial(title: "Submitting Data", message: "Please wait");
              print(_3questionvalue);
              print("FinalProfileimgBase64; $FinalProfileimgBase64");

              user = await apiService.submitformforpatientdischargefeed(
                   caseIdsend ?? '',
                  _1questionvaluesend ?? '',
                  _2questionvaluesend ?? '',
                  _3questionvaluesend ?? '',

                  total_amt_moneyController.text ?? '',
                  surg_amt_moneyController.text ?? '',
                  med_amt_moneyController.text ?? '',
                  inv_amt_moneyController.text ?? '',


                  _4questionvaluesend ?? '',
                  _5questionvaluesend ?? '',
                  _6questionvaluesend ?? '',

                  _7questionvaluesend ?? '',
                  _8questionvaluesend ?? '',
                  _9questionvaluesend ?? '',
                  _10sub1iquestionvaluesend ?? '',
                  _10sub1iiquestionvaluesend ?? '',
                  _10sub1iiiquestionvaluesend ?? '',
                  _10sub2iquestionvaluesend ?? '',
                  remarksEditTextController.text,
                  currentlat,
                  currentlang,
                  FinalProfilephotoBase64 ?? '',
                  FinalProfilephotoBase64 ?? ''

              );


// print("user.code: ${user?.code}");
              /*// below for default values
              final String user = await apiService.submitform(hospitalidname);*/
              if (user?.code == 200) {
                progressDialog?.dismiss();

                // Fluttertoast.showToast(msg: user.message, toastLength: Toast.LENGTH_SHORT);

                final snackBar = SnackBar(
                  duration: const Duration(minutes: 5),
                  behavior: SnackBarBehavior.floating,
                  content: Text(user?.message ?? '',  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.normal,
                    fontSize:   MediaQuery.of(context).size.height * 0.024,
                  ),),
                  action: SnackBarAction(
                    label:"OK",
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                        builder: (BuildContext context) => NavigationHomeScreen("PatientDischargeFeed"),), (Route route) => false,);
                    },
                  ),
                );

                ScaffoldMessenger.of(context).showSnackBar(snackBar);

              }else if(user?.code == 401){
                progressDialog?.dismiss();
                customalert.showError(context);
                return Container();
              }else {
                progressDialog?.dismiss();
                Fluttertoast.showToast(msg: user?.message ?? '', toastLength: Toast.LENGTH_SHORT);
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













class AspectRatioVideo extends StatefulWidget {
  AspectRatioVideo(this.controller);

  final VideoPlayerController controller;

  @override
  AspectRatioVideoState createState() => AspectRatioVideoState();
}

class AspectRatioVideoState extends State<AspectRatioVideo> {
  VideoPlayerController get controller => widget.controller;
  bool initialized = false;

  void _onVideoControllerUpdate() {
    if (!mounted) {
      return;
    }
    if (initialized != controller.value.isInitialized) {
      initialized = controller.value.isInitialized;
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    controller.addListener(_onVideoControllerUpdate);
  }

  @override
  void dispose() {
    controller.removeListener(_onVideoControllerUpdate);
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    if (initialized) {
      return Center(
        child:
        Container(
          height: MediaQuery.of(context).size.height * 0.300,
          child:
          AspectRatio(
            aspectRatio: controller.value.aspectRatio,
            child: VideoPlayer(controller),
          ),
        ),
      );
    } else {
      return Container();
    }
  }

}








class GenThumbnailImage extends StatefulWidget {

  final ThumbnailRequest? thumbnailRequest;

  const GenThumbnailImage({Key? key, this.thumbnailRequest}) : super(key: key);
  @override
  _GenThumbnailImageState createState() => _GenThumbnailImageState();
}

class _GenThumbnailImageState extends State<GenThumbnailImage> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ThumbnailResult>(
        // future: getThumbnail(widget.thumbnailRequest),
      future: widget.thumbnailRequest != null ?
              getThumbnail(widget.thumbnailRequest!)
              : Future.value(null),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.hasData) {
            final _image = snapshot.data.image;
            return
              Container(
                height: MediaQuery.of(context).size.height * 0.300,
                width: MediaQuery.of(context).size.height * 0.155,
                padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.height * 0.005,
                right: MediaQuery.of(context).size.height * 0.005,
                    top: MediaQuery.of(context).size.height * 0.005,
                bottom: MediaQuery.of(context).size.height * 0.0),
                child:
                _image,
              );
          } else {
            return Container();
          }
        });
  }
}




class ThumbnailRequest {
  final String? video;

  const ThumbnailRequest({
    this.video,
  });
}

class ThumbnailResult {
  final Image? image;
  const ThumbnailResult({this.image});
}

Future<ThumbnailResult> getThumbnail(ThumbnailRequest r) async {
  Uint8List? bytes;

  final Completer<ThumbnailResult> completer = Completer();
  bytes = await VideoThumbnail.thumbnailData(
    video: r.video ?? '',
  );
  final _image = Image.memory(bytes!);
  print(_image);
  completer.complete(ThumbnailResult(
    image: _image,
  ));
  return completer.future;
}