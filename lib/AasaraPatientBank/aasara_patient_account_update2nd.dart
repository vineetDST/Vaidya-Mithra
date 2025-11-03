import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
// import 'package:flutter_native_image/flutter_native_image.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ysr_mithra/models/Aasara_Ac_Capture_submit_response_list.dart';
import 'package:ysr_mithra/models/Aasara_Ac_Get_Family_Details.dart';
import 'package:ysr_mithra/models/Aasara_Ac_Update_Display_Main_for_Edit.dart';
import 'package:ysr_mithra/models/Aasara_Ac_Update_Get_Bank_Details.dart';
import 'package:ysr_mithra/models/Aasara_Ac_Update_Get_Branch_Details.dart';
import 'package:ysr_mithra/models/Aasara_Ac_Update_Get_IFSC_Details.dart';
import 'package:ysr_mithra/models/Aasara_Ac_Update_details_display_Main.dart';
import 'package:ysr_mithra/models/aasarabankbranchfromifsc.dart';
import 'package:ysr_mithra/screens/Navigation/navigation_home_screen.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';

class AasaraPatientBankScreen2nd extends StatefulWidget {
  @override



  List<AasaraAcUpdateDetailsDisplayforEdit> AaasaraacupdatedetaildisplaylistforEditMain ;

  AasaraPatientBankScreen2nd(this.AaasaraacupdatedetaildisplaylistforEditMain, {Key? key})
      : super(key: key);


  _AasaraPatientBankScreenState createState() => _AasaraPatientBankScreenState();
}

class _AasaraPatientBankScreenState extends State<AasaraPatientBankScreen2nd> {
  MediaQueryData? queryData;
  ExceptionHandle excep = ExceptionHandle();
  ProgressDialog? progressDialog;
  ConnectivityService connectivityservice = ConnectivityService();
  final scaffoldKey = GlobalKey<ScaffoldState>();
  APIService apiService = new APIService();
  List<AasaraAcUpdateDetailsDisplay> AasaraAcUpdateDetailsDisplayListMain = [];

  AasaraAcUpdateDetailsDisplay getAasaraAcUpdateDetailsDisplayList =
  AasaraAcUpdateDetailsDisplay();


  AasaraAcUpdateDetailsDisplayforEdit AasaraAcUpdateDetailsDisplayListforEdit = AasaraAcUpdateDetailsDisplayforEdit();

  List<AasaraAcUpdateGetFamilyDetails> AaasaraacupdateFamilyHolderdetailsMain = [];
  AasaraAcUpdateGetFamilyDetails AaasaraacupdateFamilyHolderdetails = AasaraAcUpdateGetFamilyDetails();

  List<AasaraAcUpdateGetBankDetails> AaasaraacupdateBankdetailsMain = [];
  AasaraAcUpdateGetBankDetails AaasaraacupdateBankdetails = AasaraAcUpdateGetBankDetails();

  List<AasaraAcUpdateGetBranchDetails> AaasaraacupdateBranchdetailsMain = [];
  AasaraAcUpdateGetBranchDetails AaasaraacupdateBranchdetails = AasaraAcUpdateGetBranchDetails();


  List<AasarabankbranchFromIfsc> bankbranchfromifcMain = [];
  AasarabankbranchFromIfsc bankbranchfromifc = AasarabankbranchFromIfsc();




  List<AasaraAcUpdateGetIFSCDetails> AaasaraacupdateIFSCdetailsMain = [];
  AasaraAcUpdateGetIFSCDetails AaasaraacupdateIFSCdetails = AasaraAcUpdateGetIFSCDetails();

  TextEditingController FatherOrHusbandTextController = TextEditingController();
  TextEditingController AccountNoTextController = TextEditingController();
  TextEditingController ReEnterAccountTextController = TextEditingController();
  TextEditingController RemarksTextController = TextEditingController();

  int _selectcardtypevalue = -1;
  String? _selectcardtypevaluesend;
  String? AccountHolderselectedvalue;
  String? AccountHolderNameselectedvalue;
  String? BankNameselectedvalue;
  String? BranchNameselectedvalue ;
  String? IFSCCodeselectedvalue ;
  String? AccountHoldersendvalue;
  String? AccountHolderNamesendvalue;

  XFile? GalleryimageURI;
  XFile? GalleryimageResizedForBase64;
  String? GalleryphotoBase64;
  String? GalleryImagefileName;
  String? GalleryImagefileNamewithoutpicker;
  TextEditingController searchEditTextController   = TextEditingController();

  List FamilyTypeList = ["Self", "Family Member"];

  List branchselmodeList = [
    "Bank Name",
    "IFSC Code",
  ];

  String? BranchSelectionMode;

  bool bankDetailsalreadytriggered = false;

  TextEditingController CardNumberEditTextController = TextEditingController();
  TextEditingController IFSCCodeController = TextEditingController();

  TextEditingController IFSCBankController = TextEditingController();
  TextEditingController IFSCBranchController = TextEditingController();



  String? randomvalforpassFileName;
  String? AasaraPassbookFileName;

  static const _chars = 'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
  Random _rnd = Random();
  String getRandomString(int length) => String.fromCharCodes(Iterable.generate(
      length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));


  @override
  void initState() {
    super.initState();
  }

  void _handleCardTypeSelectedchanges(int value) {
    setState(() {
      CardNumberEditTextController.clear();
      AasaraAcUpdateDetailsDisplayListMain.clear();
      /*displayreferalcardfinallistmain.clear();
      referralcarddetailsmain.setname("null");*/

      _selectcardtypevalue = value;
      switch (_selectcardtypevalue) {
        case 0:
          _selectcardtypevaluesend = "UHID";
          break;
        case 1:
          _selectcardtypevaluesend = "Case No";
          break;
        case 2:
          _selectcardtypevaluesend = "Card No";
          break;
      }
    });
  }

