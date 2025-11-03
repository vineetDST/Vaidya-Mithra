import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter/services.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:ysr_mithra/utils/progress_dialog.dart';
import 'package:ysr_mithra/models/getcardfinallist.dart';
import 'package:ysr_mithra/models/participantsbean.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:ysr_mithra/screens/Navigation/navigation_home_screen.dart';
import 'package:file_picker/file_picker.dart';

class MonthlyReviewMeeting extends StatefulWidget {
  @override
  _MonthlyReviewMeetingState createState() => _MonthlyReviewMeetingState();
}

class _MonthlyReviewMeetingState extends State<MonthlyReviewMeeting> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  APIService apiService = new APIService();
  ConnectivityService connectivityservice = new ConnectivityService();
  ExceptionHandle excep = ExceptionHandle();

  List<Participant> participantList = [Participant(category: '', noOfParticipants: "", noOfAbsense: "")];
  List<Map<String, String>> PostparticipantList = [];
  List<Map<String, String>> minuteOfPhotos = [];

  ProgressDialog? progressDialog;

  int _selectedValue = -1 ;
   String meetingtypeselval = "";

  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();
  TextEditingController purposeofmeeting = TextEditingController();
  TextEditingController venueController = TextEditingController();
  TextEditingController RemarksController = TextEditingController();


  ScrollController ListViewcontroller = ScrollController();
  List<TextEditingController> participantcategory = [];
  List<TextEditingController> noofparticipantslist = [];
  List<TextEditingController> noofabsencelist = [];


  DateTime? selectedbeforeDate;
  DateTime? selectedafterDate;
  String Fromdateforposting = "";
  String Todateforposting = "";




  FocusNode _focuspurposeofmeetname = FocusNode();
  FocusNode _focusvenuename = FocusNode();
  FocusNode _focusRemarksname = FocusNode();

  String _currentduesErrorval = '';

  String pdfNamevalue = "";
  String pdfbase64String = "";

  List<XFile> _images = [];
  List<String> _imageBase64List = [];
  List<String> _imageFileNames = [];

  File? _pdfFile;


  bool? participantcategorypre;
  bool? numofparticipantpre;
  bool? noofabsencepre;


  Color errorBordercurrentduesnameval = Colors.grey;
  Color focusedErrorBordercurrentduesnameval = Colors.blue;


  // Error colors
  Color errorBorderappli1stnameval = Colors.grey;
  Color focusedErrorBorderappli1stnameval = Colors.blue;

  Color errorBorderapplimiddlenameval = Colors.grey;
  Color focusedErrorBorderapplimiddlenameval = Colors.blue;

  Color errorBorderapplilastnameval = Colors.grey;
  Color focusedErrorBorderapplilastnameval = Colors.blue;


  @override
  void initState() {

    super.initState();
  }




  Future<void> _selectImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      File file = File(pickedFile.path);
      int fileSizeInBytes = await file.length();
      double fileSizeInKB = fileSizeInBytes / 1024; // convert bytes to KB
      double fileSizeInMB = fileSizeInKB / 1024; // convert KB to MB

      if (fileSizeInMB < 0.4) {
        // Convert image to base64
        List<int> imageBytes = await file.readAsBytes();
        String base64Image = base64Encode(imageBytes);

        // Add image file name to the list
        String fileName = pickedFile.path.split('/').last.replaceAll(RegExp(r'[^\w\s.]'), ''); // Remove characters other than alphanumeric, whitespace, and period

        setState(() {
          _images.add(XFile(pickedFile.path));
          _imageBase64List.add(base64Image);
          _imageFileNames.add(fileName);
        });
      } else {
        final snackBar = SnackBar(
          content: Text("File size is large to update"),
          duration: Duration(seconds: 2),
          backgroundColor: Colors.red,
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
        // Handle case when file size exceeds 1MB
        print('Selected file size exceeds 1MB');
        // You may show a message to the user or take any other action here
      }
    }
  }


  void _deleteImage(int index) {
    setState(() {
      _images.removeAt(index);
    });
  }




  Future<void> _selectPDF() async {
    var status = await Permission.storage.status;
    if (!status.isGranted) {
      status = await Permission.storage.request();
      if (!status.isGranted) {
        final snackBar = SnackBar(
          content: Text("Permission to read external storage is denied"),
          duration: Duration(seconds: 2),
          backgroundColor: Colors.red,
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
        return;
      }
    }

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
      allowMultiple: false,
    );

    if (result != null && result.files.isNotEmpty) {
      String path = result.files.single.path ?? '';

      if (path.toLowerCase().endsWith('.pdf')) {
        // Check if the file size is less than 1 MB
        final selectedFile = File(result.files.single.path ?? '');
        int fileSizeInBytes = selectedFile.lengthSync();
        double fileSizeInMB = fileSizeInBytes / (1024 * 1024);
        if (fileSizeInMB <= 5) {
          // File is less than or equal to 1 MB
          setState(() {
            pdfNamevalue = result.files.single.name.replaceAll(RegExp(r'[^\w\s.]'), ''); // Remove characters other than alphanumeric, whitespace, and period
            _pdfFile = File(path);
          });

          // Convert PDF file to base64
          List<int> pdfBytes = await selectedFile.readAsBytes();

          setState(() {
            pdfbase64String = base64Encode(pdfBytes);
          });
          print("Base64 string: $pdfbase64String");

        } else {
          final snackBar = SnackBar(
            content: Text("File size should not be larger than 1 MB"),
            duration: Duration(seconds: 2),
            backgroundColor: Colors.red,
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
          print("File size should not be larger than 1 MB");
        }

      } else {
        // Show error message or handle invalid file type
        final snackBar = SnackBar(
          content: Text("Only Pdf Files are allowed"),
          duration: Duration(seconds: 2),
          backgroundColor: Colors.green,
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    }
  }

  Future<void> pickFiles() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowMultiple: false,
        allowedExtensions: ['pdf'],
      ) ;

      if (result != null && result.files.isNotEmpty) {
        String path = result.files.single.path ?? '';

        if (path.toLowerCase().endsWith('.pdf')) {
          // Check if the file size is less than 1 MB
          final selectedFile = File(result.files.single.path ?? '');
          int fileSizeInBytes = selectedFile.lengthSync();
          double fileSizeInMB = fileSizeInBytes / (1024 * 1024);
          if (fileSizeInMB <= 5) {
            // File is less than or equal to 1 MB
            setState(() {
              pdfNamevalue = result.files.single.name.replaceAll(RegExp(r'[^\w\s.]'), ''); // Remove characters other than alphanumeric, whitespace, and period
              _pdfFile = File(path);
            });

            // Convert PDF file to base64
            List<int> pdfBytes = await selectedFile.readAsBytes();

            setState(() {
              pdfbase64String = base64Encode(pdfBytes);
            });
            print("Base64 string: $pdfbase64String");

          } else {
            final snackBar = SnackBar(
              content: Text("File size should not be larger than 1 MB"),
              duration: Duration(seconds: 2),
              backgroundColor: Colors.red,
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
            print("File size should not be larger than 1 MB");
          }

        } else {
          // Show error message or handle invalid file type
          final snackBar = SnackBar(
            content: Text("Only Pdf Files are allowed"),
            duration: Duration(seconds: 2),
            backgroundColor: Colors.green,
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
      }



      else {
        // User canceled the picker
      }
    } catch (e) {
      // Handle errors
      print("Error picking files: $e");
    }
  }






  void _deletePDF() {
    setState(() {
      _pdfFile = null;
    });
  }

  bool checkForpartipantcategory() {
    for (int i = 0; i < participantList.length; i++) {
      if (participantList[i].category == null || participantList[i].category == "") {
        return true; // Error detected, return false
      }
    }

    return false; // No errors found
  }

  bool checkFornoofparticipants() {
    for (int i = 0; i < participantList.length; i++) {
      if (participantList[i].noOfParticipants == null || participantList[i].noOfParticipants == "") {
        return true; // Error detected, return false
      }
    }
    return false; // No errors found
  }

  bool checkFornoofabsents() {
    for (int i = 0; i < participantList.length; i++) {
      if (participantList[i].noOfAbsense == null || participantList[i].noOfAbsense == "") {
        return true; // Error detected, return false
      }
    }
    return false; // No errors found
  }

  void _handlemeetingtype(int? value) {
    setState(() {
      _selectedValue = value ?? 0;
      switch (_selectedValue) {
        case 1:
          meetingtypeselval = "NAM";
          break;
        case 2:
          meetingtypeselval = "TL";
          break;
        case 3:
          meetingtypeselval = "NWH";
          break;
        case 4:
          meetingtypeselval = "Others";
          break;
      }
    });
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
      appBar: AppBar(title: Text("Monthly Review Meeting"), centerTitle: true,
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
          ]),
      body: ListView(
        // mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[

          // Type of Meeting
          Container(
            margin: EdgeInsets.only(
                top: MediaQuery
                    .of(context)
                    .size
                    .height * 0.012,
                left: MediaQuery
                    .of(context)
                    .size
                    .height * 0.012,
                bottom: MediaQuery
                    .of(context)
                    .size
                    .height * 0.012,
                right: MediaQuery
                    .of(context)
                    .size
                    .height * 0.012),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                  MediaQuery
                      .of(context)
                      .size
                      .height * 0.012),
              color: Colors.blue[50],
              boxShadow: [
                BoxShadow(color: Colors.blue[700]!, spreadRadius: 1),
              ],
            ),
            alignment: Alignment.center,
            padding: EdgeInsets.only(
                left: MediaQuery
                    .of(context)
                    .size
                    .height * 0.012),
            height: SizeConfig.blockSizeVertical * 06,
            // color: Colors.grey[200],
            child: Text('Type of Meeting :',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: MediaQuery
                      .of(context)
                      .size
                      .height * 0.025,
                )),
          ),

          // Meeting List
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              RadioListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text('NAM'),
                value: 1,
                groupValue: _selectedValue,
                onChanged:  _handlemeetingtype,
              ),
              RadioListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text('TL'),
                value: 2,
                groupValue: _selectedValue,
                onChanged:  _handlemeetingtype,
              ),
              RadioListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text('NWH'),
                value: 3,
                groupValue: _selectedValue,
                onChanged:  _handlemeetingtype,
              ),
              RadioListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text('Others'),
                value: 4,
                groupValue: _selectedValue,
                onChanged:  _handlemeetingtype,
              ),
            ],
          ),

          // Purpose of Meeting
          Visibility(
            visible: _selectedValue == 4 ? true : false,
            child: Container(
              padding: EdgeInsets.only(
                  left: MediaQuery
                      .of(context)
                      .size
                      .height * 0.00,
                  right: MediaQuery
                      .of(context)
                      .size
                      .height * 0.005,
                  top: MediaQuery
                      .of(context)
                      .size
                      .height * 0.01,
                  bottom: MediaQuery
                      .of(context)
                      .size
                      .height * 0.01),
              width: double.infinity,
              // height: SizeConfig.blockSizeVertical * 15,
              /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      padding: EdgeInsets.only(
                          left: MediaQuery
                              .of(context)
                              .size
                              .height * 0.010,
                          right: MediaQuery
                              .of(context)
                              .size
                              .height * 0.005,
                          top: MediaQuery
                              .of(context)
                              .size
                              .height * 0.0,
                          bottom: MediaQuery
                              .of(context)
                              .size
                              .height * 0.00),
                      child: Text(
                        "Purpose of Meeting",
                        style: TextStyle(
                          // color: Colors.blue[600],
                            color: Colors.black,
                            // fontWeight: FontWeight.bold,
                            fontSize:
                            MediaQuery
                                .of(context)
                                .size
                                .height * 0.020),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(
                          left: MediaQuery
                              .of(context)
                              .size
                              .height * 0.010,
                          right: MediaQuery
                              .of(context)
                              .size
                              .height * 0.025,
                          top: MediaQuery
                              .of(context)
                              .size
                              .height * 0.005,
                          bottom: MediaQuery
                              .of(context)
                              .size
                              .height * 0.00),
                      child: TextFormField(
                        controller: purposeofmeeting,
                        focusNode: _focuspurposeofmeetname,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(
                              100), // Enforce length restriction
                        ],
                        /*  onEditingComplete: () {
                          _focuspurposeofmeetname?.unfocus();
                        },*/
                        onChanged: (value) {
                        },
                        textAlign: TextAlign.left,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          errorText: _currentduesErrorval,
                          errorStyle: TextStyle(
                              height: 0.1, color: Colors.red, fontSize: 6),
                          errorMaxLines: 1,
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                            borderSide: BorderSide(
                              color: errorBordercurrentduesnameval,
                              // width: 2.0,
                            ),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: focusedErrorBordercurrentduesnameval),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.red),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.yellow),
                          ),
                          hintText: 'Enter Purpose of Meeting',
                          hintStyle: TextStyle(fontSize: 12),
                          border: OutlineInputBorder(
                            borderRadius:
                            BorderRadius.all(Radius.circular(8.0)),
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          fillColor: Colors.white,
                          filled: true,
                          contentPadding: EdgeInsets.fromLTRB(
                            MediaQuery
                                .of(context)
                                .size
                                .height * 0.025,
                            MediaQuery
                                .of(context)
                                .size
                                .height * 0.015,
                            MediaQuery
                                .of(context)
                                .size
                                .height * 0.025,
                            MediaQuery
                                .of(context)
                                .size
                                .height * 0.015,
                          ),
                        ),
                      ),
                    ),
                  ]),
            ),
          ),


          // From Date
          Container(
              margin: EdgeInsets.symmetric(
                  vertical: MediaQuery
                      .of(context)
                      .size
                      .height * 0.00,
                  horizontal: MediaQuery
                      .of(context)
                      .size
                      .height * 0.00),
              alignment: Alignment.center,
              padding: const EdgeInsets.only(left: 0.0),
              child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[

                    // From Date and Time
                    Expanded(
                      flex: 1,
                      child:
                      Container(
                        padding: EdgeInsets.only(
                            left: MediaQuery
                                .of(context)
                                .size
                                .height * 0.00,
                            right: MediaQuery
                                .of(context)
                                .size
                                .height * 0.005,
                            top: MediaQuery
                                .of(context)
                                .size
                                .height * 0.01,
                            bottom: MediaQuery
                                .of(context)
                                .size
                                .height * 0.01),
                        width: double.infinity,
                        // height: SizeConfig.blockSizeVertical * 15,
                        /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                padding: EdgeInsets.only(
                                    left: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.010,
                                    right: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.005,
                                    top: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.0,
                                    bottom: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.00),
                                child: Text.rich(
                                  TextSpan(
                                    children: <InlineSpan>[
                                      WidgetSpan(
                                        child: Text(
                                          'From Date',
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.018),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.only(
                                    left: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.010,
                                    right: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.025,
                                    top: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.005,
                                    bottom: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.00),
                                child: TextFormField(
                                  controller: fromDateController,
                                  keyboardType: TextInputType.multiline,
                                  validator: (text) {
                                    if (text == null || text.isEmpty) {
                                      return 'Date and time are required';
                                    }
                                    return null;
                                  },
                                  autovalidateMode: AutovalidateMode.onUserInteraction,
                                  maxLines: 1,
                                  textCapitalization: TextCapitalization.characters,
                                  readOnly: true,
                                  style: TextStyle(color: Colors.black),
                                  decoration: InputDecoration(
                                    isDense: true,
                                    contentPadding: EdgeInsets.fromLTRB(
                                      MediaQuery.of(context).size.height * 0.025,
                                      MediaQuery.of(context).size.height * 0.015,
                                      MediaQuery.of(context).size.height * 0.025,
                                      MediaQuery.of(context).size.height * 0.015,
                                    ),
                                    filled: true,
                                    errorMaxLines: 2,
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(width: 2, color: Colors.redAccent),
                                    ),
                                    fillColor: Colors.white10,
                                    hintText: "Select Date and Time",
                                    hintStyle: TextStyle(
                                      color: Colors.grey,
                                      fontSize: MediaQuery.of(context).size.height * 0.018,
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(5.0),
                                      borderSide: BorderSide(color: Colors.grey),
                                    ),
                                    enabledBorder: const OutlineInputBorder(
                                      borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                      borderSide: BorderSide(color: Colors.grey),
                                    ),
                                  ),
                                  onTap: () async {
                                    final DateTime? pickedDate = await showDatePicker(
                                      context: context,
                                      initialDate: DateTime.now(),
                                      firstDate: DateTime.now().subtract(Duration(days: 3)),
                                      lastDate: DateTime.now(),
                                    );

                                    if (pickedDate != null) {
                                      final TimeOfDay? pickedTime = await showTimePicker(
                                        context: context,
                                        initialTime: TimeOfDay.now(),
                                      );

                                      if (pickedTime != null) {
                                        final DateTime combinedDateTime = DateTime(
                                          pickedDate.year,
                                          pickedDate.month,
                                          pickedDate.day,
                                          pickedTime.hour,
                                          pickedTime.minute,
                                        );

                                        final String formattedDateTime = DateFormat('dd/MMM/yyyy hh:mm a').format(combinedDateTime);
                                        final String dateForPosting = DateFormat('yyyy-MM-dd HH:mm:ss').format(combinedDateTime);

                                        setState(() {
                                          fromDateController.text = formattedDateTime;
                                          selectedbeforeDate = combinedDateTime;
                                          Fromdateforposting = formattedDateTime;
                                          toDateController.clear();
                                        });
                                      } else {
                                        print("Time is not selected");
                                      }
                                    } else {
                                      print("Date is not selected");
                                    }
                                  },
                                ),
                              ),
                            ]),
                      ),
                    ),





                  ])),


          // To Date
          Container(
              margin: EdgeInsets.symmetric(
                  vertical: MediaQuery
                      .of(context)
                      .size
                      .height * 0.00,
                  horizontal: MediaQuery
                      .of(context)
                      .size
                      .height * 0.00),
              alignment: Alignment.center,
              padding: const EdgeInsets.only(left: 0.0),
              child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[



                    // To Date and Time
                    Expanded(
                      flex: 1,
                      child:
                      Container(
                        padding: EdgeInsets.only(
                            left: MediaQuery
                                .of(context)
                                .size
                                .height * 0.00,
                            right: MediaQuery
                                .of(context)
                                .size
                                .height * 0.005,
                            top: MediaQuery
                                .of(context)
                                .size
                                .height * 0.0,
                            bottom: MediaQuery
                                .of(context)
                                .size
                                .height * 0.01),
                        width: double.infinity,
                        // height: SizeConfig.blockSizeVertical * 15,
                        /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                padding: EdgeInsets.only(
                                    left: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.010,
                                    right: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.005,
                                    top: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.0,
                                    bottom: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.00),
                                child: Text.rich(
                                  TextSpan(
                                    children: <InlineSpan>[
                                      WidgetSpan(
                                        child: Text(
                                          'To Date',
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize: MediaQuery
                                                  .of(context)
                                                  .size
                                                  .height *
                                                  0.018),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.only(
                                    left: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.010,
                                    right: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.025,
                                    top: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.005,
                                    bottom: MediaQuery
                                        .of(context)
                                        .size
                                        .height * 0.00),
                                child:  TextFormField(
                                  controller: toDateController,
                                  keyboardType: TextInputType.multiline,
                                  validator: (text) {
                                    if (text == null || text.isEmpty) {
                                      return 'Date and time are required';
                                    }
                                    return null;
                                  },
                                  autovalidateMode: AutovalidateMode.onUserInteraction,
                                  maxLines: 1,
                                  textCapitalization: TextCapitalization.characters,
                                  readOnly: true,
                                  style: TextStyle(color: Colors.black),
                                  decoration: InputDecoration(
                                    isDense: true,
                                    contentPadding: EdgeInsets.fromLTRB(
                                      MediaQuery.of(context).size.height * 0.025,
                                      MediaQuery.of(context).size.height * 0.015,
                                      MediaQuery.of(context).size.height * 0.025,
                                      MediaQuery.of(context).size.height * 0.015,
                                    ),
                                    filled: true,
                                    errorMaxLines: 2,
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(width: 2, color: Colors.redAccent),
                                    ),
                                    fillColor: Colors.white10,
                                    hintText: "Select Date and Time",
                                    hintStyle: TextStyle(
                                      color: Colors.grey,
                                      fontSize: MediaQuery.of(context).size.height * 0.018,
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(5.0),
                                      borderSide: BorderSide(color: Colors.grey),
                                    ),
                                    enabledBorder: const OutlineInputBorder(
                                      borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                      borderSide: BorderSide(color: Colors.grey),
                                    ),
                                  ),
                                  onTap: () async {
                                    if (selectedbeforeDate == null) {
                                      print("Start date not selected");
                                      return;
                                    }

                                    final DateTime? pickedDate = await showDatePicker(
                                      context: context,
                                      initialDate: selectedbeforeDate,
                                      firstDate: selectedbeforeDate!,
                                      lastDate: selectedbeforeDate!,
                                    );

                                    if (pickedDate != null) {
                                      final TimeOfDay? pickedTime = await showTimePicker(
                                        context: context,
                                        initialTime: TimeOfDay(hour: 23, minute: 59),
                                      );

                                      if (pickedTime != null) {
                                        final DateTime combinedDateTime = DateTime(
                                          pickedDate.year,
                                          pickedDate.month,
                                          pickedDate.day,
                                          pickedTime.hour,
                                          pickedTime.minute,
                                        );

                                        if (combinedDateTime.isAfter(selectedbeforeDate!)) {
                                          final String formattedDateTime = DateFormat('dd/MMM/yyyy hh:mm a').format(combinedDateTime);
                                          final String dateForPosting = DateFormat('yyyy-MM-dd HH:mm:ss').format(combinedDateTime);

                                          setState(() {
                                            toDateController.text = formattedDateTime;
                                            selectedafterDate = combinedDateTime;
                                            Todateforposting = formattedDateTime;
                                          });
                                        } else {
                                          final snackBar = SnackBar(
                                            content: Text("End date and time must be after start date and time"),
                                            duration: Duration(seconds: 2),
                                            backgroundColor: Colors.red,
                                          );
                                          ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                          toDateController.clear();
                                          print("End date must be after start date");
                                        }
                                      } else {
                                        final snackBar = SnackBar(
                                          content: Text("Time is not selected"),
                                          duration: Duration(seconds: 2),
                                          backgroundColor: Colors.red,
                                        );
                                        ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                        print("Time is not selected");
                                      }
                                    } else {
                                      final snackBar = SnackBar(
                                        content: Text("Date is not selected"),
                                        duration: Duration(seconds: 2),
                                        backgroundColor: Colors.red,
                                      );
                                      ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                      print("Date is not selected");
                                    }
                                  },
                                ),
                              ),
                            ]),
                      ),
                    ),


                  ])),

          // Venue
          Container(
            padding: EdgeInsets.only(
                left: MediaQuery
                    .of(context)
                    .size
                    .height * 0.00,
                right: MediaQuery
                    .of(context)
                    .size
                    .height * 0.005,
                top: MediaQuery
                    .of(context)
                    .size
                    .height * 0.0,
                bottom: MediaQuery
                    .of(context)
                    .size
                    .height * 0.01),
            width: double.infinity,
            // height: SizeConfig.blockSizeVertical * 15,
            /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.only(
                        left: MediaQuery
                            .of(context)
                            .size
                            .height * 0.010,
                        right: MediaQuery
                            .of(context)
                            .size
                            .height * 0.005,
                        top: MediaQuery
                            .of(context)
                            .size
                            .height * 0.0,
                        bottom: MediaQuery
                            .of(context)
                            .size
                            .height * 0.00),
                    child: Text(
                      "Venue",
                      style: TextStyle(
                        // color: Colors.blue[600],
                          color: Colors.black,
                          // fontWeight: FontWeight.bold,
                          fontSize: MediaQuery
                              .of(context)
                              .size
                              .height * 0.020),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.only(
                        left: MediaQuery
                            .of(context)
                            .size
                            .height * 0.010,
                        right: MediaQuery
                            .of(context)
                            .size
                            .height * 0.025,
                        top: MediaQuery
                            .of(context)
                            .size
                            .height * 0.005,
                        bottom: MediaQuery
                            .of(context)
                            .size
                            .height * 0.00),
                    child: TextFormField(
                      controller: venueController,
                      focusNode: _focusvenuename,
                      inputFormatters: <TextInputFormatter>[
                        LengthLimitingTextInputFormatter(
                            100),
                        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9\s]')),
                      ],
                      /*  onEditingComplete: () {
                          _focusvenuename?.unfocus();
                        },*/
                      onChanged: (value) {},
                      textAlign: TextAlign.left,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        errorText: _currentduesErrorval,
                        errorStyle: TextStyle(
                            height: 0.1, color: Colors.red, fontSize: 6),
                        errorMaxLines: 1,
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                          borderSide: BorderSide(
                            color: errorBordercurrentduesnameval,
                            // width: 2.0,
                          ),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: focusedErrorBordercurrentduesnameval),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.yellow),
                        ),
                        hintText: 'Enter Venue',
                        hintStyle: TextStyle(fontSize: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8.0)),
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        fillColor: Colors.white,
                        filled: true,
                        contentPadding: EdgeInsets.fromLTRB(
                          MediaQuery
                              .of(context)
                              .size
                              .height * 0.025,
                          MediaQuery
                              .of(context)
                              .size
                              .height * 0.015,
                          MediaQuery
                              .of(context)
                              .size
                              .height * 0.025,
                          MediaQuery
                              .of(context)
                              .size
                              .height * 0.015,
                        ),
                      ),
                    ),
                  ),
                ]),
          ),

          // Participants
          Container(
            margin: EdgeInsets.only(
                top: MediaQuery
                    .of(context)
                    .size
                    .height * 0.012,
                left: MediaQuery
                    .of(context)
                    .size
                    .height * 0.012,
                bottom: MediaQuery
                    .of(context)
                    .size
                    .height * 0.012,
                right: MediaQuery
                    .of(context)
                    .size
                    .height * 0.012),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                  MediaQuery
                      .of(context)
                      .size
                      .height * 0.012),
              color: Colors.blue[50],
              boxShadow: [
                BoxShadow(color: Colors.blue[700]!, spreadRadius: 1),
              ],
            ),
            alignment: Alignment.center,
            padding: EdgeInsets.only(
                left: MediaQuery
                    .of(context)
                    .size
                    .height * 0.012),
            height: SizeConfig.blockSizeVertical * 06,
            // color: Colors.grey[200],
            child: Text('Participants :',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: MediaQuery
                      .of(context)
                      .size
                      .height * 0.025,
                )),
          ),

          // Participants ListView
          Container(
            margin:
            EdgeInsets.only(
                top: 0, bottom: 0, left: MediaQuery
                .of(context)
                .size
                .height * 0.009),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[


                //    Participants Details
                Padding(
                    padding: const EdgeInsets.all(0.0),
                    child: InkWell(
                      onTap: () {},
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius:
                          BorderRadius.all(Radius.circular(5)),
                          // border: Border.all(color: Colors.black38)
                        ),
                        child: Column(children: [
                          ListView.builder(
                              controller: ListViewcontroller,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              scrollDirection: Axis.vertical,
                              // itemCount:  3,
                              itemCount: participantList.length,
                              itemBuilder: (BuildContext context, int index) {
                                // Initialization
                                if (participantcategory.length <= index) {
                                  participantcategory.add(
                                      TextEditingController());
                                }
                                if (noofparticipantslist.length <= index) {
                                  noofparticipantslist.add(TextEditingController());
                                }
                                if (noofabsencelist.length <= index) {
                                  noofabsencelist.add(
                                      TextEditingController());
                                }





                                return Column(
                                    crossAxisAlignment: CrossAxisAlignment
                                        .start,
                                    children: <Widget>[


                                      // 1st Row
                                      Row(
                                        children: [
                                          // No
                                          Expanded(
                                              flex: 1,
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment
                                                    .start,
                                                children: [
                                                  Container(
                                                    padding: EdgeInsets.only(
                                                        left: MediaQuery
                                                            .of(
                                                            context)
                                                            .size
                                                            .height *
                                                            0.010,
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
                                                            0.00),
                                                    child: Text.rich(
                                                      TextSpan(
                                                        children: <InlineSpan>[
                                                          WidgetSpan(
                                                            child: Text(
                                                              'Sr. No',
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize: MediaQuery
                                                                      .of(
                                                                      context)
                                                                      .size
                                                                      .height *
                                                                      0.020),
                                                            ),
                                                          ),
                                                          WidgetSpan(
                                                            child: Text(
                                                              '',
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .red),
                                                            ),
                                                          ),
                                                          /*  WidgetSpan(
                                                                      child: Text(
                                                                        ' :',
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black),
                                                                      ),
                                                                    ),*/
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    padding: EdgeInsets.only(
                                                        left: MediaQuery
                                                            .of(context)
                                                            .size
                                                            .height *
                                                            0.0,
                                                        right: MediaQuery
                                                            .of(context)
                                                            .size
                                                            .height *
                                                            0.00,
                                                        top: MediaQuery
                                                            .of(context)
                                                            .size
                                                            .height *
                                                            0.0,
                                                        bottom: MediaQuery
                                                            .of(context)
                                                            .size
                                                            .height *
                                                            0.0),
                                                    margin: EdgeInsets.only(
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
                                                        bottom: MediaQuery
                                                            .of(context)
                                                            .size
                                                            .height *
                                                            0.015,
                                                        top: MediaQuery
                                                            .of(context)
                                                            .size
                                                            .height *
                                                            0.00),
                                                    decoration: BoxDecoration(
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Color(
                                                              0xFFEBF5DF),
                                                          blurRadius: 1,
                                                          spreadRadius: 1,
                                                        )
                                                      ],
                                                      color: Colors.grey[100],
                                                    ),
                                                    child: TextFormField(
                                                      readOnly:
                                                      true,
                                                      controller:
                                                      TextEditingController(
                                                          text: "${index + 1}"),
                                                      // focusNode: _focusappsecondname,

                                                      /*   onEditingComplete: () {
                                                        _focusappsecondname?.unfocus();
                                                      },*/
                                                      onChanged: (value) {},

                                                      textAlign: TextAlign.left,
                                                      keyboardType: TextInputType
                                                          .text,
                                                      decoration: InputDecoration(
                                                        // errorText: _applicantsecondnameErrorval,
                                                        errorStyle: TextStyle(
                                                            height: 0.1,
                                                            color: Colors.red,
                                                            fontSize: 6),
                                                        errorMaxLines: 1,
                                                        errorBorder: OutlineInputBorder(
                                                          borderRadius:
                                                          BorderRadius.circular(
                                                              10.0),
                                                          borderSide: BorderSide(
                                                            color: errorBorderapplimiddlenameval,
                                                            // width: 2.0,
                                                          ),
                                                        ),

                                                        focusedErrorBorder:
                                                        OutlineInputBorder(
                                                          borderSide: BorderSide(
                                                              color: focusedErrorBorderapplimiddlenameval),
                                                        ),
                                                        focusedBorder: OutlineInputBorder(
                                                          borderSide:
                                                          BorderSide(
                                                              color: Colors
                                                                  .red),
                                                        ),
                                                        enabledBorder: OutlineInputBorder(
                                                          borderSide: BorderSide(
                                                              color: Colors
                                                                  .grey),
                                                        ),

                                                        hintText: 'No',
                                                        hintStyle: TextStyle(
                                                            fontSize: 12),
                                                        border: OutlineInputBorder(
                                                          borderRadius: BorderRadius
                                                              .all(
                                                              Radius.circular(
                                                                  8.0)),
                                                          borderSide: BorderSide(
                                                              color: Colors
                                                                  .grey),
                                                        ),
                                                        fillColor: Colors.white,
                                                        filled: true,

                                                        contentPadding: EdgeInsets
                                                            .symmetric(
                                                            horizontal: 5,
                                                            vertical: 0),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              )),


                                          // Category
                                          Expanded(
                                              flex: 4,
                                              child: Column(
                                                children: [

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
                                                            .height * 0.01,
                                                        bottom: MediaQuery
                                                            .of(context)
                                                            .size
                                                            .height * 0.01),
                                                    width: double.infinity,
                                                    // height: SizeConfig.blockSizeVertical * 15,
                                                    /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                                                    child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment
                                                            .start,
                                                        children: <Widget>[
                                                          Container(
                                                            padding: EdgeInsets
                                                                .only(
                                                                left: MediaQuery
                                                                    .of(
                                                                    context)
                                                                    .size
                                                                    .height *
                                                                    0.010,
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
                                                                    0.00),
                                                            child: Text.rich(
                                                              TextSpan(
                                                                children: <
                                                                    InlineSpan>[
                                                                  WidgetSpan(
                                                                    child: Text(
                                                                      'Category',
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontSize: MediaQuery
                                                                              .of(
                                                                              context)
                                                                              .size
                                                                              .height *
                                                                              0.020),
                                                                    ),
                                                                  ),
                                                                  WidgetSpan(
                                                                    child: Text(
                                                                      '',
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .red),
                                                                    ),
                                                                  ),
                                                                  /*WidgetSpan(
                                                                      child: Text(
                                                                        ' :',
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black),
                                                                      ),
                                                                    ),*/
                                                                ],
                                                              ),
                                                            ),
                                                          ),

                                                          Container(
                                                            padding: EdgeInsets
                                                                .only(
                                                                left: MediaQuery
                                                                    .of(context)
                                                                    .size
                                                                    .height *
                                                                    0.0,
                                                                right: MediaQuery
                                                                    .of(context)
                                                                    .size
                                                                    .height *
                                                                    0.00,
                                                                top: MediaQuery
                                                                    .of(context)
                                                                    .size
                                                                    .height *
                                                                    0.0,
                                                                bottom: MediaQuery
                                                                    .of(context)
                                                                    .size
                                                                    .height *
                                                                    0.0),
                                                            margin: EdgeInsets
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
                                                                bottom: MediaQuery
                                                                    .of(context)
                                                                    .size
                                                                    .height *
                                                                    0.015,
                                                                top: MediaQuery
                                                                    .of(context)
                                                                    .size
                                                                    .height *
                                                                    0.00),
                                                            decoration: BoxDecoration(
                                                              boxShadow: [
                                                                BoxShadow(
                                                                  color: Color(
                                                                      0xFFEBF5DF),
                                                                  blurRadius: 1,
                                                                  spreadRadius: 1,
                                                                )
                                                              ],
                                                              color: Colors
                                                                  .grey[100],
                                                            ),
                                                            child: TextFormField(
                                                              controller: participantcategory[index],
                                                              /*  onEditingComplete: () {
                                                                          _focusappthirdname?.unfocus();
                                                                        },*/
                                                              onChanged: (value) {
                                                                participantList[index].category = participantcategory[index].text;
                                                                print("testing");
                                                                /*setState(() {
                                                                  participantList[index].category = participantcategory[index].text;
                                                                });*/
                                                              },

                                                              textAlign: TextAlign
                                                                  .left,
                                                              keyboardType: TextInputType.text,
                                                              inputFormatters: <TextInputFormatter>[
                                                                FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9\s]')),
                                                              ],
                                                              decoration: InputDecoration(
                                                                // errorText: legalHeirRelationDErrorVal[index],
                                                                errorStyle: TextStyle(
                                                                    height: 0.1,
                                                                    color: Colors
                                                                        .red,
                                                                    fontSize: 11),
                                                                errorMaxLines: 1,
                                                                errorBorder: OutlineInputBorder(
                                                                  borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                      10.0),
                                                                  borderSide: BorderSide(
                                                                    color: errorBorderapplilastnameval,
                                                                    // width: 2.0,
                                                                  ),
                                                                ),

                                                                focusedErrorBorder:
                                                                OutlineInputBorder(
                                                                  borderSide: BorderSide(
                                                                      color: focusedErrorBorderapplilastnameval),
                                                                ),
                                                                focusedBorder: OutlineInputBorder(
                                                                  borderSide:
                                                                  BorderSide(
                                                                      color: Colors
                                                                          .blue),
                                                                ),
                                                                enabledBorder: OutlineInputBorder(
                                                                  borderSide: BorderSide(
                                                                      color: Colors
                                                                          .grey),
                                                                ),

                                                                hintText: 'Enter Category',
                                                                hintStyle: TextStyle(
                                                                    fontSize: 12),
                                                                border: OutlineInputBorder(
                                                                  borderRadius: BorderRadius
                                                                      .all(
                                                                      Radius
                                                                          .circular(
                                                                          8.0)),
                                                                  borderSide: BorderSide(
                                                                      color: Colors
                                                                          .grey),
                                                                ),
                                                                fillColor: Colors
                                                                    .white,
                                                                filled: true,
                                                                contentPadding: EdgeInsets
                                                                    .symmetric(
                                                                    horizontal: 5,
                                                                    vertical: 0),
                                                              ),
                                                            ),
                                                          ),

                                                        ]),
                                                  ),

                                                ],
                                              )),


                                        ],
                                      ),


                                      Row(
                                          children: [
                                            // Area
                                            Expanded(
                                                flex: 2,
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment
                                                      .start,
                                                  children: [
                                                    Container(
                                                      padding: EdgeInsets.only(
                                                          left: MediaQuery
                                                              .of(
                                                              context)
                                                              .size
                                                              .height *
                                                              0.010,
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
                                                              0.00),
                                                      child: Text.rich(
                                                        TextSpan(
                                                          children: <
                                                              InlineSpan>[
                                                            WidgetSpan(
                                                              child: Text(
                                                                'No of Participants',
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .black,
                                                                    fontSize: MediaQuery
                                                                        .of(
                                                                        context)
                                                                        .size
                                                                        .height *
                                                                        0.020),
                                                              ),
                                                            ),
                                                            WidgetSpan(
                                                              child: Text(
                                                                '',
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .red),
                                                              ),
                                                            ),
                                                            /*WidgetSpan(
                                                                      child: Text(
                                                                        ' :',
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black),
                                                                      ),
                                                                    ),*/
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    Container(
                                                      padding: EdgeInsets.only(
                                                          left: MediaQuery
                                                              .of(context)
                                                              .size
                                                              .height *
                                                              0.0,
                                                          right: MediaQuery
                                                              .of(context)
                                                              .size
                                                              .height *
                                                              0.00,
                                                          top: MediaQuery
                                                              .of(context)
                                                              .size
                                                              .height *
                                                              0.0,
                                                          bottom: MediaQuery
                                                              .of(context)
                                                              .size
                                                              .height *
                                                              0.0),
                                                      margin: EdgeInsets.only(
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
                                                          bottom: MediaQuery
                                                              .of(context)
                                                              .size
                                                              .height *
                                                              0.015,
                                                          top: MediaQuery
                                                              .of(context)
                                                              .size
                                                              .height *
                                                              0.00),
                                                      decoration: BoxDecoration(
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color: Color(
                                                                0xFFEBF5DF),
                                                            blurRadius: 1,
                                                            spreadRadius: 1,
                                                          )
                                                        ],
                                                        color: Colors.grey[100],
                                                      ),
                                                      child: TextFormField(
                                                        controller: noofparticipantslist[index],

                                                        inputFormatters: <TextInputFormatter>[
                                                          LengthLimitingTextInputFormatter(
                                                              10),
                                                          FilteringTextInputFormatter.allow(RegExp(r'[0-9\s]')),
                                                        ],


                                                        onChanged: (value) {
                                                          // participantList[index].noOfParticipants = int.tryParse(noofparticipantslist[index].text ?? "") ?? 0;
                                                          participantList[index].noOfParticipants = noofparticipantslist[index].text;

                                                          print("testing");
                                                          /*setState(() {
                                                                  participantList[index].category = noofparticipantslist[index].text;
                                                                });*/
                                                        },

                                                        textAlign: TextAlign
                                                            .left,
                                                        keyboardType: TextInputType
                                                            .number,
                                                        decoration: InputDecoration(
                                                          // errorText: legalHeirAgeErrorVal[index],
                                                          errorStyle: TextStyle(
                                                              height: 0.1,
                                                              color: Colors.red,
                                                              fontSize: 6),
                                                          errorMaxLines: 1,
                                                          errorBorder: OutlineInputBorder(
                                                            borderRadius:
                                                            BorderRadius
                                                                .circular(10.0),
                                                            borderSide: BorderSide(
                                                              color: errorBorderapplilastnameval,
                                                              // width: 2.0,
                                                            ),
                                                          ),

                                                          focusedErrorBorder:
                                                          OutlineInputBorder(
                                                            borderSide: BorderSide(
                                                                color: focusedErrorBorderapplilastnameval),
                                                          ),
                                                          focusedBorder: OutlineInputBorder(
                                                            borderSide:
                                                            BorderSide(
                                                                color: Colors
                                                                    .blue),
                                                          ),
                                                          enabledBorder: OutlineInputBorder(
                                                            borderSide: BorderSide(
                                                                color: Colors
                                                                    .grey),
                                                          ),

                                                          hintText: 'Enter Participants',
                                                          hintStyle: TextStyle(
                                                              fontSize: 12),
                                                          border: OutlineInputBorder(
                                                            borderRadius: BorderRadius
                                                                .all(
                                                                Radius.circular(
                                                                    8.0)),
                                                            borderSide: BorderSide(
                                                                color: Colors
                                                                    .grey),
                                                          ),
                                                          fillColor: Colors
                                                              .white,
                                                          filled: true,
                                                          contentPadding: EdgeInsets
                                                              .symmetric(
                                                              horizontal: 5,
                                                              vertical: 0),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                )),

                                            Expanded(
                                                flex: 2,
                                                child: Column(
                                                  children: [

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
                                                              .height * 0.01,
                                                          bottom: MediaQuery
                                                              .of(context)
                                                              .size
                                                              .height * 0.01),
                                                      width: double.infinity,
                                                      // height: SizeConfig.blockSizeVertical * 15,
                                                      /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
                                                      child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment
                                                              .start,
                                                          children: <Widget>[
                                                            Container(
                                                              padding: EdgeInsets
                                                                  .only(
                                                                  left: MediaQuery
                                                                      .of(
                                                                      context)
                                                                      .size
                                                                      .height *
                                                                      0.010,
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
                                                                      0.00),
                                                              child: Text.rich(
                                                                TextSpan(
                                                                  children: <
                                                                      InlineSpan>[
                                                                    WidgetSpan(
                                                                      child: Text(
                                                                        'No of Absence',
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontSize: MediaQuery
                                                                                .of(
                                                                                context)
                                                                                .size
                                                                                .height *
                                                                                0.020),
                                                                      ),
                                                                    ),
                                                                    WidgetSpan(
                                                                      child: Text(
                                                                        '',
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .red),
                                                                      ),
                                                                    ),
                                                                    /*WidgetSpan(
                                                                      child: Text(
                                                                        ' :',
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black),
                                                                      ),
                                                                    ),*/
                                                                  ],
                                                                ),
                                                              ),
                                                            ),

                                                            Container(
                                                              padding: EdgeInsets
                                                                  .only(
                                                                  left: MediaQuery
                                                                      .of(
                                                                      context)
                                                                      .size
                                                                      .height *
                                                                      0.0,
                                                                  right: MediaQuery
                                                                      .of(
                                                                      context)
                                                                      .size
                                                                      .height *
                                                                      0.00,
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
                                                                      0.0),
                                                              margin: EdgeInsets
                                                                  .only(
                                                                  left: MediaQuery
                                                                      .of(
                                                                      context)
                                                                      .size
                                                                      .height *
                                                                      0.005,
                                                                  right: MediaQuery
                                                                      .of(
                                                                      context)
                                                                      .size
                                                                      .height *
                                                                      0.005,
                                                                  bottom: MediaQuery
                                                                      .of(
                                                                      context)
                                                                      .size
                                                                      .height *
                                                                      0.015,
                                                                  top: MediaQuery
                                                                      .of(
                                                                      context)
                                                                      .size
                                                                      .height *
                                                                      0.00),
                                                              decoration: BoxDecoration(
                                                                boxShadow: [
                                                                  BoxShadow(
                                                                    color: Color(
                                                                        0xFFEBF5DF),
                                                                    blurRadius: 1,
                                                                    spreadRadius: 1,
                                                                  )
                                                                ],
                                                                color: Colors
                                                                    .grey[100],
                                                              ),
                                                              child: TextFormField(
                                                                controller: noofabsencelist[index],

                                                                /* onEditingComplete: () {
                                                                          _focusappthirdname?.unfocus();
                                                                        },*/

                                                                inputFormatters: <TextInputFormatter>[
                                                                  LengthLimitingTextInputFormatter(
                                                                      10),
                                                                  FilteringTextInputFormatter.allow(RegExp(r'[0-9\s]')),
                                                                ],

                                                                onChanged: (
                                                                    value) {

                                                                  // participantList[index].noOfAbsense = int.tryParse(noofabsencelist[index].text ?? "") ?? 0;
                                                                  participantList[index].noOfAbsense = noofabsencelist[index].text;

                                                                  print("testing");
                                                                  /*setState(() {
                                                                  participantList[index].category = noofabsencelist[index].text;
                                                                });*/
                                                                },

                                                                textAlign: TextAlign
                                                                    .left,
                                                                keyboardType: TextInputType
                                                                    .number,
                                                                decoration: InputDecoration(
                                                                  // errorText: legalHeirRelationDErrorVal[index],
                                                                  errorStyle: TextStyle(
                                                                      height: 0.1,
                                                                      color: Colors
                                                                          .red,
                                                                      fontSize: 11),
                                                                  errorMaxLines: 1,
                                                                  errorBorder: OutlineInputBorder(
                                                                    borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                        10.0),
                                                                    borderSide: BorderSide(
                                                                      color: errorBorderapplilastnameval,
                                                                      // width: 2.0,
                                                                    ),
                                                                  ),

                                                                  focusedErrorBorder:
                                                                  OutlineInputBorder(
                                                                    borderSide: BorderSide(
                                                                        color: focusedErrorBorderapplilastnameval),
                                                                  ),
                                                                  focusedBorder: OutlineInputBorder(
                                                                    borderSide:
                                                                    BorderSide(
                                                                        color: Colors
                                                                            .blue),
                                                                  ),
                                                                  enabledBorder: OutlineInputBorder(
                                                                    borderSide: BorderSide(
                                                                        color: Colors
                                                                            .grey),
                                                                  ),

                                                                  hintText: 'Enter the Absence',
                                                                  hintStyle: TextStyle(
                                                                      fontSize: 12),
                                                                  border: OutlineInputBorder(
                                                                    borderRadius: BorderRadius
                                                                        .all(
                                                                        Radius
                                                                            .circular(
                                                                            8.0)),
                                                                    borderSide: BorderSide(
                                                                        color: Colors
                                                                            .grey),
                                                                  ),
                                                                  fillColor: Colors
                                                                      .white,
                                                                  filled: true,
                                                                  contentPadding: EdgeInsets
                                                                      .symmetric(
                                                                      horizontal: 5,
                                                                      vertical: 0),
                                                                ),
                                                              ),
                                                            ),

                                                          ]),
                                                    ),

                                                  ],
                                                )),

                                          ]
                                      ),


                                      // Delete
                                      // if (index > 0)
                                      if (participantList.length > 1)
                                        Align(
                                          alignment: Alignment.topRight,
                                          child: IconButton(
                                            iconSize: 30,
                                            color: Colors.red,
                                            icon:
                                            const Icon(Icons.delete),
                                            onPressed: () {
                                              setState(() {
                                                participantList.removeAt(index);
                                                participantcategory.removeAt(index);
                                                noofparticipantslist.removeAt(index);
                                                noofabsencelist.removeAt(index);
                                              });
                                            },
                                          ),

                                        ),


                                    ]);
                              }),

                          // Adding Participants
                          Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: <Widget>[
                                Container(
                                  height: SizeConfig.blockSizeVertical * 6,
                                  padding: EdgeInsets.only(
                                      left: MediaQuery
                                          .of(
                                          context)
                                          .size
                                          .height *
                                          0.010,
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
                                          0.01),
                                  // width: 130.0,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Color(0xFF9DCD5F), // Background color
                                    //
                                    ),
                                    /* shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(5.0),
                                              ),*/
                                    child: Text(
                                      'Add',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: MediaQuery
                                            .of(context)
                                            .size
                                            .height *
                                            0.018,
                                      ),
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        participantList.add(Participant(
                                            category: '',
                                            noOfParticipants: "",
                                            noOfAbsense: ""));
                                      });
                                    },

                                    // color: Colors.black,
                                  ),
                                ),
                              ]),


                        ]),
                      ),
                    )),


                // Add Attachments
                Container(
                  margin: EdgeInsets.only(
                      top: MediaQuery
                          .of(context)
                          .size
                          .height * 0.012,
                      left: MediaQuery
                          .of(context)
                          .size
                          .height * 0.012,
                      bottom: MediaQuery
                          .of(context)
                          .size
                          .height * 0.012,
                      right: MediaQuery
                          .of(context)
                          .size
                          .height * 0.012),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                        MediaQuery
                            .of(context)
                            .size
                            .height * 0.012),
                    color: Colors.blue[50],
                    boxShadow: [
                      BoxShadow(color: Colors.blue[700]!, spreadRadius: 1),
                    ],
                  ),
                  alignment: Alignment.center,
                  padding: EdgeInsets.only(
                      left: MediaQuery
                          .of(context)
                          .size
                          .height * 0.012),
                  height: SizeConfig.blockSizeVertical * 06,
                  // color: Colors.grey[200],
                  child: Text('Add Attachments :',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: MediaQuery
                            .of(context)
                            .size
                            .height * 0.025,
                      )),
                ),

                // 1. Adding Images
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [


                    Container(
                      padding: EdgeInsets.only(
                          left: MediaQuery
                              .of(context)
                              .size
                              .height * 0.005,
                          right: MediaQuery
                              .of(context)
                              .size
                              .height * 0.00,
                          top: MediaQuery
                              .of(context)
                              .size
                              .height * 0.01,
                          bottom: MediaQuery
                              .of(context)
                              .size
                              .height * 0.00),
                      child:

                      Text(
                        '1. Minutes of Photos',
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: MediaQuery.of(context).size.height * 0.022),
                      ),


                    ),


                    SizedBox(height: 8),


                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child:
                      Row(
                        children: List.generate(
                          _images.length, (index) =>
                            Padding(
                              padding: EdgeInsets.only(right: 8),
                              child: Stack(
                                children: [
                                  Image.file(File(_images[index].path),
                                    width: 100,
                                    height: 100,
                                    fit: BoxFit.cover,
                                  ),
                                  Positioned(
                                    top: -10,
                                    right: -15,
                                    child:
                                    IconButton(
                                      iconSize: 30,
                                      color: Colors.red,
                                      icon:
                                      const Icon(Icons.delete),
                                      onPressed: () {
                                        setState(() {
                                          _deleteImage(index);
                                        });
                                      },
                                    ),


                                  ),
                                ],
                              ),
                            ),
                        ),
                      ),
                    ),


                    SizedBox(height: 8),


                    if (_images.length < 5)
                      ElevatedButton(
                        onPressed: _selectImage,
                        child: Text('Add Image'),
                      ),
                  ],
                ),


                // 2. Adding PDF
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Container(
                      padding: EdgeInsets.only(
                          left: MediaQuery
                              .of(context)
                              .size
                              .height * 0.005,
                          right: MediaQuery
                              .of(context)
                              .size
                              .height * 0.00,
                          top: MediaQuery
                              .of(context)
                              .size
                              .height * 0.02,
                          bottom: MediaQuery
                              .of(context)
                              .size
                              .height * 0.00),
                      child:

                      Text(
                        '2. Minutes of Meeting',
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: MediaQuery.of(context).size.height * 0.022),
                      ),


                    ),



                    _pdfFile != null ?
                    ListTile(title: Text(_pdfFile!.path.split('/').last),
                      trailing: IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: _deletePDF,
                      ),
                    )
                        : SizedBox(),
                    SizedBox(height: 8),
                    ElevatedButton(
    onPressed: () {
      // _selectPDF()
    pickFiles();
    },


                      child: Text('Select PDF'),
                    ),
                  ],
                ),


              ],
            ),
          ),

          // Remarks
          Container(
            padding: EdgeInsets.only(
                left: MediaQuery
                    .of(context)
                    .size
                    .height * 0.00,
                right: MediaQuery
                    .of(context)
                    .size
                    .height * 0.005,
                top: MediaQuery
                    .of(context)
                    .size
                    .height * 0.01,
                bottom: MediaQuery
                    .of(context)
                    .size
                    .height * 0.01),
            width: double.infinity,
            // height: SizeConfig.blockSizeVertical * 15,
            /*  margin: EdgeInsets.all(    MediaQuery.of(context).size.height * 0.005),*/
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.only(
                        left: MediaQuery
                            .of(context)
                            .size
                            .height * 0.010,
                        right: MediaQuery
                            .of(context)
                            .size
                            .height * 0.005,
                        top: MediaQuery
                            .of(context)
                            .size
                            .height * 0.0,
                        bottom: MediaQuery
                            .of(context)
                            .size
                            .height * 0.00),
                    child: Text(
                      "Remarks",
                      style: TextStyle(
                        // color: Colors.blue[600],
                          color: Colors.black,
                          // fontWeight: FontWeight.bold,
                          fontSize: MediaQuery
                              .of(context)
                              .size
                              .height * 0.020),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.only(
                        left: MediaQuery
                            .of(context)
                            .size
                            .height * 0.010,
                        right: MediaQuery
                            .of(context)
                            .size
                            .height * 0.025,
                        top: MediaQuery
                            .of(context)
                            .size
                            .height * 0.005,
                        bottom: MediaQuery
                            .of(context)
                            .size
                            .height * 0.00),
                    child: TextFormField(
                      controller: RemarksController,
                      focusNode: _focusRemarksname,

                      /*  onEditingComplete: () {
                          _focusRemarksname?.unfocus();
                        },*/
                      onChanged: (value) {},
                      textAlign: TextAlign.left,
                      keyboardType: TextInputType.text,
                      inputFormatters: <TextInputFormatter>[
                        LengthLimitingTextInputFormatter(
                            100),
                        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
                      ],
                      decoration: InputDecoration(
                        errorText: _currentduesErrorval,
                        errorStyle: TextStyle(
                            height: 0.1, color: Colors.red, fontSize: 6),
                        errorMaxLines: 1,
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                          borderSide: BorderSide(
                            color: errorBordercurrentduesnameval,
                            // width: 2.0,
                          ),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: focusedErrorBordercurrentduesnameval),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.yellow),
                        ),
                        hintText: 'Enter Remarks',
                        hintStyle: TextStyle(fontSize: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8.0)),
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        fillColor: Colors.white,
                        filled: true,
                        contentPadding: EdgeInsets.fromLTRB(
                          MediaQuery
                              .of(context)
                              .size
                              .height * 0.025,
                          MediaQuery
                              .of(context)
                              .size
                              .height * 0.015,
                          MediaQuery
                              .of(context)
                              .size
                              .height * 0.025,
                          MediaQuery
                              .of(context)
                              .size
                              .height * 0.015,
                        ),
                      ),
                    ),
                  ),
                ]),
          ),

          // Bottom Buttons
          Container(
              margin: EdgeInsets.symmetric(
                  vertical: MediaQuery
                      .of(context)
                      .size
                      .height * 0.020,
                  horizontal: MediaQuery
                      .of(context)
                      .size
                      .height * 0.00),
              alignment: Alignment.center,
              padding: const EdgeInsets.only(left: 0.0),
              child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    Container(
                      width: MediaQuery
                          .of(context)
                          .size
                          .height * 0.160,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.012),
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
                      //     /* setState(() {
                      //                 });*/
                      //   },
                      //   child: Text("Submit",
                      //       textAlign: TextAlign.center,
                      //       style: TextStyle(
                      //           color: Colors.white,
                      //           fontSize: MediaQuery
                      //               .of(context)
                      //               .size
                      //               .height *
                      //               0.026)),
                      // ),
                      child: TextButton(
                        onPressed: () async {
                          validateentriesatsubmit();
                          /* setState(() {
    });*/
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                        ),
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
                    Container(
                      width: MediaQuery
                          .of(context)
                          .size
                          .height * 0.160,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              MediaQuery
                                  .of(context)
                                  .size
                                  .height * 0.012),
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
                      // child: FlatButton(
                      //   onPressed: () async {
                      //     Navigator.of(context).pushAndRemoveUntil(
                      //       MaterialPageRoute(
                      //         builder: (BuildContext context) =>
                      //             NavigationHomeScreen("Main"),
                      //       ),
                      //           (Route route) => false,
                      //     );
                      //
                      //
                      //   },
                      //   child: Text("Back",
                      //       textAlign: TextAlign.center,
                      //       style: TextStyle(
                      //           color: Colors.white,
                      //           fontSize: MediaQuery
                      //               .of(context)
                      //               .size
                      //               .height *
                      //               0.026)),
                      // ),
                      child: TextButton(
                        onPressed: () async {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (BuildContext context) => NavigationHomeScreen("Main"),
                            ),
                                (Route route) => false,
                          );
                        },
                        child: Text(
                          "Back",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: MediaQuery.of(context).size.height * 0.026,
                          ),
                        ),
                      ),

                    ),
                  ])),


        ],
      ),
    );
  }




  void validateentriesatsubmit() {

     participantcategorypre = checkForpartipantcategory();
     numofparticipantpre = checkFornoofparticipants();
     noofabsencepre = checkFornoofabsents();



    connectivityservice.checkconnectivity().then((intenet) {
      if (intenet != null && intenet) {

        if (_selectedValue == -1) {
          final snackBar = SnackBar(
            content: Text("Select Type of Meeting"),
            duration: Duration(seconds: 2),
            backgroundColor: Colors.red,
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }

        // Purpose of Meeting
        else if ( _selectedValue == 4 && (purposeofmeeting.text == null || purposeofmeeting.text == "")) {
          final snackBar = SnackBar(
            content: Text("Please Enter purpose of meeting"),
            duration: Duration(seconds: 2),
            backgroundColor: Colors.red,
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }

        // From Date
        else if (fromDateController.text == null || fromDateController.text == "") {
          final snackBar = SnackBar(
            content: Text("Please Select From Date"),
            duration: Duration(seconds: 2),
            backgroundColor: Colors.red,
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }

        // To Date
        else if (toDateController.text == null || toDateController.text == "") {
          final snackBar = SnackBar(
            content: Text("Please Select To Date"),
            duration: Duration(seconds: 2),
            backgroundColor: Colors.red,
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }




        // Venue
        else if (venueController.text == null || venueController.text == "") {
          final snackBar = SnackBar(
            content: Text("Please Enter Venue"),
            duration: Duration(seconds: 2),
            backgroundColor: Colors.red,
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }


        // Category check
        else if (participantcategorypre == true){
          setState(() {
            final snackBar = SnackBar(
              content: Text("Please enter all perticipants details"),
              duration: Duration(seconds: 2),
              backgroundColor: Colors.red,
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);

          });
        }

        // No of Participants
        else if (numofparticipantpre == true){
          setState(() {
            final snackBar = SnackBar(
              content: Text("Please enter all perticipants details."),
              duration: Duration(seconds: 2),
              backgroundColor: Colors.red,
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);

          });
        }

        // No of Absence
        else if (noofabsencepre == true){
          setState(() {
            final snackBar = SnackBar(
              content: Text("Please enter all perticipants details.."),
              duration: Duration(seconds: 2),
              backgroundColor: Colors.red,
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);

          });
        }


        // Minutes of Photos
        else if (_images.length < 1) {
          final snackBar = SnackBar(
            content: Text("Please Add Minutes of Photos"),
            duration: Duration(seconds: 2),
            backgroundColor: Colors.red,
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }

        // PDF Minutes of Meeting
        else if (_pdfFile == null || _pdfFile == "") {
          final snackBar = SnackBar(
            content: Text("Please Add Minutes of Meeting"),
            duration: Duration(seconds: 2),
            backgroundColor: Colors.red,
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }

        // Remarks
        else if (RemarksController.text == null || RemarksController.text == "") {
          final snackBar = SnackBar(
            content: Text("Please Enter Remarks"),
            duration: Duration(seconds: 2),
            backgroundColor: Colors.red,
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }


        else {
          // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
          connectivityservice.checkconnectivity().then((intenet) async {

            // Add all the participants data
            PostparticipantList = participantList.map((participant) {
              return {
                'category': participant.category ?? '',
                'noOfParticipants': participant.noOfParticipants ?? '',
                'noOfAbsense': participant.noOfAbsense ?? '',
              };
            }).toList();

            // Add all the Images names and base64
            for (int i = 0; i < _imageBase64List.length; i++) {
              // Create a map for each image with filename and base64 value
              Map<String, String> photoData = {
                "filename": _imageFileNames[i],
                "filebase64": _imageBase64List[i]
              };
              // Add the map to the list
              minuteOfPhotos.add(photoData);
            }

            if (intenet != null && intenet) {
              progressDialog?.showMaterial(title: "Submitting Data", message: "Please wait");
              print("Check Meeting Type");
              print(meetingtypeselval);

              var user = await apiService.submitmonthlyreviewmeeting(
                  meetingtypeselval == "Others" ?  purposeofmeeting.text : meetingtypeselval,
                  Fromdateforposting,
                  Todateforposting,
                  venueController.text,
                  RemarksController.text,
                  PostparticipantList,
                  minuteOfPhotos,
                  pdfNamevalue,
                pdfbase64String
              );

              if (user.status != null) {
                progressDialog?.dismiss();

                final snackBar = SnackBar(
                  duration: const Duration(minutes: 5),
                  behavior: SnackBarBehavior.floating,
                  content: Text(user.status,  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.normal,
                    fontSize:   MediaQuery.of(context).size.height * 0.024,
                  ),),
                  action: SnackBarAction(
                    label:"OK",
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                        builder: (BuildContext context) => NavigationHomeScreen("Main"),), (Route route) => false,);
                    },
                  ),
                );

                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }

              else if (user.message != null) {
                progressDialog?.dismiss();

                final snackBar = SnackBar(
                  duration: const Duration(seconds : 2),
                  behavior: SnackBarBehavior.floating,
                  content: Text(user.message,  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.normal,
                    fontSize:   MediaQuery.of(context).size.height * 0.024,
                  ),),
                );

                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }


              else {
                progressDialog?.dismiss();

                final snackBar = SnackBar(
                  duration: const Duration(seconds : 2),
                  behavior: SnackBarBehavior.floating,
                  content: Text(user.error,  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.normal,
                    fontSize:   MediaQuery.of(context).size.height * 0.024,
                  ),),
                );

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


