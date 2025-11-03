import 'dart:convert';
import 'dart:io';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
// import 'package:flutter_native_image/flutter_native_image.dart';
import 'package:location/location.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysr_mithra/models/dischargedpatientsdetailsmain.dart';
import 'package:ysr_mithra/models/dischargedpatientssubmitres.dart';
import 'package:ysr_mithra/models/onbed_patient_visit_details_main.dart';
import 'package:ysr_mithra/screens/Navigation/navigation_home_screen.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';

class DischargedPatientsScreen3rd extends StatefulWidget {
  int selectedIndex = 0;

  List<DischargedPatientVisitDetails> dischargedPatientvisitdetails;

  DischargedPatientsScreen3rd(this.dischargedPatientvisitdetails, {Key? key})
      : super(key: key);

  @override
  _DischargedPatientsScreen3rdState createState() =>
      _DischargedPatientsScreen3rdState();
}

class _DischargedPatientsScreen3rdState
    extends State<DischargedPatientsScreen3rd> {
  int _selectedIndex = 0;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();

  DischargedPatientVisitDetails _dischargedPatientVisitDetailssub =
      new DischargedPatientVisitDetails();

  APIService apiService = new APIService();
  CustomAlert customalert = new CustomAlert();
  ExceptionHandle excep = ExceptionHandle();
  ConnectivityService connectivityservice = new ConnectivityService();

  XFile? CameraimageURI;
  File? CameraimageResizedForBase64;
  String? CameraphotoBase64;
  String? CameraImagefileName;
  XFile? _compressedCFile;

  String? CameraphotoBase64FromService = null;

  XFile? CameraimageURIAcknowledge;
  File? CameraimageResizedForBase64Acknowledge;
  String? CameraphotoBase64Acknowledge;
  String? CameraImagefileNameAcknowledge;
  XFile? _AcknowledgecompressedCFile;

  String? CameraphotoBase64AcknowledgeFromService = null;

  XFile? CameraimageURIconsent;
  File? CameraimageResizedForBase64consent;
  String? CameraphotoBase64consent;
  String? CameraImagefileNameconsent;
  XFile? _ConsentcompressedCFile;

  String? CameraphotoBase64consentFromService = null;

  XFile? CameraimageURIconfirmation;
  File? CameraimageResizedForBase64confirmation;
  String? CameraphotoBase64confirmation;
  String? CameraImagefileNameconfirmation;
  XFile? _ConfirmationcompressedCFile;

  String? CameraphotoBase64confirmationFromService = null;

  String? _1questionvaluesend;
  int _1questionvalue = -1;

  String? ErrorMessage;
  static LatLng? latLng;
  LocationData? currentLocation;
  String? currentlat;
  String? currentlang;

  XFile? GalleryimageURI;
  File? GalleryimageResizedForBase64;
  String? GalleryphotoBase64;
  String? GalleryImagefileName;
  String? GalleryImagefileNamewithoutpicker;
  XFile? _compressedCFileGel;

  XFile? GalleryimageURIAcknowledge;
  File? GalleryimageResizedForBase64Acknowledge;
  String? GalleryphotoBase64Acknowledge;
  String? GalleryImagefileNameAcknowledge;
  String? GalleryImagefileNamewithoutpickerAcknowledge;
  XFile? _AcknowledgecompressedCFilegal;

  XFile? GalleryimageURIconsent;
  File? GalleryimageResizedForBase64consent;
  String? GalleryphotoBase64consent;
  String? GalleryImagefileNameconsent;
  String? GalleryImagefileNamewithoutpickerconsent;
  XFile? _ConsentcompressedCFilegal;

  XFile? GalleryimageURIconfirmation;
  File? GalleryimageResizedForBase64confirmation;
  String? GalleryphotoBase64confirmation;
  String? GalleryImagefileNameconfirmation;
  String? GalleryImagefileNamewithoutpickerconfirmation;

  String? FinalDischargeLettreFinalBase64;
  String? FinalDischargeLettrAcknowledgmentFinalBase64;
  String? FinalConsentLettreFinalBase64;
  String? FinalConfirmationLettreFinalBase64;

  File? FinalDischargeLetterimageURI;
  File? FinalAcknowledgementimageURI;
  File? FinalConsentLetterimageURI;
  File? FinalConfirmationLetterimageURI;

  ProgressDialog? progressDialog;

  @override
  void initState() {
    if (widget.dischargedPatientvisitdetails != null) {
      for (int i = 0; i < widget.dischargedPatientvisitdetails.length; i++) {
        _dischargedPatientVisitDetailssub =
            widget.dischargedPatientvisitdetails[0];

        if (_dischargedPatientVisitDetailssub.capturedAttach != null) {
          if (_dischargedPatientVisitDetailssub.capturedAttach!
              .contains("CD16006")) {
            setState(() {
              CameraphotoBase64FromService = "CD16006";
            });
          }

          if (_dischargedPatientVisitDetailssub.capturedAttach!
              .contains("CD16007")) {
            setState(() {
              CameraphotoBase64AcknowledgeFromService = "CD16007";
            });
          }

          if (_dischargedPatientVisitDetailssub.capturedAttach!
              .contains("CD16008")) {
            setState(() {
              CameraphotoBase64consentFromService = "CD16008";
            });
          }

          if (_dischargedPatientVisitDetailssub.capturedAttach!
              .contains("CD16009")) {
            setState(() {
              CameraphotoBase64confirmationFromService = "CD16009";
            });
          }
        }
      }
    }

    super.initState();
  }

  void _handle1questionchanges(int value) {
    setState(() {
      _1questionvalue = value;
      switch (_1questionvalue) {
        case 0:
          _1questionvaluesend = "Y";
/*          Fluttertoast.showToast(
              msg: 'Correct !', toastLength: Toast.LENGTH_SHORT);*/
          break;

        case 1:
          _1questionvaluesend = "N";
/*         Fluttertoast.showToast(
              msg: 'Try again !', toastLength: Toast.LENGTH_SHORT);*/
          break;
      }
    });
  }

  Future getImageFromCamera() async {
    var imageo = await ImagePicker().pickImage(source: ImageSource.camera);
    if(imageo == null) return ;

    /* // for base64 type below 2 lines
    CameraimageResizedForBase64 = await FlutterNativeImage.compressImage(
        image.path,
        quality: 100,
        targetWidth: 120,
        targetHeight: 120);*/

    var image = await FlutterImageCompress.compressAndGetFile(
      XFile(imageo.path).path,
      XFile(imageo.path).path + 'compressed.jpg',
      quality: 40,
    );

    if(image == null) return ;
    setState(() {
      _compressedCFile = image;
    });

    if( _compressedCFile != null){
      File file = File(_compressedCFile!.path);
      int sizeInBytes = file.lengthSync();
      double sizeInMb = sizeInBytes / (1024 * 1024);
      print('${sizeInMb} in compressed MB');

      if (sizeInMb > .3) {
        Fluttertoast.showToast(
            msg: "Image Size is Large", toastLength: Toast.LENGTH_LONG);
      } else {
        List<int> imageBytes = await image.readAsBytes();

        setState(() {
          CameraimageURI = XFile(image.path);
          FinalDischargeLetterimageURI = File(CameraimageURI!.path);

          CameraphotoBase64 = base64Encode(imageBytes);
          FinalDischargeLettreFinalBase64 = CameraphotoBase64;
          print(CameraphotoBase64);
        });
      }
    }
    else {
      print('Compressed file is null.');
    }

  }

  Future getImageFromCameraforAcknowledge() async {
    var imageo = await ImagePicker().pickImage(source: ImageSource.camera);
    if (imageo == null) return;
    var image = await FlutterImageCompress.compressAndGetFile(
      XFile(imageo.path).path,
      XFile(imageo.path).path + 'compressed.jpg',
      quality: 40,
    );

    if (image == null) return;
    setState(() {
      _AcknowledgecompressedCFile = image;
    });
    if( _AcknowledgecompressedCFile != null){
      File file = File(_AcknowledgecompressedCFile!.path);
      int sizeInBytes = file.lengthSync();
      double sizeInMb = sizeInBytes / (1024 * 1024);
      print('${sizeInMb} in compressed MB');

      if (sizeInMb > .3) {
        Fluttertoast.showToast(
            msg: "Image Size is Large", toastLength: Toast.LENGTH_LONG);
      } else {
        List<int> imageBytes = await image.readAsBytes();

        setState(() {
          CameraimageURIAcknowledge = XFile(image.path);
          FinalAcknowledgementimageURI = File(CameraimageURIAcknowledge!.path);

          CameraphotoBase64Acknowledge = base64Encode(imageBytes);
          FinalDischargeLettrAcknowledgmentFinalBase64 =
              CameraphotoBase64Acknowledge;
          print(CameraphotoBase64Acknowledge);
        });
      }
    }


    /* // for base64 type below 2 lines
    CameraimageResizedForBase64Acknowledge = await FlutterNativeImage.compressImage(
        image.path,
        quality: 100,
        targetWidth: 120,
        targetHeight: 120);

    List<int> imageBytes = await image.readAsBytes();

    setState(() {
      CameraimageURIAcknowledge = image;

      FinalAcknowledgementimageURI = File(CameraimageURIAcknowledge.path);
      CameraImagefileNameAcknowledge = image.path.split('/').last;
      print(CameraImagefileNameAcknowledge);
      print(CameraimageURIAcknowledge);
      // below 3 lines for base 64
      // List<int> imageBytes = image.readAsBytesSync();


      CameraphotoBase64Acknowledge = base64Encode(imageBytes);

      FinalDischargeLettrAcknowledgmentFinalBase64 = CameraphotoBase64Acknowledge;
      print(CameraphotoBase64Acknowledge);
    });*/
  }

  Future getImageFromCameraConsentLetter() async {
    var imageo = await ImagePicker().pickImage(source: ImageSource.camera);
    if (imageo == null) return;
    var image = await FlutterImageCompress.compressAndGetFile(
      XFile(imageo.path).path,
      XFile(imageo.path).path + 'compressed.jpg',
      quality: 40,
    );
    if (image == null) return;
    setState(() {
      _ConsentcompressedCFile = image;
    });

    if( _ConsentcompressedCFile != null){
      File file = File(_ConsentcompressedCFile!.path);
      int sizeInBytes = file.lengthSync();
      double sizeInMb = sizeInBytes / (1024 * 1024);
      print('${sizeInMb} in compressed MB');

      if (sizeInMb > .3) {
        Fluttertoast.showToast(
            msg: "Image Size is Large", toastLength: Toast.LENGTH_LONG);
      } else {
        List<int> imageBytes = await image.readAsBytes();

        setState(() {
          CameraimageURIconsent = XFile(image.path);
          FinalConsentLetterimageURI = File(CameraimageURIconsent!.path);

          CameraphotoBase64consent = base64Encode(imageBytes);
          FinalConsentLettreFinalBase64 = CameraphotoBase64consent;
          print(CameraphotoBase64consent);
        });
      }
    }
    else {
      print('Compressed file is null.');
    }

  }

  Future getImageFromCameraConfirmationLetter() async {
    var imageo = await ImagePicker().pickImage(source: ImageSource.camera);
    if (imageo == null) return;
    var image = await FlutterImageCompress.compressAndGetFile(
      XFile(imageo.path).path,
      XFile(imageo.path).path + 'compressed.jpg',
      quality: 40,
    );
    if (image == null) return;
    setState(() {
      _ConfirmationcompressedCFile = image;
    });

    if( _ConfirmationcompressedCFile != null){
      File file = File(_ConfirmationcompressedCFile!.path);
      int sizeInBytes = file.lengthSync();
      double sizeInMb = sizeInBytes / (1024 * 1024);
      print('${sizeInMb} in compressed MB');
      if (sizeInMb > .3) {
        Fluttertoast.showToast(
            msg: "Image Size is Large", toastLength: Toast.LENGTH_LONG);
      } else {
        List<int> imageBytes = await image.readAsBytes();

        setState(() {
          CameraimageURIconfirmation = XFile(image.path);
          FinalConfirmationLetterimageURI = File(CameraimageURIconfirmation!.path);

          CameraphotoBase64confirmation = base64Encode(imageBytes);
          FinalConfirmationLettreFinalBase64 = CameraphotoBase64confirmation;
          print(CameraphotoBase64confirmation);
        });
      }
    }
    else {
      print('Compressed file is null.');
    }



  }

  // ================================ Gallery Images ===============>>>>>>>>>>>

  Future getImageFromGallery() async {
    //Opens Android/iOS Photo Gallery and waits for user to select an image
    // var image = await ImagePicker.pickImage(source: ImageSource.gallery);

    var imageo = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (imageo == null) return;
    var image = await FlutterImageCompress.compressAndGetFile(
      XFile(imageo.path).path,
      XFile(imageo.path).path + 'compressed.jpg',
      quality: 40,
    );

    if (image == null) return;
    setState(() {
      _compressedCFileGel = image;
    });

    if( _compressedCFileGel != null) {
      File file = File(_compressedCFileGel!.path);
      int sizeInBytes = file.lengthSync();
      double sizeInMb = sizeInBytes / (1024 * 1024);
      print('${sizeInMb} in compressed MB');
      if (sizeInMb > .3) {
        Fluttertoast.showToast(
            msg: "Image Size is Large", toastLength: Toast.LENGTH_LONG);
      } else {
        List<int> imageBytes = await image.readAsBytes();

        setState(() {
          GalleryimageURI = XFile(image.path);
          FinalDischargeLetterimageURI = File(GalleryimageURI!.path);

          GalleryphotoBase64 = base64Encode(imageBytes);
          FinalDischargeLettreFinalBase64 = GalleryphotoBase64;
          print(GalleryphotoBase64);
        });
      }
    }
    else {
      print('Compressed file is null.');
    }


  }

  Future getImageFromGalleryforAcknowledge() async {
    var imageo = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (imageo == null) return;
    var image = await FlutterImageCompress.compressAndGetFile(
      XFile(imageo.path).path,
      XFile(imageo.path).path + 'compressed.jpg',
      quality: 40,
    );

    if (image == null) return;
    setState(() {
      _AcknowledgecompressedCFilegal = image;
    });
    if( _AcknowledgecompressedCFilegal != null) {
      File file = File(_AcknowledgecompressedCFilegal!.path);
      int sizeInBytes = file.lengthSync();
      double sizeInMb = sizeInBytes / (1024 * 1024);
      print('${sizeInMb} in compressed MB');

      if (sizeInMb > .3) {
        Fluttertoast.showToast(
            msg: "Image Size is Large", toastLength: Toast.LENGTH_LONG);
      } else {
        List<int> imageBytes = await image.readAsBytes();

        setState(() {
          GalleryimageURIAcknowledge = XFile(image.path);
          FinalAcknowledgementimageURI = File(GalleryimageURIAcknowledge!.path);

          GalleryphotoBase64Acknowledge = base64Encode(imageBytes);
          FinalDischargeLettrAcknowledgmentFinalBase64 =
              GalleryphotoBase64Acknowledge;
          print(FinalDischargeLettrAcknowledgmentFinalBase64);
        });
      }
    }
    else {
      print('Compressed file is null.');
    }




  }

  Future getImageFromGalleryConsentLetter() async {
    var imageo = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (imageo == null) return;
    var image = await FlutterImageCompress.compressAndGetFile(
      XFile(imageo.path).path,
      XFile(imageo.path).path + 'compressed.jpg',
      quality: 40,
    );

    if (image == null) return;
    setState(() {
      _ConsentcompressedCFilegal = image;
    });

    if( _ConsentcompressedCFilegal != null) {
      File file = File(_ConsentcompressedCFilegal!.path);

      int sizeInBytes = file.lengthSync();
      double sizeInMb = sizeInBytes / (1024 * 1024);
      print('${sizeInMb} in compressed MB');

      if (sizeInMb > .3) {
        Fluttertoast.showToast(
            msg: "Image Size is Large", toastLength: Toast.LENGTH_LONG);
      } else {
        List<int> imageBytes = await image.readAsBytes();

        setState(() {
          GalleryimageURIconsent = XFile(image.path);
          FinalConsentLetterimageURI = File(GalleryimageURIconsent!.path);

          GalleryphotoBase64consent = base64Encode(imageBytes);
          FinalConsentLettreFinalBase64 = GalleryphotoBase64consent;
          print(FinalConsentLettreFinalBase64);
        });
      }
    }
    else {
      print('Compressed file is null.');
    }

  }

  Future getImageFromGalleryConfirmationLetter() async {
    var imageo = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (imageo == null) return;
    var image = await FlutterImageCompress.compressAndGetFile(
      XFile(imageo.path).path,
      XFile(imageo.path).path + 'compressed.jpg',
      quality: 40,
    );

    if (image == null) return;
    setState(() {
      _ConsentcompressedCFilegal = image;
    });

    if( _ConsentcompressedCFilegal != null) {
      File file = File(_ConsentcompressedCFilegal!.path);
      int sizeInBytes = file.lengthSync();
      double sizeInMb = sizeInBytes / (1024 * 1024);
      print('${sizeInMb} in compressed MB');

      if (sizeInMb > .3) {
        Fluttertoast.showToast(
            msg: "Image Size is Large", toastLength: Toast.LENGTH_LONG);
      } else {
        List<int> imageBytes = await image.readAsBytes();

        setState(() {
          GalleryimageURIconfirmation = XFile(image.path);
          FinalConfirmationLetterimageURI =
              File(GalleryimageURIconfirmation!.path);

          GalleryphotoBase64confirmation = base64Encode(imageBytes);
          FinalConfirmationLettreFinalBase64 = GalleryphotoBase64confirmation;
          print(FinalConfirmationLettreFinalBase64);
        });
      }
    }
    else {
      print('Compressed file is null.');
    }

  }

  // getLocation() async {
  //   var location = new Location();
  //   location.onLocationChanged().listen((currentLocation) {
  //     print("currentLocation");
  //     print(currentLocation.latitude);
  //     print(currentLocation.longitude);
  //     setState(() {
  //       latLng = LatLng(currentLocation.latitude, currentLocation.longitude);
  //       currentlat = latLng.latitude.toString();
  //       currentlang = latLng.longitude.toString();
  //     });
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
  void showBottomSheet() => showModalBottomSheet(
        enableDrag: false,
        isDismissible: false,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        barrierColor: Colors.grey.withOpacity(0.2),
        context: context,
        builder: (context) => Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.020,
                  right: MediaQuery.of(context).size.height * 0.020,
                  top: MediaQuery.of(context).size.height * 0.020,
                  bottom: MediaQuery.of(context).size.height * 0.020),
              child: Text(
                "Select Image Source",
                style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: MediaQuery.of(context).size.height * 0.026),
              ),
            ),
            ListTile(
              leading: Icon(Icons.camera_alt),
              title: Text('Use Camera'),
              onTap: () {
                getImageFromCamera();
                Navigator.of(context).pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.library_add),
              title: Text('Load from Gallery'),
              onTap: () {
                getImageFromGallery();
                Navigator.of(context).pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.cancel),
              title: Text('Cancel'),
              onTap: () {
                Navigator.of(context).pop(context);
              },
            ),
          ],
        ),
      );

  void showBottomSheetforAcknowledment() => showModalBottomSheet(
        enableDrag: false,
        isDismissible: false,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        barrierColor: Colors.grey.withOpacity(0.2),
        context: context,
        builder: (context) => Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.020,
                  right: MediaQuery.of(context).size.height * 0.020,
                  top: MediaQuery.of(context).size.height * 0.020,
                  bottom: MediaQuery.of(context).size.height * 0.020),
              child: Text(
                "Select Image Source",
                style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: MediaQuery.of(context).size.height * 0.026),
              ),
            ),
            ListTile(
              leading: Icon(Icons.camera_alt),
              title: Text('Use Camera'),
              onTap: () {
                getImageFromCameraforAcknowledge();
                Navigator.of(context).pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.library_add),
              title: Text('Load from Gallery'),
              onTap: () {
                getImageFromGalleryforAcknowledge();
                Navigator.of(context).pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.cancel),
              title: Text('Cancel'),
              onTap: () {
                Navigator.of(context).pop(context);
              },
            ),
          ],
        ),
      );

  void showBottomSheetforConcent() => showModalBottomSheet(
        enableDrag: false,
        isDismissible: false,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        barrierColor: Colors.grey.withOpacity(0.2),
        context: context,
        builder: (context) => Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.020,
                  right: MediaQuery.of(context).size.height * 0.020,
                  top: MediaQuery.of(context).size.height * 0.020,
                  bottom: MediaQuery.of(context).size.height * 0.020),
              child: Text(
                "Select Image Source",
                style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: MediaQuery.of(context).size.height * 0.026),
              ),
            ),
            ListTile(
              leading: Icon(Icons.camera_alt),
              title: Text('Use Camera'),
              onTap: () {
                getImageFromCameraConsentLetter();
                Navigator.of(context).pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.library_add),
              title: Text('Load from Gallery'),
              onTap: () {
                getImageFromGalleryConsentLetter();
                Navigator.of(context).pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.cancel),
              title: Text('Cancel'),
              onTap: () {
                Navigator.of(context).pop(context);
              },
            ),
          ],
        ),
      );

  void showBottomSheetforConfirmation() => showModalBottomSheet(
        enableDrag: false,
        isDismissible: false,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        barrierColor: Colors.grey.withOpacity(0.2),
        context: context,
        builder: (context) => Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.020,
                  right: MediaQuery.of(context).size.height * 0.020,
                  top: MediaQuery.of(context).size.height * 0.020,
                  bottom: MediaQuery.of(context).size.height * 0.020),
              child: Text(
                "Select Image Source",
                style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: MediaQuery.of(context).size.height * 0.026),
              ),
            ),
            ListTile(
              leading: Icon(Icons.camera_alt),
              title: Text('Use Camera'),
              onTap: () {
                getImageFromCameraConfirmationLetter();
                Navigator.of(context).pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.library_add),
              title: Text('Load from Gallery'),
              onTap: () {
                getImageFromGalleryConfirmationLetter();
                Navigator.of(context).pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.cancel),
              title: Text('Cancel'),
              onTap: () {
                Navigator.of(context).pop(context);
              },
            ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("Discharged Patients"), centerTitle: true,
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
      body: Material(
        child: Scrollbar(
          child: Form(
            child: ListView(children: <Widget>[
              Container(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      // Card
                      Container(
                        margin: EdgeInsets.all(
                            MediaQuery.of(context).size.height * 0.012),
                        decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(color: Colors.black54, spreadRadius: 1),
                            ],
                            borderRadius: BorderRadius.circular(
                                MediaQuery.of(context).size.height * 0.012),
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
                          padding: EdgeInsets.only(
                              left: MediaQuery.of(context).size.height * 0.012,
                              right: 0,
                              top: MediaQuery.of(context).size.height * 0.022,
                              bottom: 0),
                          height: SizeConfig.blockSizeVertical * 15,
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
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            // padding: EdgeInsets.only(top: 0),
                                            child: Text("Patient Name",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            // padding: EdgeInsets.only(bottom: 0),
                                            child: Text("Gender",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize:
                                                        MediaQuery.of(context)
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
                                          // ": ABC"

                                          _dischargedPatientVisitDetailssub
                                                      .caseId !=
                                                  null
                                              ? ":  ${_dischargedPatientVisitDetailssub.caseId}"
                                              : ":  Case No",
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.022),
                                          overflow: TextOverflow.ellipsis,
                                        )),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            // alignment: Alignment.centerLeft,
                                            // padding: EdgeInsets.only(bottom: 0),
                                            child: Text(

                                                // ": XYZ"

                                                _dischargedPatientVisitDetailssub
                                                            .patientName !=
                                                        null
                                                    ? ":  ${_dischargedPatientVisitDetailssub.patientName}"
                                                    : ":  Name",
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            // padding: EdgeInsets.only(bottom: 0),
                                            child: Text(
                                                _dischargedPatientVisitDetailssub
                                                            .gender !=
                                                        null
                                                    ? ":  ${_dischargedPatientVisitDetailssub.gender}"
                                                    : ":  Gender",
                                                style: TextStyle(
                                                    color: Colors.black87,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.022),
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

                      // Attachments
                      /* Container(
                        margin: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.012,
                            bottom: MediaQuery.of(context).size.height * 0.012,
                            right: MediaQuery.of(context).size.height * 0.012),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              MediaQuery.of(context).size.height * 0.012),
                          color: Colors.blue[100],
                          boxShadow: [
                            BoxShadow(color: Colors.blue[700], spreadRadius: 1),
                          ],
                        ),
                        alignment: Alignment.center,
                        padding: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height * 0.012),
                        height: SizeConfig.blockSizeVertical * 06,
                        // color: Colors.grey[200],
                        child: Text('Attachments :',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize:
                                  MediaQuery.of(context).size.height * 0.025,
                            )),
                      ),*/

                      // Discharge Letter
                      /*Container(
                        margin: EdgeInsets.only(
                            top: 0,
                            bottom: 0,
                            left: MediaQuery.of(context).size.height * 0.00),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                                padding: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        0.006,
                                    bottom: 0,
                                    left: MediaQuery.of(context).size.height *
                                        0.009),
                                child: Text(
                                    "i. Patient Photo with Discharge Letter .",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.024))),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    margin: EdgeInsets.symmetric(
                                        vertical:
                                            MediaQuery.of(context).size.height *
                                                0.002,
                                        horizontal:
                                            MediaQuery.of(context).size.height *
                                                0.002),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                          MediaQuery.of(context).size.height *
                                              0.012),
                                      color: Colors.grey[200],
                                    ),
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.only(left: 0.0),
                                    height: SizeConfig.blockSizeVertical * 09,
                                    child: FlatButton(
                                      color: Colors.white,
                                      onPressed: () {
                                        // getLocation();

                                        showBottomSheet();

                                        // getImageFromCamera();
                                      },
                                      child: FinalDischargeLetterimageURI ==
                                              null
                                          ? Image.asset(
                                              'assets/camera_icon_new.png')
                                          : new CircleAvatar(
                                              backgroundImage: new FileImage(
                                                  FinalDischargeLetterimageURI),
                                              radius: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.045),
                                    ),
                                  ),
                                  Visibility(
                                    visible: CameraphotoBase64 == null &&
                                            GalleryphotoBase64 == null
                                        ? true
                                        : false,
                                    child: Text('Capture Image',
                                        textAlign: TextAlign.start,
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.025,
                                        )),
                                  ),
                                  Visibility(
                                    visible: CameraphotoBase64 == null &&
                                            GalleryphotoBase64 == null
                                        ? false
                                        : true,
                                    child: Text('Image Chosen  ',
                                        textAlign: TextAlign.start,
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.025,
                                        )),
                                  ),
                                  Visibility(
                                    visible: CameraphotoBase64 == null &&
                                            GalleryphotoBase64 == null
                                        ? false
                                        : true,
                                    child: ClipOval(
                                      child: Container(
                                        padding: const EdgeInsets.all(2.2),
                                        color: Colors.green[900],
                                        child: Icon(Icons.check,
                                            color: Colors.white,
                                            size: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.020),
                                      ),
                                    ),
                                  ),
                                  Visibility(
                                    visible: CameraphotoBase64 == null &&
                                            GalleryphotoBase64 == null
                                        ? false
                                        : true,
                                    child: Container(
                                      margin: EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.040,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.012),
                                        color: Colors.red[200],
                                      ),
                                      alignment: Alignment.center,
                                      padding: const EdgeInsets.only(left: 0.0),
                                      height: SizeConfig.blockSizeVertical * 05,
                                      width: SizeConfig.blockSizeVertical * 05,
                                      child: FlatButton(
                                          padding: EdgeInsets.all(0),
                                          color: Colors.white,
                                          onPressed: () {
                                            // getLocation();

                                            showBottomSheet();

                                            // getImageFromCamera();
                                          },
                                          child: CameraimageURI == null
                                              ? Image.asset(
                                                  'assets/remove.png',
                                                )
                                              : new Image.asset(
                                                  'assets/remove.png')),
                                    ),
                                  ),
                                ]),
                          ],
                        ),
                      ),*/

                      // ii. Discharge Letter Acknowledgement.
                      /*Container(
                        margin: EdgeInsets.only(
                            top: MediaQuery.of(context).size.height * 0.001,
                            bottom: MediaQuery.of(context).size.height * 0.001,
                            left: MediaQuery.of(context).size.height * 0.00),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                                padding: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        0.006,
                                    bottom: 0,
                                    left: MediaQuery.of(context).size.height *
                                        0.009),
                                child: Text(
                                    "ii. Discharge Letter Acknowledgement.",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.024))),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    margin: EdgeInsets.symmetric(
                                        vertical:
                                            MediaQuery.of(context).size.height *
                                                0.002,
                                        horizontal:
                                            MediaQuery.of(context).size.height *
                                                0.002),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                          MediaQuery.of(context).size.height *
                                              0.012),
                                      color: Colors.grey[200],
                                    ),
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.only(left: 0.0),
                                    height: SizeConfig.blockSizeVertical * 09,
                                    child: FlatButton(
                                      color: Colors.white,
                                      onPressed: () {
                                        showBottomSheetforAcknowledment();

                                        // getImageFromCameraforAcknowledge();
                                      },
                                      child: FinalAcknowledgementimageURI ==
                                              null
                                          ? Image.asset(
                                              'assets/camera_icon_new.png')
                                          : new CircleAvatar(
                                              backgroundImage: new FileImage(
                                                  FinalAcknowledgementimageURI),
                                              radius: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.045),
                                    ),
                                  ),
                                  Visibility(
                                    visible:
                                        CameraphotoBase64Acknowledge == null &&
                                                GalleryphotoBase64Acknowledge ==
                                                    null
                                            ? true
                                            : false,
                                    child: Text('Capture Image',
                                        textAlign: TextAlign.start,
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.025,
                                        )),
                                  ),
                                  Visibility(
                                    visible:
                                        CameraphotoBase64Acknowledge == null &&
                                                GalleryphotoBase64Acknowledge ==
                                                    null
                                            ? false
                                            : true,
                                    child: Text('Image Chosen  ',
                                        textAlign: TextAlign.start,
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.025,
                                        )),
                                  ),
                                  Visibility(
                                    visible:
                                        CameraphotoBase64Acknowledge == null &&
                                                GalleryphotoBase64Acknowledge ==
                                                    null
                                            ? false
                                            : true,
                                    child: ClipOval(
                                      child: Container(
                                        padding: const EdgeInsets.all(2.2),
                                        color: Colors.green[900],
                                        child: Icon(Icons.check,
                                            color: Colors.white,
                                            size: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.020),
                                      ),
                                    ),
                                  ),
                                  Visibility(
                                    visible:
                                        CameraphotoBase64Acknowledge == null &&
                                                GalleryphotoBase64Acknowledge ==
                                                    null
                                            ? false
                                            : true,
                                    child: Container(
                                      margin: EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.040,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.012),
                                        color: Colors.red[200],
                                      ),
                                      alignment: Alignment.center,
                                      padding: const EdgeInsets.only(left: 0.0),
                                      height: SizeConfig.blockSizeVertical * 05,
                                      width: SizeConfig.blockSizeVertical * 05,
                                      child: FlatButton(
                                          padding: EdgeInsets.all(0),
                                          color: Colors.white,
                                          onPressed: () {
                                            // getLocation();

                                            showBottomSheetforAcknowledment();

                                            // getImageFromCamera();
                                          },
                                          child: CameraimageURI == null
                                              ? Image.asset(
                                                  'assets/remove.png',
                                                )
                                              : new Image.asset(
                                                  'assets/remove.png')),
                                    ),
                                  ),
                                ]),
                          ],
                        ),
                      ),*/

                      // iii. Consent Letter
                      /*Container(
                        margin: EdgeInsets.only(
                            top: MediaQuery.of(context).size.height * 0.001,
                            bottom: MediaQuery.of(context).size.height * 0.001,
                            left: MediaQuery.of(context).size.height * 0.00),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                                padding: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        0.006,
                                    bottom: 0,
                                    left: MediaQuery.of(context).size.height *
                                        0.009),
                                child: Text("iii. Consent Letter.",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.024))),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    margin: EdgeInsets.symmetric(
                                        vertical:
                                            MediaQuery.of(context).size.height *
                                                0.002,
                                        horizontal:
                                            MediaQuery.of(context).size.height *
                                                0.002),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                          MediaQuery.of(context).size.height *
                                              0.012),
                                      color: Colors.grey[200],
                                    ),
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.only(left: 0.0),
                                    height: SizeConfig.blockSizeVertical * 09,
                                    child: FlatButton(
                                      color: Colors.white,
                                      onPressed: () {
                                        // getLocation();

                                        showBottomSheetforConcent();

                                        // getImageFromCameraConsentLetter();
                                      },
                                      child: FinalConsentLetterimageURI == null
                                          ? Image.asset(
                                              'assets/camera_icon_new.png')
                                          : new CircleAvatar(
                                              backgroundImage: new FileImage(
                                                  FinalConsentLetterimageURI),
                                              radius: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.045),
                                    ),
                                  ),
                                  Visibility(
                                    visible: CameraphotoBase64consent == null &&
                                            GalleryphotoBase64consent == null
                                        ? true
                                        : false,
                                    child: Text('Capture Image',
                                        textAlign: TextAlign.start,
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.025,
                                        )),
                                  ),
                                  Visibility(
                                    visible: CameraphotoBase64consent == null &&
                                            GalleryphotoBase64consent == null
                                        ? false
                                        : true,
                                    child: Text('Image Chosen  ',
                                        textAlign: TextAlign.start,
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.025,
                                        )),
                                  ),
                                  Visibility(
                                    visible: CameraphotoBase64consent == null &&
                                            GalleryphotoBase64consent == null
                                        ? false
                                        : true,
                                    child: ClipOval(
                                      child: Container(
                                        padding: const EdgeInsets.all(2.2),
                                        color: Colors.green[900],
                                        child: Icon(Icons.check,
                                            color: Colors.white,
                                            size: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.020),
                                      ),
                                    ),
                                  ),
                                  Visibility(
                                    visible: CameraphotoBase64consent == null &&
                                            GalleryphotoBase64consent == null
                                        ? false
                                        : true,
                                    child: Container(
                                      margin: EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.040,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.012),
                                        color: Colors.red[200],
                                      ),
                                      alignment: Alignment.center,
                                      padding: const EdgeInsets.only(left: 0.0),
                                      height: SizeConfig.blockSizeVertical * 05,
                                      width: SizeConfig.blockSizeVertical * 05,
                                      child: FlatButton(
                                          padding: EdgeInsets.all(0),
                                          color: Colors.white,
                                          onPressed: () {
                                            // getLocation();

                                            showBottomSheetforConcent();

                                            // getImageFromCamera();
                                          },
                                          child: CameraimageURI == null
                                              ? Image.asset(
                                                  'assets/remove.png',
                                                )
                                              : new Image.asset(
                                                  'assets/remove.png')),
                                    ),
                                  ),
                                ]),
                          ],
                        ),
                      ),*/

                      // iv. Confirmation Letter
                      /*Container(
                        margin: EdgeInsets.only(
                            top: MediaQuery.of(context).size.height * 0.001,
                            bottom: MediaQuery.of(context).size.height * 0.001,
                            left: MediaQuery.of(context).size.height * 0.00),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                                padding: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        0.006,
                                    bottom: 0,
                                    left: MediaQuery.of(context).size.height *
                                        0.009),
                                child: Text("iv. Confirmation Letter.",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.024))),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    margin: EdgeInsets.symmetric(
                                        vertical:
                                            MediaQuery.of(context).size.height *
                                                0.002,
                                        horizontal:
                                            MediaQuery.of(context).size.height *
                                                0.002),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                          MediaQuery.of(context).size.height *
                                              0.012),
                                      color: Colors.grey[200],
                                    ),
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.only(left: 0.0),
                                    height: SizeConfig.blockSizeVertical * 09,
                                    child: FlatButton(
                                      color: Colors.white,
                                      onPressed: () {
                                        showBottomSheetforConfirmation();

                                        // getImageFromCameraConfirmationLetter();
                                      },
                                      child: FinalConfirmationLetterimageURI ==
                                              null
                                          ? Image.asset(
                                              'assets/camera_icon_new.png')
                                          : new CircleAvatar(
                                              backgroundImage: new FileImage(
                                                  FinalConfirmationLetterimageURI),
                                              radius: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.045),
                                    ),
                                  ),
                                  Visibility(
                                    visible: CameraphotoBase64confirmation ==
                                                null &&
                                            GalleryphotoBase64confirmation ==
                                                null
                                        ? true
                                        : false,
                                    child: Text('Capture Image',
                                        textAlign: TextAlign.start,
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.025,
                                        )),
                                  ),
                                  Visibility(
                                    visible: CameraphotoBase64confirmation ==
                                                null &&
                                            GalleryphotoBase64confirmation ==
                                                null
                                        ? false
                                        : true,
                                    child: Text('Image Chosen  ',
                                        textAlign: TextAlign.start,
                                        style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.025,
                                        )),
                                  ),
                                  Visibility(
                                    visible: CameraphotoBase64confirmation ==
                                                null &&
                                            GalleryphotoBase64confirmation ==
                                                null
                                        ? false
                                        : true,
                                    child: ClipOval(
                                      child: Container(
                                        padding: const EdgeInsets.all(2.2),
                                        color: Colors.green[900],
                                        child: Icon(Icons.check,
                                            color: Colors.white,
                                            size: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.020),
                                      ),
                                    ),
                                  ),
                                  Visibility(
                                    visible: CameraphotoBase64confirmation ==
                                                null &&
                                            GalleryphotoBase64confirmation ==
                                                null
                                        ? false
                                        : true,
                                    child: Container(
                                      margin: EdgeInsets.only(
                                        left:
                                            MediaQuery.of(context).size.height *
                                                0.040,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                            MediaQuery.of(context).size.height *
                                                0.012),
                                        color: Colors.red[200],
                                      ),
                                      alignment: Alignment.center,
                                      padding: const EdgeInsets.only(left: 0.0),
                                      height: SizeConfig.blockSizeVertical * 05,
                                      width: SizeConfig.blockSizeVertical * 05,
                                      child: FlatButton(
                                          padding: EdgeInsets.all(0),
                                          color: Colors.white,
                                          onPressed: () {
                                            // getLocation();

                                            showBottomSheetforConfirmation();

                                            // getImageFromCamera();
                                          },
                                          child: CameraimageURI == null
                                              ? Image.asset(
                                                  'assets/remove.png',
                                                )
                                              : new Image.asset(
                                                  'assets/remove.png')),
                                    ),
                                  ),
                                ]),
                          ],
                        ),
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
                                    "Has Network hospital provided post discharge medication for 10 days?",
                                    style: TextStyle(
                                        inherit: true,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 17.0,
                                        color: Colors.blue[900]))),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: <Widget>[
                                ActionChip(
                                  shape: StadiumBorder(side: BorderSide()),
                                  label: Text("YES",
                                      style: TextStyle(
                                        color: _1questionvaluesend == "Y"
                                            ? Colors.white
                                            : Colors.black,
                                      )),
                                  labelStyle: TextStyle(
                                      color: Colors.black,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.023),
                                  backgroundColor: _1questionvaluesend == "Y"
                                      ? Colors.green
                                      : Colors.white,
                                  onPressed: () => _handle1questionchanges(0),
                                ),
                                ActionChip(
                                  shape: StadiumBorder(side: BorderSide()),
                                  label: Text("NO",
                                      style: TextStyle(
                                        color: _1questionvaluesend == "N"
                                            ? Colors.white
                                            : Colors.black,
                                      )),
                                  labelStyle: TextStyle(
                                      color: Colors.black,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.023),
                                  backgroundColor: _1questionvaluesend == "N"
                                      ? Colors.red
                                      : Colors.white,
                                  onPressed: () {
                                    _handle1questionchanges(1);

                                    Alert(
                                      context: context,
                                      type: AlertType.warning,
                                      title: "",
                                      desc:
                                          "Please provide the medicine to the patient and update the photo along with Discharge letter.                                                                                                         ",
                                      buttons: [
                                        DialogButton(
                                          child: Text(
                                            "OK",
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 20),
                                          ),
                                          onPressed: () =>
                                              Navigator.pop(context),
                                          color:
                                              Color.fromRGBO(0, 179, 134, 1.0),
                                        ),
                                      ],
                                    ).show();
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // Submit
                      Container(
                          margin: EdgeInsets.symmetric(
                              vertical:
                                  MediaQuery.of(context).size.height * 0.020,
                              horizontal:
                                  MediaQuery.of(context).size.height * 0.00),
                          alignment: Alignment.center,
                          padding: const EdgeInsets.only(left: 0.0),
                          child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: <Widget>[
                                /*  Container(

                                  width:MediaQuery.of(context).size.height * 0.160 ,
                                  decoration: BoxDecoration(
                                      borderRadius:
                                      BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                      gradient: LinearGradient(
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                          stops: [
                                            0.5,
                                            0.9
                                          ],
                                          colors: [
                                            Color(0xfffdad3f),
                                            Color(0xfffdad3f),
                                          ])),
                                  alignment: Alignment.center,
                                  padding: const EdgeInsets.only(left: 0.0),
                                  // height:
                                  // MediaQuery.of(context).size.height * 0.070,
                                  child: FlatButton(
                                    onPressed: () async {
                                      validateentriesForSave();
                                    },
                                    child: Text("Save",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: MediaQuery.of(context).size.height * 0.026)),
                                  ),
                                ),*/

                                Container(
                                  width: MediaQuery.of(context).size.height *
                                      0.160,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                          MediaQuery.of(context).size.height *
                                              0.012),
                                      gradient: LinearGradient(
                                          begin: Alignment.centerRight,
                                          end: Alignment.center,
                                          stops: [
                                            0.5,
                                            0.9
                                          ],
                                          colors: [
                                            Color(0xff025877),
                                            Color(0xff025877),
                                          ])),
                                  alignment: Alignment.center,
                                  padding: EdgeInsets.only(left: 0.0),
                                  // child: FlatButton(
                                  //   onPressed: () async {
                                  //     validateentriesatsubmit();
                                  //
                                  //     /* setState(() {
                                  //     });*/
                                  //   },
                                  //   child: Text("Submit",
                                  //       textAlign: TextAlign.center,
                                  //       style: TextStyle(
                                  //           color: Colors.white,
                                  //           fontSize: MediaQuery.of(context)
                                  //                   .size
                                  //                   .height *
                                  //               0.026)),
                                  // ),
                                  child: TextButton(
                                    onPressed: () async {
                                      validateentriesatsubmit();

                                      /* setState(() {
                                       }); */
                                    },
                                    child: Text(
                                      "Submit",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: MediaQuery.of(context).size.height * 0.026,
                                      ),
                                    ),
                                  ),

                                ),
                              ])),

/*
                      Container(
                        margin: EdgeInsets.symmetric(
                            vertical:  MediaQuery.of(context).size.height * 0.012,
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
                                  Colors.blue[900],
                                  Colors.blue[300]
                                ])),
                        alignment: Alignment.center,
                        padding: const EdgeInsets.only(left: 0.0),
                        height:SizeConfig.blockSizeVertical * 07,
                        child: FlatButton(
                          onPressed: () async {
                            validateentriesatsubmit();
                          },
                          child: Text("SUBMIT",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.white, fontSize: MediaQuery.of(context).size.height * 0.025)),
                        ),
                      ),
                      */
                    ]),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  void validateentriesatsubmit() {
    connectivityservice.checkconnectivity().then((intenet) {
      if (intenet != null && intenet) {
        /* if (CameraphotoBase64 == null && GalleryphotoBase64 == null) {
          print(CameraphotoBase64);
          print(GalleryphotoBase64);
          print(FinalDischargeLettreFinalBase64);

          Fluttertoast.showToast(
              msg: 'Please Capture Discharge Letter Photo',
              toastLength: Toast.LENGTH_LONG);
        } else if (CameraphotoBase64Acknowledge == null &&
            GalleryphotoBase64Acknowledge == null) {
          Fluttertoast.showToast(
              msg: 'Please Capture Acknowledge Letter Photo',
              toastLength: Toast.LENGTH_LONG);
        } else if (CameraphotoBase64consent == null &&
            GalleryphotoBase64consent == null) {
          Fluttertoast.showToast(
              msg: 'Please Capture Consent Letter Photo',
              toastLength: Toast.LENGTH_LONG);
        } else if (CameraphotoBase64confirmation == null &&
            GalleryphotoBase64confirmation == null) {
          Fluttertoast.showToast(
              msg: 'Please Capture Confirmation Letter Photo',
              toastLength: Toast.LENGTH_LONG);
        } else*/
        if (_1questionvalue == -1) {
          Fluttertoast.showToast(
              msg: 'Please select Question', toastLength: Toast.LENGTH_SHORT);
        } else if (_1questionvaluesend == "N") {
          Fluttertoast.showToast(
              msg: 'Submit only after giving Medicine',
              toastLength: Toast.LENGTH_SHORT);
        } else {
          // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
          connectivityservice.checkconnectivity().then((intenet) async {
            if (intenet != null && intenet) {
              progressDialog?.showMaterial(
                  title: "Submitting Data", message: "Please wait");

              final DischargedPatientSubmitRes user =
                  await apiService.submitforDischargedPatient(
                      _dischargedPatientVisitDetailssub.caseId != null
                          ? _dischargedPatientVisitDetailssub.caseId!
                          : "NA"
                      /* ,
                      FinalDischargeLettreFinalBase64,
                      FinalDischargeLettrAcknowledgmentFinalBase64,
                      FinalConsentLettreFinalBase64,
                      FinalConfirmationLettreFinalBase64*/
                      );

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
                              NavigationHomeScreen("DischargedPatients"),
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
                              NavigationHomeScreen("DischargedPatients"),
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

  /* void validateentriesForSave() {
    connectivityservice.checkconnectivity().then((intenet) {
      if (intenet != null && intenet) {
        if (CameraphotoBase64 == null &&
            CameraphotoBase64Acknowledge == null &&
            CameraphotoBase64consent == null &&
            CameraphotoBase64confirmation == null) {
          Fluttertoast.showToast(
              msg: 'No Image is Selected to Save',
              toastLength: Toast.LENGTH_LONG);
        } else {
          // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
          connectivityservice.checkconnectivity().then((intenet) async {
            if (intenet != null && intenet) {
              progressDialog.showMaterial(
                  title: "Submitting Data", message: "Please wait");

              final DischargedPatientSubmitRes user =
                  await apiService.submitforDischargedPatient(
                _dischargedPatientVisitDetailssub.caseId != null
                    ? _dischargedPatientVisitDetailssub.caseId
                    : "NA",
                CameraphotoBase64,
                CameraphotoBase64Acknowledge,
                */ /*CameraphotoBase64consent,
                      CameraphotoBase64confirmation*/ /*
              );

              if (user.message != null) {
                progressDialog?.dismiss();

                final snackBar = SnackBar(
                  duration: const Duration(minutes: 5),
                  behavior: SnackBarBehavior.floating,
                  content: Text(
                    user.message,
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
                              NavigationHomeScreen("DischargedPatients"),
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
                    user.status,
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
                              NavigationHomeScreen("DischargedPatients"),
                        ),
                        (Route route) => false,
                      );
                    },
                  ),
                );

                ScaffoldMessenger.of(context).showSnackBar(snackBar);

                */ /* progressDialog?.dismiss();
                final snackBar = SnackBar(content: Text(user.status));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
                Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                  builder: (BuildContext context) => NavigationHomeScreen("Main"),), (Route route) => false,);*/ /*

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
  }*/
}