  Future getImageFromGallery() async {
    //Opens Android/iOS Photo Gallery and waits for user to select an image

    var image = await ImagePicker().pickImage(source: ImageSource.gallery);

    // var image = await ImagePicker.pickImage(source: ImageSource.gallery);

    // for base64 type below 2 lines
    if(image != null) {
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
        minHeight: 120,);

      List<int> imageBytes = await image.readAsBytes();

      setState(() {
        GalleryimageURI = image;
        GalleryImagefileName = image.path.split('/').last;
        GalleryImagefileNamewithoutpicker = GalleryImagefileName!.substring(12, GalleryImagefileName!.length);
        /* print(GalleryImagefileName);
      print(GalleryImagefileNamewithoutpicker);
      print(GalleryimageURI);
      print(GalleryimageResizedForBase64);*/
        // below 3 lines for base 64

        // Img.Image image11 = Img.decodeImage(await pickedImage.readAsBytes());
        // List<int> imageBytes = await image.readAsBytes();


        GalleryphotoBase64 = base64Encode(imageBytes);
        // print(GalleryphotoBase64);
      });
    }
    else {
      // User cancelled the picker
      print('No image selected.');
    }




  }

  @override
  Widget build(BuildContext context) {
    queryData = MediaQuery.of(context);
    double devicePixelRatio = queryData!.devicePixelRatio;
    TextStyle style18 = new TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.025, color: Colors.black87);
    TextStyle style16 = new TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.023, color: Colors.black54);
    TextStyle style22 = new TextStyle(inherit: true, fontSize:  MediaQuery.of(context).size.height * 0.030, color: Colors.black);
    TextStyle optionstyle16 = new TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.023, color: Colors.black);
    TextStyle optionstyle16sel = new TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.023, fontWeight: FontWeight.bold, color: Colors.white);
    TextStyle style16cardval = new TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.023, color: Colors.blue);
    TextStyle style22titledarkblue = new TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.030, fontWeight: FontWeight.bold, color: Colors.blue[900]);
    TextStyle style18title = new TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.025, color: Colors.black);
    TextStyle style17DDSELVal = new TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.024, color: Colors.black54);
    TextStyle style17DDHintVal = new TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.024, color: Colors.black26);
    TextStyle style18upload = new TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.025, color: Colors.black54);

    SizeConfig().init(context);

    // FocusScope.of(context).requestFocus(new FocusNode());

    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);

    setState(() {
      if (!bankDetailsalreadytriggered) {
        GetACUpdateBankNameList();
        bankDetailsalreadytriggered = true;
      }
    });


    setState(() {
      if (AccountHolderselectedvalue == "Self") {
        AccountHoldersendvalue = "S";

        for (int i = 0; i < widget.AaasaraacupdatedetaildisplaylistforEditMain.length; i++) {
          AasaraAcUpdateDetailsDisplayListforEdit = widget.AaasaraacupdatedetaildisplaylistforEditMain[0];
          AccountHolderNamesendvalue = AasaraAcUpdateDetailsDisplayListforEdit.patientName;
        }

      } else {
        AccountHoldersendvalue = "F";
        AccountHolderNamesendvalue = AccountHolderNameselectedvalue;
      }


    });




    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Colors.grey.shade300,
      // resizeToAvoidBottomInset: false,
      appBar: AppBar(title: Text("Aasara Patient Bank"), centerTitle: true,
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,

          actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
          ]),
      body: SingleChildScrollView(

        child: Column(children: <Widget>[


          Container(
            child: ListView.builder(
              physics: ScrollPhysics(),
              // physics: const AlwaysScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount:
              widget.AaasaraacupdatedetaildisplaylistforEditMain.length,
              itemBuilder: (BuildContext context, int index) {
                AasaraAcUpdateDetailsDisplayListforEdit = widget.AaasaraacupdatedetaildisplaylistforEditMain[index];



                return Container(
                  height: SizeConfig.blockSizeVertical * 28,
                  padding: EdgeInsets.symmetric(
                      horizontal:
                      MediaQuery.of(context).size.height * 0.007,
                      vertical:
                      MediaQuery.of(context).size.height * 0.003),
                  color: Colors.white,
                  child: InkWell(
                    onTap: () {
                      /*  DoAPICallForEditable(AaasaraacupdatedetaildisplaylistforEditMain[index].accstatusCode, AaasaraacupdatedetaildisplaylistforEditMain[index].caseId );

                          */ /* progressDialog.showMaterial(
                                title: "Loading Data", message: "Please wait");*/
                      // Fluttertoast.showToast(msg: "Selected ${index}", toastLength: Toast.LENGTH_SHORT);
                    },
                    child: Card(
                      color: Colors.blue[200],
                      child: Column(
                        children: <Widget>[
                          Expanded(
                            flex: 1,
                            child: Container(
                              color: Colors.green[300],
                              padding: EdgeInsets.only(
                                  left:
                                  MediaQuery.of(context).size.height *
                                      0.005),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.start,
                                crossAxisAlignment:
                                CrossAxisAlignment.center,
                                children: [
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Image.asset(
                                        'assets/case_search.png',
                                        color: Colors.black),
                                  ),
                                  Container(
                                      margin: EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.005),
                                      child: Text(
                                        // AasaraAcUpdateDetailsDisplayListforEdit
                                        //     .caseId !=
                                        //     null
                                        //     ? AasaraAcUpdateDetailsDisplayListforEdit
                                        //     .caseId
                                        //     : "Case No",
                                        AasaraAcUpdateDetailsDisplayListforEdit.caseId ?? 'Case No',
                                        style: style18,
                                      ))
                                ],
                              ),
                            ),
                          ),

                          Expanded(
                            flex: 3,
                            child: Container(
                              color: Colors.white70,
                              // alignment: Alignment.center,
                              padding: EdgeInsets.only(
                                  left:
                                  MediaQuery.of(context).size.height *
                                      0.007,
                                  top:
                                  MediaQuery.of(context).size.height *
                                      0.007),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                MainAxisAlignment.start,
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: <Widget>[
                                  Expanded(
                                    flex: 2,
                                    child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.start,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Text("Card No : ",
                                              style: style18),
                                          Text(
                                              // AasaraAcUpdateDetailsDisplayListforEdit
                                              //     .cardNo !=
                                              //     null
                                              //     ? AasaraAcUpdateDetailsDisplayListforEdit
                                              //     .cardNo
                                              //     : "Card Number",
                                              AasaraAcUpdateDetailsDisplayListforEdit.cardNo ?? "Card Number",
                                              overflow:
                                              TextOverflow.ellipsis,
                                              style: style16),
                                        ]),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                        MainAxisAlignment.start,
                                        children: <Widget>[
                                          Text("A/C Status : ",
                                              // maxLines: 1,
                                              overflow:
                                              TextOverflow.ellipsis,
                                              style: style18),
                                          Text(
                                              // AasaraAcUpdateDetailsDisplayListforEdit
                                              //     .accStatus !=
                                              //     null
                                              //     ? AasaraAcUpdateDetailsDisplayListforEdit
                                              //     .accStatus
                                              //     : "A/C Status",
                                              AasaraAcUpdateDetailsDisplayListforEdit.accStatus ?? "A/C Status",
                                              maxLines: 1,
                                              overflow:
                                              TextOverflow.ellipsis,
                                              style: style16),
                                        ]),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Column(
                                      // mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                        MainAxisAlignment.start,
                                        children: <Widget>[
                                          Text(
                                            "Hospital Name : ",
                                            // maxLines: 1,
                                            overflow:
                                            TextOverflow.ellipsis,
                                            style: style18,
                                          ),
                                          Text(
                                              // AasaraAcUpdateDetailsDisplayListforEdit
                                              //     .hospName !=
                                              //     null
                                              //     ? AasaraAcUpdateDetailsDisplayListforEdit
                                              //     .hospName
                                              //     : "Hospital Name",
                                              AasaraAcUpdateDetailsDisplayListforEdit.hospName ?? "Hospital Name",
                                              maxLines: 1,
                                              overflow:
                                              TextOverflow.ellipsis,
                                              style: style16),
                                        ]),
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
          ),






          Container(
            color: Colors.white,
            child: Padding(
                padding: EdgeInsets.symmetric(
                    vertical: MediaQuery.of(context).size.height * 0.010,
                    horizontal:
                    MediaQuery.of(context).size.height * 0.015),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text("Patient A/C Details Form : ",
                          textAlign: TextAlign.start,
                          style: style22titledarkblue),
                      SizedBox(height: SizeConfig.blockSizeVertical * 02),
                      Container(
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text("A/C Holder Type",
                                  textAlign: TextAlign.start,
                                  style: style18title),
                              Container(
                                margin: EdgeInsets.only(
                                    bottom: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.020,
                                    top: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.002),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                  color: Colors.grey[200],
                                ),
                                alignment: Alignment.centerLeft,
                                padding: EdgeInsets.only(
                                    left: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.015),
                                height: SizeConfig.blockSizeVertical * 07,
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
                                            value: AccountHolderselectedvalue,
                                            iconSize: MediaQuery.of(context).size.height * 0.040,
                                            // icon: (null),
                                            style: style17DDSELVal,
                                            hint: Text(
                                                "Select A/C Holder Type",
                                                style: style17DDHintVal),
                                            onChanged: (String? newValue) {
                                              setState(() {
                                                AccountHolderselectedvalue = newValue;
                                              });
                                              setState(()  {
                                                AccountHolderNameselectedvalue = null;
                                                DoAPICallForFamilyACHolderName(AasaraAcUpdateDetailsDisplayListforEdit.caseId ?? '');

                                                /*  print(
                                                          AccountHolderselectedvalue);*/
                                              });
                                            },
                                            items: FamilyTypeList?.map(
                                                    (item) {
                                                  return new DropdownMenuItem(
                                                    child: new Text(
                                                      item != null
                                                          ? "${item}"
                                                          : "Select A/C Holder",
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
                            ]),
                      ),

                      Visibility(
                        visible: AccountHolderselectedvalue == "Self"
                            ? true
                            : false,
                        child:
                        Container(
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text("A/C Holder Name",
                                    textAlign: TextAlign.start,
                                    style: style18title),
                                Container(
                                  margin: EdgeInsets.only(
                                      bottom: MediaQuery.of(context)
                                          .size
                                          .height *
                                          0.020,
                                      top: MediaQuery.of(context)
                                          .size
                                          .height *
                                          0.002),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                    color: Colors.grey[200],
                                  ),
                                  alignment: Alignment.centerLeft,
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context)
                                          .size
                                          .height *
                                          0.030),
                                  height: SizeConfig.blockSizeVertical * 07,
                                  // color: Colors.grey[200],
                                  child: Text(
                                    // AasaraAcUpdateDetailsDisplayListforEdit
                                    //     .patientName !=
                                    //     null
                                    //     ? AasaraAcUpdateDetailsDisplayListforEdit
                                    //     .patientName
                                    //     : "A/C Holder Name",
                                    AasaraAcUpdateDetailsDisplayListforEdit.patientName ??  "A/C Holder Name",
                                    style: style17DDSELVal,
                                  ),
                                ),
                              ]),
                        ),),




                      Visibility(
                        visible: AccountHolderselectedvalue == "Family Member"
                            ? true
                            : false,
                        child:
                        Container(
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text("A/C Holder Name",
                                    textAlign: TextAlign.start,
                                    style: style18title),
                                Container(
                                  margin: EdgeInsets.only(
                                      bottom: MediaQuery.of(context)
                                          .size
                                          .height *
                                          0.020,
                                      top: MediaQuery.of(context)
                                          .size
                                          .height *
                                          0.002),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                    color: Colors.grey[200],
                                  ),
                                  alignment: Alignment.centerLeft,
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context)
                                          .size
                                          .height *
                                          0.015),
                                  height: SizeConfig.blockSizeVertical * 07,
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
                                              value:
                                              AccountHolderNameselectedvalue,
                                              iconSize: MediaQuery.of(context).size.height * 0.040,
                                              // icon: (null),
                                              style: style17DDSELVal,
                                              hint: Text("Holder Name",
                                                  style: style17DDHintVal),
                                              onChanged: (String? newValue) {
                                                setState(() {
                                                  AccountHolderNameselectedvalue = newValue;
                                                });
                                                setState(() async {
                                                  // DoAPICall();
                                                  // progressDialog?.showMaterial(title: "Loading Data", message: "Please wait");
                                                  // print(AccountHolderNameselectedvalue);
                                                });
                                              },
                                              items: AaasaraacupdateFamilyHolderdetailsMain
                                                  ?.map((AaasaraacupdateFamilyHolderdetails) {
                                                String slocname =
                                                    AaasaraacupdateFamilyHolderdetails.memberName ?? '';
                                                // print(slocname);
                                                return new DropdownMenuItem(
                                                  child: new Text(
                                                    AaasaraacupdateFamilyHolderdetails.memberName !=
                                                        null
                                                        ? "${AaasaraacupdateFamilyHolderdetails.memberName}"
                                                        : "A/C Holder Name",
                                                    overflow:
                                                    TextOverflow
                                                        .ellipsis,
                                                  ),
                                                  value: AaasaraacupdateFamilyHolderdetails
                                                      .memberName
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
                              ]),
                        ),),

                      Container(
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text("Father/Husband Name",
                                  textAlign: TextAlign.start,
                                  style: style18title),
                              Container(
                                margin: EdgeInsets.only(
                                    bottom: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.020,
                                    top: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.002),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                  color: Colors.grey[200],
                                ),
                                alignment: Alignment.centerLeft,
                                padding: EdgeInsets.only(
                                    left: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.030),
                                height: SizeConfig.blockSizeVertical * 07,
                                child: TextFormField(
                                  autofocus: false,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(30),
                                    FilteringTextInputFormatter.allow(
                                        RegExp('[a-zA-Z0-9]')),
                                  ],
                                  controller: FatherOrHusbandTextController,
                                  decoration: new InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "Enter Father/Husband Name",
                                    hintStyle: style17DDHintVal,
                                  ),
                                  style: style17DDSELVal,
                                ),
                              ),
                            ]),
                      ),
                      Container(
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text("A/C Number",
                                  textAlign: TextAlign.start,
                                  style: style18title),
                              Container(
                                margin: EdgeInsets.only(
                                    bottom: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.020,
                                    top: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.002),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                  color: Colors.grey[200],
                                ),
                                alignment: Alignment.centerLeft,
                                padding: EdgeInsets.only(
                                    left: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.030),
                                height: SizeConfig.blockSizeVertical * 07,
                                child: TextFormField(
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(20),
                                    FilteringTextInputFormatter.allow(
                                        RegExp('[0-9]'))
                                  ],
                                  autofocus: false,
                                  keyboardType: TextInputType.number,
                                  controller: AccountNoTextController,
                                  decoration: new InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "Enter A/c Number",
                                    hintStyle: style17DDHintVal,
                                  ),
                                  style: style17DDSELVal,
                                ),
                              ),
                            ]),
                      ),



                      Container(
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text("Re-Enter A/C Number",
                                  textAlign: TextAlign.start,
                                  style: style18title),
                              Container(
                                margin: EdgeInsets.only(
                                    bottom: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.020,
                                    top: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.002),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                  color: Colors.grey[200],
                                ),
                                alignment: Alignment.centerLeft,
                                padding: EdgeInsets.only(
                                    left: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.030),
                                height: SizeConfig.blockSizeVertical * 07,
                                child: TextFormField(
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(20),
                                    FilteringTextInputFormatter.allow(
                                        RegExp('[0-9]'))
                                  ],
                                  autofocus: false,
                                  keyboardType: TextInputType.number,
                                  controller: ReEnterAccountTextController,
                                  decoration: new InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "Enter Same A/c Number",
                                    hintStyle: style17DDHintVal,
                                  ),
                                  style: style17DDSELVal,
                                ),
                              ),
                            ]),
                      ),









                      Container(
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text("Branch Selection Mode",
                                  textAlign: TextAlign.start,
                                  style: TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.027, color: Colors.black87)),
                              Container(
                                margin: EdgeInsets.only(bottom: MediaQuery.of(context).size.height * 0.013),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.013),
                                  color: Colors.grey[200],
                                ),
                                alignment: Alignment.centerLeft,
                                padding:
                                EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.022),
                                height:
                                MediaQuery.of(context).size.height *
                                    0.070,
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
                                            value:
                                            BranchSelectionMode,
                                            iconSize: MediaQuery.of(context).size.height * 0.040,
                                            // icon: (null),
                                            style: TextStyle(inherit: true, fontSize: MediaQuery.of(context).size.height * 0.024, color: Colors.black54),
                                            hint: Text("Select Mode",
                                                style: TextStyle(
                                                  color: Colors.black26,
                                                  fontSize: MediaQuery.of(context).size.height * 0.025,
                                                )),
                                            onChanged: (String? newValue) {
                                              setState(() {
                                                BranchSelectionMode = newValue;
                                                BankNameselectedvalue = null;
                                                BranchNameselectedvalue = null;
                                                IFSCCodeController.clear();

                                                /* searchEditTextController.clear();
                                                      IFSCBankController.clear();
                                                      IFSCBranchController.clear();*/

                                              });
                                              /* setState(() async {

                                                    });*/
                                            },

                                            items: branchselmodeList?.map((item) {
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
                            ]),
                      ),









                      Visibility(
                        visible: BranchSelectionMode == "Bank Name" ? true : false,
                        child:

                        Container(
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text("Bank Name",
                                    textAlign: TextAlign.start,
                                    style: style18title),
                                Container(
                                  margin: EdgeInsets.only(
                                      bottom: MediaQuery.of(context)
                                          .size
                                          .height *
                                          0.020,
                                      top: MediaQuery.of(context)
                                          .size
                                          .height *
                                          0.002),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                    color: Colors.grey[200],
                                  ),
                                  alignment: Alignment.centerLeft,
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context)
                                          .size
                                          .height *
                                          0.015),
                                  height: SizeConfig.blockSizeVertical * 07,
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
                                              value: BankNameselectedvalue,
                                              iconSize: MediaQuery.of(context).size.height * 0.040,
                                              // icon: (null),
                                              style: style17DDSELVal,
                                              hint: Text("Select Bank",
                                                  style: style17DDHintVal),
                                              onChanged: (String? newValue) {
                                                setState(() {
                                                  BankNameselectedvalue = newValue;
                                                });
                                                setState(()  {
                                                  // DoAPICall();
                                                  BranchNameselectedvalue = null;
                                                  IFSCCodeController.clear();
                                                  GetACUpdateBranchNameList(BankNameselectedvalue ?? '');
                                                  progressDialog?.showMaterial(title: "Loading Branches", message: "Please wait");
                                                  // print(BankNameselectedvalue);
                                                });
                                              },
                                              items: AaasaraacupdateBankdetailsMain
                                                  ?.map((AaasaraacupdateBankdetails) {
                                                String slocname =
                                                    AaasaraacupdateBankdetails.bankName ?? '';
                                                // print(slocname);
                                                return new DropdownMenuItem(
                                                  child: new Text(
                                                    AaasaraacupdateBankdetails.bankName != null
                                                        ? "${AaasaraacupdateBankdetails.bankName}"
                                                        : "Bank Name",
                                                    overflow:
                                                    TextOverflow
                                                        .ellipsis,
                                                  ),
                                                  value: AaasaraacupdateBankdetails
                                                      .bankName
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
                              ]),
                        ),
                      ),




                      Visibility(
                        visible: BranchSelectionMode == "Bank Name" ? true : false,
                        child:
                        Container(
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text("Branch Name",
                                    textAlign: TextAlign.start,
                                    style: style18title),
                                Container(
                                  margin: EdgeInsets.only(
                                      bottom: MediaQuery.of(context)
                                          .size
                                          .height *
                                          0.020,
                                      top: MediaQuery.of(context)
                                          .size
                                          .height *
                                          0.002),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                    color: Colors.grey[200],
                                  ),
                                  alignment: Alignment.centerLeft,
                                  padding: EdgeInsets.only(
                                      left: MediaQuery.of(context)
                                          .size
                                          .height *
                                          0.015),
                                  height: SizeConfig.blockSizeVertical * 07,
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
                                              value: BranchNameselectedvalue,
                                              iconSize: MediaQuery.of(context).size.height * 0.040,
                                              // icon: (null),
                                              style: style17DDSELVal,
                                              hint: Text("Select Branch",
                                                  style: style17DDHintVal),
                                              onChanged: (String? newValue) {
                                                setState(() {
                                                  BranchNameselectedvalue = newValue;
                                                });
                                                setState(()  {
                                                  IFSCCodeselectedvalue = null;
                                                  IFSCCodeController.clear();
                                                  GetACUpdateIFSCNameList(BranchNameselectedvalue ?? '');
                                                  progressDialog?.showMaterial(title: "Loading ifsc Codes", message: "Please wait");
                                                  // print(BranchNameselectedvalue);
                                                });
                                              },
                                              items: AaasaraacupdateBranchdetailsMain
                                                  ?.map((AaasaraacupdateBranchdetails) {
                                                String slocname =
                                                    AaasaraacupdateBranchdetails.branchName ?? '';
                                                // print(slocname);
                                                return new DropdownMenuItem(
                                                  child: new Text(
                                                    AaasaraacupdateBranchdetails.branchName != null
                                                        ? "${AaasaraacupdateBranchdetails.branchName}"
                                                        : "Branch Name",
                                                    overflow:
                                                    TextOverflow
                                                        .ellipsis,
                                                  ),
                                                  value: AaasaraacupdateBranchdetails
                                                      .branchName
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
                              ]),
                        ),
                      ),



                      Visibility(
                        visible: BranchSelectionMode == "Bank Name" ? true : false,
                        child:
                        Container(
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[

                                Text(
                                    "IFSC Code",
                                    textAlign: TextAlign.start,
                                    style: style18title),
                                Container(
                                  margin: EdgeInsets.only(bottom: MediaQuery.of(context).size.height * 0.013),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.013),
                                    color: Colors.grey[200],
                                  ),
                                  alignment: Alignment.centerLeft,
                                  padding:
                                  EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.030),
                                  height:
                                  MediaQuery.of(context).size.height *
                                      0.070,
                                  child: TextFormField(
                                    readOnly: true,
                                    autofocus: false,
                                    keyboardType: TextInputType.text,
                                    controller: IFSCCodeController,
                                    decoration: new InputDecoration(
                                      border: InputBorder.none,
                                      hintText: "IFSC Code",
                                      hintStyle: style17DDHintVal,
                                    ),
                                    style: style18upload,
                                  ),
                                ),
                              ]),
                        ),
                      ),

                      /*   Container(
                              child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text("IFSC Code",
                                        textAlign: TextAlign.start,
                                        style: style18title),
                                    Container(
                                      margin: EdgeInsets.only(
                                          bottom: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.020,
                                          top: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.002),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                        color: Colors.grey[200],
                                      ),
                                      alignment: Alignment.centerLeft,
                                      padding: EdgeInsets.only(
                                          left: MediaQuery.of(context)
                                              .size
                                              .height *
                                              0.015),
                                      height: SizeConfig.blockSizeVertical * 07,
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
                                                  value: IFSCCodeselectedvalue,
                                                  iconSize: MediaQuery.of(context).size.height * 0.040,
                                                  // icon: (null),
                                                  style: style17DDSELVal,
                                                  hint: Text("Select IFSC Code",
                                                      style: style17DDHintVal),
                                                  onChanged: (String newValue) {
                                                    setState(() {
                                                      IFSCCodeselectedvalue = newValue;
                                                    });
                                                    setState(() async {
                                                      // BranchNameselectedvalue = null;
                                                     *//* GetACUpdateIFSCNameList(BranchNameselectedvalue);
                                                      progressDialog.showMaterial(title: "Loading ifsc Codes", message: "Please wait");*//*
                                                      print(IFSCCodeselectedvalue);
                                                    });
                                                  },
                                                  items: AaasaraacupdateIFSCdetailsMain
                                                      ?.map((AaasaraacupdateIFSCdetails) {
                                                    String slocname =
                                                        AaasaraacupdateIFSCdetails.ifscCode;
                                                    print(slocname);
                                                    return new DropdownMenuItem(
                                                      child: new Text(
                                                        AaasaraacupdateIFSCdetails.ifscCode != null
                                                            ? "${AaasaraacupdateIFSCdetails.ifscCode}"
                                                            : "IFSC Code",
                                                        overflow:
                                                        TextOverflow
                                                            .ellipsis,
                                                      ),
                                                      value: AaasaraacupdateIFSCdetails
                                                          .ifscCode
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
                                  ]),
                            ),*/





                      Visibility(
                        visible: BranchSelectionMode == "IFSC Code" ? true : false,
                        child:
                        Container(
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text("IFSC Code",
                                    textAlign: TextAlign.start,
                                    style: style18title),


                              ]),
                        ),
                      ),






                      // For Search

                      Visibility(
                        visible: BranchSelectionMode == "IFSC Code" ? true : false,
                        child:
                        Container(
                          margin: EdgeInsets.only(bottom: MediaQuery.of(context).size.height * 0.013),
                          padding:  EdgeInsets.symmetric(horizontal:  MediaQuery.of(context).size.height * 0.00, vertical: 0.0),
                          child: Card(
                            child: Container(
                              child: TextFormField(
                                autofocus: false,
                                controller: searchEditTextController,
                                inputFormatters:[LengthLimitingTextInputFormatter(15), FilteringTextInputFormatter.allow(RegExp('[a-zA-Z0-9 ]'))],
                                keyboardType: TextInputType.text,
                                onChanged: (value) {



                                  /*   setState(() {
                                        filterSearchResults(value);
                                      });*/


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
                                  /*  prefixIcon: IconButton(
                                          onPressed: () {}, icon: Icon(Icons.search)),
*/

                                  suffixIcon:  IconButton(
                                      onPressed: () async{

                                        bankbranchifschindathago( );


                                      }, icon: Icon(Icons.search)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),























                      Visibility(
                        visible: BranchSelectionMode == "IFSC Code" ? true : false,
                        child:
                        Container(
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[

                                Text(
                                    "Bank Name",
                                    textAlign: TextAlign.start,
                                    style: style18title),
                                Container(
                                  margin: EdgeInsets.only(bottom: MediaQuery.of(context).size.height * 0.013),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.013),
                                    color: Colors.grey[200],
                                  ),
                                  alignment: Alignment.centerLeft,
                                  padding:
                                  EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.030),
                                  height:
                                  MediaQuery.of(context).size.height *
                                      0.070,
                                  child: TextFormField(
                                    readOnly: true,
                                    autofocus: false,
                                    keyboardType: TextInputType.text,
                                    controller: IFSCBankController,
                                    decoration: new InputDecoration(
                                      border: InputBorder.none,
                                      hintText: "Bank Name",
                                      hintStyle: style17DDHintVal,
                                    ),
                                    style: style18upload,
                                  ),
                                ),
                              ]),
                        ),
                      ),




                      Visibility(
                        visible: BranchSelectionMode == "IFSC Code" ? true : false,
                        child:
                        Container(
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[

                                Text(
                                    "Branch Name",
                                    textAlign: TextAlign.start,
                                    style: style18title),
                                Container(
                                  margin: EdgeInsets.only(bottom: MediaQuery.of(context).size.height * 0.013),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.013),
                                    color: Colors.grey[200],
                                  ),
                                  alignment: Alignment.centerLeft,
                                  padding:
                                  EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.030),
                                  height:
                                  MediaQuery.of(context).size.height *
                                      0.070,
                                  child: TextFormField(
                                    readOnly: true,
                                    autofocus: false,
                                    keyboardType: TextInputType.text,
                                    controller: IFSCBranchController,
                                    decoration: new InputDecoration(
                                      border: InputBorder.none,
                                      hintText: "Branch Name",
                                      hintStyle: style17DDHintVal,
                                    ),
                                    style: style18upload,
                                  ),
                                ),
                              ]),
                        ),
                      ),








                      Container(
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text("Remarks",
                                  textAlign: TextAlign.start,
                                  style: style18title),
                              Container(
                                margin: EdgeInsets.only(
                                    bottom: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.020,
                                    top: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.002),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                  color: Colors.grey[200],
                                ),
                                alignment: Alignment.centerLeft,
                                padding: EdgeInsets.only(
                                    left: MediaQuery.of(context)
                                        .size
                                        .height *
                                        0.030),
                                height: SizeConfig.blockSizeVertical * 07,
                                child: TextFormField(
                                  autofocus: false,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(30),
                                    FilteringTextInputFormatter.allow(
                                        RegExp('[a-zA-Z0-9]')),
                                  ],
                                  controller: RemarksTextController,
                                  decoration: new InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "Enter Remarks",
                                    hintStyle: style17DDHintVal,
                                  ),
                                  style: style17DDSELVal,
                                ),
                              ),
                            ]),
                      ),
                      Container(
                        margin: EdgeInsets.only(
                            bottom: MediaQuery.of(context).size.height *
                                0.005,
                            top: MediaQuery.of(context).size.height *
                                0.002),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                          color: Colors.blue[100],
                        ),
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.only(
                            left: MediaQuery.of(context).size.height *
                                0.030),
                        height: SizeConfig.blockSizeVertical * 07,
                        // color: Colors.grey[200],
                        child: Text('Upload Passbook :',
                            style: style18title),
                      ),


                      Container(

                        margin: EdgeInsets.only(
                            top: 0,
                            bottom: 0,
                            left: MediaQuery.of(context).size.height *
                                0.007),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                                mainAxisAlignment:
                                MainAxisAlignment.start,
                                crossAxisAlignment:
                                CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    margin: EdgeInsets.symmetric(
                                        vertical: MediaQuery.of(context)
                                            .size
                                            .height *
                                            0.010,
                                        horizontal: MediaQuery.of(context)
                                            .size
                                            .height *
                                            0.022),
                                    decoration: BoxDecoration(
                                      borderRadius:
                                      BorderRadius.circular(MediaQuery.of(context).size.height * 0.012),
                                      color: Colors.grey[200],
                                    ),
                                    alignment: Alignment.center,
                                    padding:
                                    const EdgeInsets.only(left: 0.0),
                                    height:
                                    SizeConfig.blockSizeVertical * 11,
                                    // child: FlatButton(
                                    //   color: Colors.white,
                                    //   onPressed: () => {
                                    //     getImageFromGallery(),
                                    //   },
                                    //   child: Image.asset(
                                    //       'assets/upload_icon_new.png'),
                                    // ),
                                      child :TextButton(
                                        onPressed: () {
                                          getImageFromGallery();
                                        },
                                        style: TextButton.styleFrom(
                                          backgroundColor: Colors.white, // Same as FlatButton color
                                          // padding: EdgeInsets.zero, // Optional: to match image size exactly
                                        ),
                                        child: Image.asset('assets/upload_icon_new.png'),
                                      ),
                                  ),
                                  Visibility(
                                    visible: GalleryphotoBase64 == null
                                        ? true
                                        : false,
                                    child: Text('Choose File',
                                        textAlign: TextAlign.start,
                                        style: style18upload),
                                  ),
                                  Visibility(
                                    visible: GalleryphotoBase64 == null
                                        ? false
                                        : true,
                                    child: Text('File Chosen  ',
                                        textAlign: TextAlign.start,
                                        style: style18upload),
                                  ),
                                  Visibility(
                                    visible: GalleryphotoBase64 == null
                                        ? false
                                        : true,
                                    child: ClipOval(
                                      child: Container(
                                        padding: EdgeInsets.all(
                                            MediaQuery.of(context)
                                                .size
                                                .height *
                                                0.003),
                                        color: Colors.green,
                                        child: Icon(Icons.check,
                                            color: Colors.white,
                                            size: MediaQuery.of(context)
                                                .size
                                                .height *
                                                0.022),
                                      ),
                                    ),
                                  ),
                                ]),
                          ],
                        ),
                      ),







                      Container(

                          margin: EdgeInsets.symmetric(
                              vertical: MediaQuery.of(context).size.height * 0.030,
                              horizontal: MediaQuery.of(context).size.height * 0.0),
                          alignment: Alignment.center,
                          padding: const EdgeInsets.only(left: 0.0),
                          child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: <Widget>[
                                Container(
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
                                            Colors.green,
                                            Colors.green
                                          ])),
                                  alignment: Alignment.center,
                                  padding: const EdgeInsets.only(left: 0.0),
                                  // height:
                                  // MediaQuery.of(context).size.height * 0.070,
                                  // child: FlatButton(
                                  //   onPressed: () async {
                                  //     validateentriesatsubmit();
                                  //   },
                                  //   child: Text("SUBMIT",
                                  //       textAlign: TextAlign.center,
                                  //       style: TextStyle(
                                  //           color: Colors.white,
                                  //           fontSize: MediaQuery.of(context).size.height * 0.026)
                                  //   ),
                                  // ),
                                  child: TextButton(
                                    onPressed: () async {
                                      validateentriesatsubmit();
                                    },
                                    child: Text("SUBMIT",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                      color: Colors.white,
                                      fontSize: MediaQuery.of(context).size.height * 0.026)
                                    ),
                                  ),
                                ),
                                Container(
                                  /* margin: EdgeInsets.symmetric(
                        vertical: 30,
                        horizontal: MediaQuery.of(context).size.height * 0.132),*/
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
                                            Colors.grey,
                                            Colors.grey
                                          ])),
                                  alignment: Alignment.center,
                                  padding: EdgeInsets.only(left: 0.0),
                                  // child: FlatButton(
                                  //   onPressed: () async {
                                  //     setState(() {
                                  //       AccountHolderselectedvalue = null;
                                  //       AccountHolderNameselectedvalue = null;
                                  //       FatherOrHusbandTextController.clear();
                                  //       AccountNoTextController.clear();
                                  //       ReEnterAccountTextController.clear();
                                  //       BankNameselectedvalue = null;
                                  //       BranchNameselectedvalue = null;
                                  //       IFSCCodeselectedvalue = null;
                                  //       RemarksTextController.clear();
                                  //       AaasaraacupdateIFSCdetailsMain.clear();
                                  //       AaasaraacupdateBranchdetailsMain.clear();
                                  //       IFSCCodeController.clear();
                                  //       GalleryphotoBase64 = "";
                                  //       GalleryphotoBase64 = null;
                                  //       // print(GalleryphotoBase64);
                                  //     });
                                  //   },
                                  //   child: Text("RESET",
                                  //       textAlign: TextAlign.center,
                                  //       style: TextStyle(
                                  //           color: Colors.white,
                                  //           fontSize: MediaQuery.of(context).size.height * 0.026)),
                                  // ),
                                  child: TextButton(
    child: Text("RESET",
          textAlign: TextAlign.center,
          style: TextStyle(
              color: Colors.white,
              fontSize: MediaQuery.of(context).size.height * 0.026)),
                                    onPressed: () async {
                                      setState(() {
                                        AccountHolderselectedvalue = null;
                                        AccountHolderNameselectedvalue = null;
                                        FatherOrHusbandTextController.clear();
                                        AccountNoTextController.clear();
                                        ReEnterAccountTextController.clear();
                                        BankNameselectedvalue = null;
                                        BranchNameselectedvalue = null;
                                        IFSCCodeselectedvalue = null;
                                        RemarksTextController.clear();
                                        AaasaraacupdateIFSCdetailsMain.clear();
                                        AaasaraacupdateBranchdetailsMain.clear();
                                        IFSCCodeController.clear();
                                        GalleryphotoBase64 = "";
                                        GalleryphotoBase64 = null;
                                        // print(GalleryphotoBase64);
                                      });
                                    },
                                  ),
                                ),
                              ])),








                    ])),
          ),







        ]),
      ),
      /*   ),
      ),*/
    );
  }

  void DoAPICall() {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        String s1 = _selectcardtypevaluesend ?? '';

        if (_selectcardtypevaluesend == null) {
          Fluttertoast.showToast(
              msg: "Please Select any one Option",
              toastLength: Toast.LENGTH_SHORT);
        } else if (CardNumberEditTextController.text == "") {
          Fluttertoast.showToast(
              msg: "Card Number Can't be Empty ",
              toastLength: Toast.LENGTH_SHORT);
        } else if (CardNumberEditTextController.text.length >= 16) {
          Fluttertoast.showToast(
              msg: "Card Number Length Can't be more than 15  ",
              toastLength: Toast.LENGTH_SHORT);
        } else {
          progressDialog?.showMaterial(
              title: "Loading Data", message: "Please wait");

          if (_selectcardtypevaluesend != null &&
              _selectcardtypevaluesend == "UHID" &&
              CardNumberEditTextController.text != null) {
            dynamic user = await apiService.getAasaraACUpdateUHIDDetails(
                CardNumberEditTextController.text);

            try {
              if (user.getaasaraacupdatedetaildisplaylist.isEmpty) {
                setState(() {
                  AasaraAcUpdateDetailsDisplayListMain =
                      user.getaasaraacupdatedetaildisplaylist;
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
              AasaraAcUpdateDetailsDisplayListMain =
                  user.getaasaraacupdatedetaildisplaylist;
            });
            progressDialog?.dismiss();
          } else if (_selectcardtypevaluesend != null &&
              _selectcardtypevaluesend == "Case No" &&
              CardNumberEditTextController.text != null) {
            var user = await apiService.getAasaraACUpdateByCaseIdDetails(
                CardNumberEditTextController.text);

            try {
              if (user.getaasaraacupdatedetaildisplaylist.isEmpty) {
                setState(() {
                  AasaraAcUpdateDetailsDisplayListMain =
                      user.getaasaraacupdatedetaildisplaylist;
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
              AasaraAcUpdateDetailsDisplayListMain =
                  user.getaasaraacupdatedetaildisplaylist;
            });
            progressDialog?.dismiss();
          } else if (_selectcardtypevaluesend != null &&
              _selectcardtypevaluesend == "Card No" &&
              CardNumberEditTextController.text != null) {
            var user = await apiService.getAasaraACUpdateByCardNoDetails(
                CardNumberEditTextController.text);

            try {
              if (user.getaasaraacupdatedetaildisplaylist.isEmpty) {
                setState(() {
                  AasaraAcUpdateDetailsDisplayListMain =
                      user.getaasaraacupdatedetaildisplaylist;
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
              AasaraAcUpdateDetailsDisplayListMain =
                  user.getaasaraacupdatedetaildisplaylist;
            });
            progressDialog?.dismiss();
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




















  void DoAPICallForFamilyACHolderName(String CaseId) {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        if (CaseId == null || CaseId == "") {
          Fluttertoast.showToast(msg: "No Holder Names for this Case No", toastLength: Toast.LENGTH_SHORT);
        }

        else if (AccountHolderselectedvalue == "Self") {
          // Fluttertoast.showToast(msg: "No Holder Names for this Card No", toastLength: Toast.LENGTH_SHORT);
        }

        else {
          progressDialog?.showMaterial(
              title: "Loading A/C Holders", message: "Please wait");

          dynamic user = await apiService.getAasaraACUpdateGetFamilyDetails(CaseId);

          try {
            if (user.getaasaraAcGetFamilyupdatedetaillist.isEmpty) {
              setState(() {
                AaasaraacupdateFamilyHolderdetailsMain = user.getaasaraAcGetFamilyupdatedetaillist;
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
            AaasaraacupdateFamilyHolderdetailsMain = user.getaasaraAcGetFamilyupdatedetaillist;
          });
          progressDialog?.dismiss();
        }
      } else {
        progressDialog?.dismiss();
        // No-Internet Case
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }









  void GetACUpdateBankNameList() async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.getAasaraACUpdateGetBankDetails();
        if(user != null){
          try {
            if (user.getaasaraAcGetBankdetaillist.isEmpty) {
              setState(() {
                AaasaraacupdateBankdetailsMain = user.getaasaraAcGetBankdetaillist;
              });
              final snackBar = SnackBar(content: Text(" Data Found"));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          } catch (_) {
            excep = user;
            String errormessage = excep.message ?? '';
            if (errormessage.isNotEmpty) {
              final snackBar = SnackBar(content: Text(errormessage));
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          }
          setState(() {
            AaasaraacupdateBankdetailsMain = user.getaasaraAcGetBankdetaillist;
          });
        }
        else{
          Fluttertoast.showToast(msg: "No Bank Details Found", toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }




  void GetACUpdateBranchNameList(String BankNameselectedvalue) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.getAasaraACUpdateGetBranchDetails(BankNameselectedvalue);
        if(user != null){
          try {
            if (user.getaasaraAcGetBranchdetaillist.isEmpty) {
              setState(() {
                AaasaraacupdateBranchdetailsMain = user.getaasaraAcGetBranchdetaillist;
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
            AaasaraacupdateBranchdetailsMain = user.getaasaraAcGetBranchdetaillist;
          });
          progressDialog?.dismiss();
        }
        else{
          progressDialog?.dismiss();
          Fluttertoast.showToast(msg: "No Branch Details Found", toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        progressDialog?.dismiss();
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }




  void bankbranchifschindathago( ) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {


        if (searchEditTextController.text == null || searchEditTextController.text == "") {
          Fluttertoast.showToast(msg: 'Please Enter IFSC Code', toastLength: Toast.LENGTH_SHORT);
        }
        else {


          progressDialog?.showMaterial(title: "Loading Bank and Branch", message: "Please wait");

          var user = await apiService.getbankbranchDetailsfromifsc(searchEditTextController.text);
          if(user != null){
            try {
              if (user.getbankbranchfromifsclist.isEmpty) {
                setState(() {
                  bankbranchfromifcMain = user.getbankbranchfromifsclist;
                  for (int i = 0; i < bankbranchfromifcMain.length; i++) {
                    bankbranchfromifc = bankbranchfromifcMain[0];
                    IFSCBankController.text = bankbranchfromifc.bankName ?? '';
                    IFSCBranchController.text = bankbranchfromifc.branchName ?? '';

                    BankNameselectedvalue = bankbranchfromifc.bankName ?? '';
                    BranchNameselectedvalue = bankbranchfromifc.branchName ?? '';
                    IFSCCodeselectedvalue = searchEditTextController.text;
                  }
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
              bankbranchfromifcMain = user.getbankbranchfromifsclist;
              for (int i = 0; i < bankbranchfromifcMain.length; i++) {
                bankbranchfromifc = bankbranchfromifcMain[0];
                IFSCBankController.text = bankbranchfromifc.bankName ?? '';
                IFSCBranchController.text = bankbranchfromifc.branchName ?? '';

                BankNameselectedvalue = bankbranchfromifc.bankName ?? '';
                BranchNameselectedvalue = bankbranchfromifc.branchName ?? '';
                IFSCCodeselectedvalue = searchEditTextController.text;
              }
            });
            progressDialog?.dismiss();
          }
          else{
            progressDialog?.dismiss();
            Fluttertoast.showToast(msg: "No Branch Details Found", toastLength: Toast.LENGTH_SHORT);
          }



        }

















      } else {

        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }









  void GetACUpdateIFSCNameList(String BranchNameselectedvalue) async {
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        var user = await apiService.getAasaraACUpdateGetIFSCDetails(BankNameselectedvalue ?? '', BranchNameselectedvalue );
        if(user != null){
          try {
            if (user.getaasaraAcGetIFSCdetaillist.isEmpty) {
              setState(() {
                AaasaraacupdateIFSCdetailsMain = user.getaasaraAcGetIFSCdetaillist;
                IFSCCodeController.text= AaasaraacupdateIFSCdetailsMain[0].ifscCode ?? '';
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
            AaasaraacupdateIFSCdetailsMain = user.getaasaraAcGetIFSCdetaillist;
            IFSCCodeController.text= AaasaraacupdateIFSCdetailsMain[0].ifscCode ?? '';

          });
          progressDialog?.dismiss();
        }
        else{
          progressDialog?.dismiss();
          Fluttertoast.showToast(msg: "No IFSC Details Found", toastLength: Toast.LENGTH_SHORT);
        }
      } else {
        progressDialog?.dismiss();
        final snackBar = SnackBar(content: Text("No Internet Connectivity"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }













  void validateentriesatsubmit() {

    randomvalforpassFileName = getRandomString(5);
    AasaraPassbookFileName = "Aasara" + (AasaraAcUpdateDetailsDisplayListforEdit.caseId ?? "")  + randomvalforpassFileName! + ".jpg" ;

    connectivityservice.checkconnectivity().then((intenet) {
      if (intenet != null && intenet) {
        if (AccountHolderselectedvalue == null) {
          Fluttertoast.showToast(msg: 'Please select A/C Holder type', toastLength: Toast.LENGTH_LONG);
        }
        else if (AccountHolderselectedvalue == "Family Member" && AccountHolderNameselectedvalue == null ) {
          Fluttertoast.showToast(msg: "Please Select A/C Holder Name", toastLength: Toast.LENGTH_SHORT);
        }
        else if (FatherOrHusbandTextController.text == "") {
          Fluttertoast.showToast(msg: "Please Enter Father/Husband Name", toastLength: Toast.LENGTH_SHORT);
        }
        else if (AccountNoTextController.text == "") {
          Fluttertoast.showToast(msg: "Please Enter Account Number", toastLength: Toast.LENGTH_SHORT);
        }

        else if (AccountNoTextController.text.length <= 3) {
          Fluttertoast.showToast(msg: "Please Enter Valid Account Number", toastLength: Toast.LENGTH_SHORT);
        }
        else if (ReEnterAccountTextController.text == "") {
          Fluttertoast.showToast(msg: "Please Re-Enter Account Number", toastLength: Toast.LENGTH_SHORT);
        }

        else  if(AccountNoTextController.text!=ReEnterAccountTextController.text){
          Fluttertoast.showToast(msg: "Please Re-Enter Same Account Number", toastLength: Toast.LENGTH_SHORT);
        }

        else  if(BankNameselectedvalue == null){
          Fluttertoast.showToast(msg: "Please Select Bank Name", toastLength: Toast.LENGTH_SHORT);
        }

        else  if(BranchNameselectedvalue == null){
          Fluttertoast.showToast(msg: "Please Select Branch Name", toastLength: Toast.LENGTH_SHORT);
        }

        /*   else  if(IFSCCodeselectedvalue == null){
          Fluttertoast.showToast(msg: "Please Select IFSC Code", toastLength: Toast.LENGTH_SHORT);
        }*/


        else if (RemarksTextController.text == "") {
          Fluttertoast.showToast(msg: "Please Enter Remarks", toastLength: Toast.LENGTH_SHORT);
        }

        else if ( GalleryphotoBase64 == null ) {
          Fluttertoast.showToast(msg: 'Please Upload Passbook Attachment', toastLength: Toast.LENGTH_LONG);
        }
        else {
          // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
          connectivityservice.checkconnectivity().then((intenet) async {
            if (intenet != null && intenet) {
              progressDialog?.showMaterial(title: "Submitting Data", message: "Please wait");

              final AasaraAcCaptureSubmitResponseList user = await apiService.submitforAasaraACUpdate(
                   AasaraAcUpdateDetailsDisplayListforEdit.caseId  ?? "Case No",
                  AccountHoldersendvalue ?? '', AccountHolderNamesendvalue ?? '', FatherOrHusbandTextController.text,
                  AccountNoTextController.text,
                  BankNameselectedvalue ?? '', BranchNameselectedvalue ?? '', IFSCCodeselectedvalue ?? '',
                  RemarksTextController.text,
                  // AasaraAcUpdateDetailsDisplayListforEdit.cardNo != null ? AasaraAcUpdateDetailsDisplayListforEdit.cardNo : "Card No",
                  AasaraAcUpdateDetailsDisplayListforEdit.cardNo ?? "Card No",
                  AasaraPassbookFileName ?? '', GalleryphotoBase64 ?? ''

              );

              if (user.message != null) {
                progressDialog?.dismiss();

                /*    
                 final snackBar = SnackBar(content: Text(user.message));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
                */

                final snackBar = SnackBar(
                  duration: const Duration(minutes: 5),
                  behavior: SnackBarBehavior.floating,
                  content: Text(user.message ?? '',  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.normal,
                    fontSize:   MediaQuery.of(context).size.height * 0.024,
                  ),),
                  action: SnackBarAction(
                    label:"OK",
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                        builder: (BuildContext context) => NavigationHomeScreen("AasaraAC"),), (Route route) => false,);
                    },
                  ),
                );

                ScaffoldMessenger.of(context).showSnackBar(snackBar);

              } else if (user.status != null) {
                progressDialog?.dismiss();

                final snackBar = SnackBar(
                  duration: const Duration(minutes: 5),
                  behavior: SnackBarBehavior.floating,
                  content: Text(user.status ?? '',  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.normal,
                    fontSize:   MediaQuery.of(context).size.height * 0.024,
                  ),),
                  action: SnackBarAction(
                    label:"OK",
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                        builder: (BuildContext context) => NavigationHomeScreen("AasaraAC"),), (Route route) => false,);
                    },
                  ),
                );

                ScaffoldMessenger.of(context).showSnackBar(snackBar);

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
