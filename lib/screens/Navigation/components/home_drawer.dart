import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:ysr_mithra/Providers/notifiers.dart';
import 'package:ysr_mithra/app_theme_usedin_homedrawer.dart';
import 'package:ysr_mithra/models/logout_response.dart';
import 'package:ysr_mithra/screens/Login/login_screen.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';
import 'package:ysr_mithra/utils/user_secure_storage.dart';

/*
=========> Contains 1. HomeDrawer
                    2. DrawerIndex(ENUM)
                    3. DrawerList

*/

class HomeDrawer extends StatefulWidget {
  final AnimationController? iconAnimationController;
  final DrawerIndex? screenIndex;
  final Function(DrawerIndex)? callBackIndex;

  HomeDrawer(
      {Key? key,
      this.screenIndex,
      this.iconAnimationController,
      this.callBackIndex})
      : super(key: key);

  @override
  _HomeDrawerState createState() => _HomeDrawerState();
}

class _HomeDrawerState extends State<HomeDrawer> {
  List<DrawerList> drawerList = [];
  String userRoleValue = "";
  ProgressDialog? progressDialog;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  ConnectivityService connectivityservice = ConnectivityService();
  APIService apiService = new APIService();
  CustomAlert customalert = new CustomAlert();
  String navproviderval = "";

  @override
  void initState() {
    getSharedPrefs();
    super.initState();
  }

  Future getSharedPrefs() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final userrolevalue = await UserSecureStorage.getUserRole() ?? '';
    setState(() {
      userRoleValue = userrolevalue;
      // userRoleValue = prefs.getString('userRole_type') ?? '';
    });
  }

  void setdDrawerListArray(String providergotval) {
    setState(() {
/*
      if (providergotval == "nothing" ){

        drawerList = <DrawerList>[
          DrawerList(
            index: DrawerIndex.HOME,
            labelName: 'Home',
            icon: Icon(Icons.home),
          ),
          DrawerList(
            index: DrawerIndex.Hospitals,
            labelName: 'Hospitals',
            icon: Icon(Icons.local_hospital),
          ),
          DrawerList(
            index: DrawerIndex.CardSearch,
            labelName: 'Card Search',
            isAssetsImage: true,
            imageName: 'assets/card_search.png',
          ),
          DrawerList(
            index: DrawerIndex.CaseSearch,
            labelName: 'Case Search',
            isAssetsImage: true,
            imageName: 'assets/case_search.png',
          ),
        ];

      }


      else

        */

      if (userRoleValue.contains("CD9") &&
          userRoleValue.contains("CD10") &&
          userRoleValue.contains("CD11")) {
        drawerList = <DrawerList>[
          DrawerList(
            index: DrawerIndex.HOME,
            labelName: 'Home',
            icon: Icon(Icons.home),
          ),
          /* DrawerList(
            index: DrawerIndex.ChatSupport,
            labelName: 'Chat Support',
            icon: Icon(Icons.chat),
          ),*/
          DrawerList(
            index: DrawerIndex.MedicoPatientVisit,
            labelName: 'Attachment worklist',
            isAssetsImage: true,
            imageName: 'assets/bedpatient.png',
          ),
          DrawerList(
            index: DrawerIndex.Quality_Assessment,
            labelName: 'Quality Assessment',
            icon: Icon(Icons.assessment_outlined),
          ),
          DrawerList(
            index: DrawerIndex.Hospitals,
            labelName: 'Hospitals',
            icon: Icon(Icons.local_hospital),
          ),
          DrawerList(
            index: DrawerIndex.CardSearch,
            labelName: 'Card Search',
            isAssetsImage: true,
            imageName: 'assets/card_search.png',
          ),
          DrawerList(
            index: DrawerIndex.CaseSearch,
            labelName: 'Case Search',
            isAssetsImage: true,
            imageName: 'assets/case_search.png',
          ),
          DrawerList(
            index: DrawerIndex.NWH_Referral,
            labelName: 'PHC NWH Referral',
            isAssetsImage: true,
            imageName: 'assets/refferral.png',
          ),
          DrawerList(
            index: DrawerIndex.Nam_Bedpatientvisit,
            labelName: 'Update On Bed Pt Data',
            isAssetsImage: true,
            imageName: 'assets/bedpatient.png',
          ),
          DrawerList(
            index: DrawerIndex.DischargedPatients,
            labelName: 'Discharged Patients',
            isAssetsImage: true,
            imageName: 'assets/dischargepatienticon.jpg',
          ),
          DrawerList(
            index: DrawerIndex.AasaraPatientBank,
            labelName: 'Patient A/C Update',
            isAssetsImage: true,
            imageName: 'assets/patientbank.png',
          ),
          /* DrawerList(
            index: DrawerIndex.ProcedureSearch,
            labelName: 'Procedure Search',
            isAssetsImage: true,
            imageName: 'assets/procedursearch.png',
          ),*/
          DrawerList(
            index: DrawerIndex.PatientDischargeFeedback,
            labelName: 'Discharge Feedback',
            isAssetsImage: true,
            imageName: 'assets/dischargepatient.png',
          ),

          /*DrawerList(
      index: DrawerIndex.PatientDischargeFeedbackSAM,
      labelName: 'Discharge Feedback',
      isAssetsImage: true,
      imageName: 'assets/dischargepatient.png',
      ),*/

          /*DrawerList(
            index: DrawerIndex.ProcedureSearch,
            labelName: 'Procedure Search',
            isAssetsImage: true,
            imageName: 'assets/procedursearch.png',
          ),*/
        ];
      } else if (userRoleValue.contains("CD9") &&
          userRoleValue.contains("CD10")) {
        drawerList = <DrawerList>[
          DrawerList(
            index: DrawerIndex.HOME,
            labelName: 'Home',
            icon: Icon(Icons.home),
          ),
          /* DrawerList(
            index: DrawerIndex.ChatSupport,
            labelName: 'Chat Support',
            icon: Icon(Icons.chat),
          ),*/
          DrawerList(
            index: DrawerIndex.MedicoPatientVisit,
            labelName: 'Attachment worklist',
            isAssetsImage: true,
            imageName: 'assets/bedpatient.png',
          ),
          DrawerList(
            index: DrawerIndex.Quality_Assessment,
            labelName: 'Quality Assessment',
            icon: Icon(Icons.assessment_outlined),
          ),
          DrawerList(
            index: DrawerIndex.Hospitals,
            labelName: 'Hospitals',
            icon: Icon(Icons.local_hospital),
          ),
          DrawerList(
            index: DrawerIndex.CardSearch,
            labelName: 'Card Search',
            isAssetsImage: true,
            imageName: 'assets/card_search.png',
          ),
          DrawerList(
            index: DrawerIndex.CaseSearch,
            labelName: 'Case Search',
            isAssetsImage: true,
            imageName: 'assets/case_search.png',
          ),
          DrawerList(
            index: DrawerIndex.NWH_Referral,
            labelName: 'NWH Referral',
            // labelName: 'Sachivalayam NWH Referral',
            isAssetsImage: true,
            imageName: 'assets/refferral.png',
          ),
          DrawerList(
            index: DrawerIndex.Nam_Bedpatientvisit,
            labelName: 'Update On Bed Pt Data',
            isAssetsImage: true,
            imageName: 'assets/bedpatient.png',
          ),
          DrawerList(
            index: DrawerIndex.DischargedPatients,
            labelName: 'Discharged Patients',
            isAssetsImage: true,
            imageName: 'assets/dischargepatienticon.jpg',
          ),
          DrawerList(
            index: DrawerIndex.AasaraPatientBank,
            labelName: 'Patient A/C Update',
            isAssetsImage: true,
            imageName: 'assets/patientbank.png',
          ),
          DrawerList(
            index: DrawerIndex.PatientDischargeFeedback,
            labelName: 'Discharge Feedback',
            isAssetsImage: true,
            imageName: 'assets/dischargepatient.png',
          ),
          /* DrawerList(
            index: DrawerIndex.ProcedureSearch,
            labelName: 'Procedure Search',
            isAssetsImage: true,
            imageName: 'assets/procedursearch.png',
          ),*/

          /* DrawerList(
            index: DrawerIndex.PatientDischargeFeedbackSAM,
            labelName: 'Discharge Feedback',
            isAssetsImage: true,
            imageName: 'assets/dischargepatient.png',
          ),*/
        ];
      } else if (userRoleValue.contains("CD9") &&
          userRoleValue.contains("CD11")) {
        drawerList = <DrawerList>[
          DrawerList(
            index: DrawerIndex.HOME,
            labelName: 'Home',
            icon: Icon(Icons.home),
          ),
          /*  DrawerList(
            index: DrawerIndex.ChatSupport,
            labelName: 'Chat Support',
            icon: Icon(Icons.chat),
          ),*/
          DrawerList(
            index: DrawerIndex.MedicoPatientVisit,
            labelName: 'Attachment worklist',
            isAssetsImage: true,
            imageName: 'assets/bedpatient.png',
          ),
          DrawerList(
            index: DrawerIndex.Quality_Assessment,
            labelName: 'Quality Assessment',
            icon: Icon(Icons.assessment_outlined),
          ),
          DrawerList(
            index: DrawerIndex.Hospitals,
            labelName: 'Hospitals',
            icon: Icon(Icons.local_hospital),
          ),
          DrawerList(
            index: DrawerIndex.CardSearch,
            labelName: 'Card Search',
            isAssetsImage: true,
            imageName: 'assets/card_search.png',
          ),
          DrawerList(
            index: DrawerIndex.CaseSearch,
            labelName: 'Case Search',
            isAssetsImage: true,
            imageName: 'assets/case_search.png',
          ),
          DrawerList(
            index: DrawerIndex.NWH_Referral,
            labelName: 'PHC NWH Referral',
            isAssetsImage: true,
            imageName: 'assets/refferral.png',
          ),
          DrawerList(
            index: DrawerIndex.AasaraPatientBank,
            labelName: 'Patient A/C Update',
            isAssetsImage: true,
            imageName: 'assets/patientbank.png',
          ),
          DrawerList(
            index: DrawerIndex.Nam_Bedpatientvisit,
            labelName: 'NAM Bed Patient',
            isAssetsImage: true,
            imageName: 'assets/bedpatient.png',
          ),
          /* DrawerList(
            index: DrawerIndex.ProcedureSearch,
            labelName: 'Procedure Search',
            isAssetsImage: true,
            imageName: 'assets/procedursearch.png',
          ),*/
        ];
      } else if (userRoleValue.contains("CD10") &&
          userRoleValue.contains("CD11")) {
        drawerList = <DrawerList>[
          DrawerList(
            index: DrawerIndex.HOME,
            labelName: 'Home',
            icon: Icon(Icons.home),
          ),
          /*DrawerList(
            index: DrawerIndex.ChatSupport,
            labelName: 'Chat Support',
            icon: Icon(Icons.chat),
          ),*/
          DrawerList(
            index: DrawerIndex.Quality_Assessment,
            labelName: 'Quality Assessment',
            icon: Icon(Icons.assessment_outlined),
          ),
          DrawerList(
            index: DrawerIndex.Hospitals,
            labelName: 'Hospitals',
            icon: Icon(Icons.local_hospital),
          ),
          DrawerList(
            index: DrawerIndex.CardSearch,
            labelName: 'Card Search',
            isAssetsImage: true,
            imageName: 'assets/card_search.png',
          ),
          DrawerList(
            index: DrawerIndex.CaseSearch,
            labelName: 'Case Search',
            isAssetsImage: true,
            imageName: 'assets/case_search.png',
          ),
          DrawerList(
            index: DrawerIndex.NWH_Referral,
            labelName: 'PHC NWH Referral',
            isAssetsImage: true,
            imageName: 'assets/refferral.png',
          ),
          DrawerList(
            index: DrawerIndex.Nam_Bedpatientvisit,
            labelName: 'Update On Bed Pt Data',
            isAssetsImage: true,
            imageName: 'assets/bedpatient.png',
          ),
          DrawerList(
            index: DrawerIndex.DischargedPatients,
            labelName: 'Discharged Patients',
            isAssetsImage: true,
            imageName: 'assets/dischargepatienticon.jpg',
          ),

          /* DrawerList(
            index: DrawerIndex.AasaraPatientBank,
            labelName: 'Patient A/C Update',
            isAssetsImage: true,
            imageName: 'assets/patientbank.png',
          ),*/

          /* DrawerList(
            index: DrawerIndex.ProcedureSearch,
            labelName: 'Procedure Search',
            isAssetsImage: true,
            imageName: 'assets/procedursearch.png',
          ),*/

          DrawerList(
            index: DrawerIndex.PatientDischargeFeedback,
            labelName: 'Discharge Feedback',
            isAssetsImage: true,
            imageName: 'assets/dischargepatient.png',
          ),

          /*  DrawerList(
            index: DrawerIndex.PatientDischargeFeedbackSAM,
            labelName: 'Discharge Feedback',
            isAssetsImage: true,
            imageName: 'assets/dischargepatient.png',
          ),*/

          /* DrawerList(
            index: DrawerIndex.ProcedureSearch,
            labelName: 'Procedure Search',
            isAssetsImage: true,
            imageName: 'assets/procedursearch.png',
          ),*/
        ];
      } else if (userRoleValue.contains("CD9")) {
        drawerList = <DrawerList>[
          DrawerList(
            index: DrawerIndex.HOME,
            labelName: 'Home',
            icon: Icon(Icons.home),
          ),
          /* DrawerList(
            index: DrawerIndex.ChatSupport,
            labelName: 'Chat Support',
            icon: Icon(Icons.chat),
          ),*/

          /* DrawerList(
            index: DrawerIndex.CaseSearch,
            labelName: 'Case Search',
            isAssetsImage: true,
            imageName: 'assets/case_search.png',
          ),*/

          DrawerList(
            index: DrawerIndex.MedicoPatientVisit,
            labelName: 'Attachment worklist',
            isAssetsImage: true,
            imageName: 'assets/bedpatient.png',
          ),
          /* DrawerList(
            index: DrawerIndex.ProcedureSearch,
            labelName: 'Procedure Search',
            isAssetsImage: true,
            imageName: 'assets/procedursearch.png',
          ),*/
        ];
      } else if (userRoleValue.contains("CD10")) {
        drawerList = <DrawerList>[
          DrawerList(
            index: DrawerIndex.HOME,
            labelName: 'Home',
            icon: Icon(Icons.home),
          ),
          /* DrawerList(
            index: DrawerIndex.ChatSupport,
            labelName: 'Chat Support',
            icon: Icon(Icons.chat),
          ),*/
          DrawerList(
            index: DrawerIndex.Quality_Assessment,
            labelName: 'Quality Assessment',
            icon: Icon(Icons.assessment_outlined),
          ),
          DrawerList(
            index: DrawerIndex.Hospitals,
            labelName: 'Hospitals',
            icon: Icon(Icons.local_hospital),
          ),
          DrawerList(
            index: DrawerIndex.CardSearch,
            labelName: 'Card Search',
            isAssetsImage: true,
            imageName: 'assets/card_search.png',
          ),
          DrawerList(
            index: DrawerIndex.CaseSearch,
            labelName: 'Case Search',
            isAssetsImage: true,
            imageName: 'assets/case_search.png',
          ),
          DrawerList(
            index: DrawerIndex.NWH_Referral,
            labelName: 'NWH Referral',
            // labelName: 'Sachivalayam NWH Referral',
            isAssetsImage: true,
            imageName: 'assets/refferral.png',
          ),
          DrawerList(
            index: DrawerIndex.Nam_Bedpatientvisit,
            labelName: 'Update On Bed Pt Data',
            isAssetsImage: true,
            imageName: 'assets/bedpatient.png',
          ),
          DrawerList(
            index: DrawerIndex.DischargedPatients,
            labelName: 'Discharged Patients',
            isAssetsImage: true,
            imageName: 'assets/dischargepatienticon.jpg',
          ),

          /* DrawerList(
            index: DrawerIndex.AasaraPatientBank,
            labelName: 'Patient A/C Update',
            isAssetsImage: true,
            imageName: 'assets/patientbank.png',
          ),*/

          DrawerList(
            index: DrawerIndex.PatientDischargeFeedback,
            labelName: 'Discharge Feedback',
            isAssetsImage: true,
            imageName: 'assets/dischargepatient.png',
          ),
          /* DrawerList(
            index: DrawerIndex.ProcedureSearch,
            labelName: 'Procedure Search',
            isAssetsImage: true,
            imageName: 'assets/procedursearch.png',
          ),*/

          /* DrawerList(
            index: DrawerIndex.PatientDischargeFeedbackSAM,
            labelName: 'Discharge Feedback',
            isAssetsImage: true,
            imageName: 'assets/dischargepatient.png',
          ),*/
        ];
      } else if (userRoleValue.contains("CD11")) {
        drawerList = <DrawerList>[
          DrawerList(
            index: DrawerIndex.HOME,
            labelName: 'Home',
            icon: Icon(Icons.home),
          ),
          /*DrawerList(
            index: DrawerIndex.ChatSupport,
            labelName: 'Chat Support',
            icon: Icon(Icons.chat),
          ),*/

          /*  DrawerList(
            index: DrawerIndex.Quality_Assessment,
            labelName: 'Quality Assessment',
            icon: Icon(Icons.assessment_outlined),
          ),*/

          DrawerList(
            index: DrawerIndex.Hospitals,
            labelName: 'Hospitals',
            icon: Icon(Icons.local_hospital),
          ),
          DrawerList(
            index: DrawerIndex.CardSearch,
            labelName: 'Card Search',
            isAssetsImage: true,
            imageName: 'assets/card_search.png',
          ),
          DrawerList(
            index: DrawerIndex.CaseSearch,
            labelName: 'Case Search',
            isAssetsImage: true,
            imageName: 'assets/case_search.png',
          ),
          DrawerList(
            index: DrawerIndex.NWH_Referral,
            labelName: 'PHC NWH Referral',
            isAssetsImage: true,
            imageName: 'assets/refferral.png',
          ),
          /*DrawerList(
            index: DrawerIndex.ProcedureSearch,
            labelName: 'Procedure Search',
            isAssetsImage: true,
            imageName: 'assets/procedursearch.png',
          ),*/

          /* DrawerList(
            index: DrawerIndex.AasaraPatientBank,
            labelName: 'Patient A/C Update',
            isAssetsImage: true,
            imageName: 'assets/patientbank.png',
          ),
          DrawerList(
            index: DrawerIndex.Nam_Bedpatientvisit,
            labelName: 'NAM Bed Patient',
            isAssetsImage: true,
            imageName: 'assets/bedpatient.png',
          ),*/
        ];
      } else if (userRoleValue.contains("CD196")) {
        drawerList = <DrawerList>[
          DrawerList(
            index: DrawerIndex.HOME,
            labelName: 'Home',
            icon: Icon(Icons.home),
          ),
          /*DrawerList(
            index: DrawerIndex.ChatSupport,
            labelName: 'Chat Support',
            icon: Icon(Icons.chat),
          ),*/
          DrawerList(
            index: DrawerIndex.Hospitals,
            labelName: 'Hospitals',
            icon: Icon(Icons.local_hospital),
          ),
          DrawerList(
            index: DrawerIndex.CardSearch,
            labelName: 'Card Search',
            isAssetsImage: true,
            imageName: 'assets/card_search.png',
          ),
          DrawerList(
            index: DrawerIndex.CaseSearch,
            labelName: 'Case Search',
            isAssetsImage: true,
            imageName: 'assets/case_search.png',
          ),
          DrawerList(
            index: DrawerIndex.MonthlyReviewMeeting,
            labelName: 'Monthly Review',
            isAssetsImage: true,
            imageName: 'assets/montlyreview.png',
          ),
          DrawerList(
            index: DrawerIndex.DCNWHonbedCases,
            labelName: 'NWH Onbed Cases',
            isAssetsImage: true,
            imageName: 'assets/bedpatient.png',
          ),
        ];
      } else if (userRoleValue.contains("CD6")) {
        drawerList = <DrawerList>[
          DrawerList(
            index: DrawerIndex.HOME,
            labelName: 'Home',
            icon: Icon(Icons.home),
          ),
          /*DrawerList(
            index: DrawerIndex.ChatSupport,
            labelName: 'Chat Support',
            icon: Icon(Icons.chat),
          ),*/
          DrawerList(
            index: DrawerIndex.Hospitals,
            labelName: 'Hospitals',
            icon: Icon(Icons.local_hospital),
          ),
          DrawerList(
            index: DrawerIndex.CardSearch,
            labelName: 'Card Search',
            isAssetsImage: true,
            imageName: 'assets/card_search.png',
          ),
          DrawerList(
            index: DrawerIndex.CaseSearch,
            labelName: 'Case Search',
            isAssetsImage: true,
            imageName: 'assets/case_search.png',
          ),
          DrawerList(
            index: DrawerIndex.CEONWHonbedCases,
            labelName: 'NWH Onbed Cases',
            isAssetsImage: true,
            imageName: 'assets/bedpatient.png',
          ),
        ];
      } else if (userRoleValue.contains("CD15915") ||
          userRoleValue.contains("CD15914") ||
          userRoleValue.contains("CD15913") ||
          userRoleValue.contains("CD15912") ||
          userRoleValue.contains("CD15911") ||
          userRoleValue.contains("CD15910")) {
        drawerList = <DrawerList>[
          DrawerList(
            index: DrawerIndex.HOME,
            labelName: 'Home',
            icon: Icon(Icons.home),
          ),
          /*DrawerList(
            index: DrawerIndex.ChatSupport,
            labelName: 'Chat Support',
            icon: Icon(Icons.chat),
          ),*/
          /*  DrawerList(
            index: DrawerIndex.ProcedureSearch,
            labelName: 'Procedure Search',
            isAssetsImage: true,
            imageName: 'assets/procedursearch.png',
          ),*/
        ];
      } else {
        drawerList = <DrawerList>[
          DrawerList(
            index: DrawerIndex.HOME,
            labelName: 'Home',
            icon: Icon(Icons.home),
          ),
          /*DrawerList(
            index: DrawerIndex.ChatSupport,
            labelName: 'Chat Support',
            icon: Icon(Icons.chat),
          ),*/
          DrawerList(
            index: DrawerIndex.Hospitals,
            labelName: 'Hospitals',
            icon: Icon(Icons.local_hospital),
          ),
          DrawerList(
            index: DrawerIndex.CardSearch,
            labelName: 'Card Search',
            isAssetsImage: true,
            imageName: 'assets/card_search.png',
          ),
          DrawerList(
            index: DrawerIndex.CaseSearch,
            labelName: 'Case Search',
            isAssetsImage: true,
            imageName: 'assets/case_search.png',
          ),

          /* DrawerList(
            index: DrawerIndex.MedicoPatientVisit,
            labelName: 'Attachment worklist',
            isAssetsImage: true,
            imageName: 'assets/bedpatient.png',
          ),*/
        ];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);
    SizeConfig().init(context);

    final _roleselected =
        Provider.of<DrawerSelectedRole>(context, listen: false);

    navproviderval = _roleselected.selectedrole;

    setdDrawerListArray(navproviderval);

    // return Scaffold(
    //   backgroundColor: AppTheme.notWhite.withOpacity(0.5),
    //   body: Column(
    //     crossAxisAlignment: CrossAxisAlignment.stretch,
    //     mainAxisAlignment: MainAxisAlignment.start,
    //     children: <Widget>[
    //       Container(
    //         width: 100,
    //         padding: EdgeInsets.only(
    //             top: MediaQuery.of(context).size.height * 0.040),
    //         child: Container(
    //           padding:
    //               EdgeInsets.all(MediaQuery.of(context).size.height * 0.005),
    //           child: Column(
    //             crossAxisAlignment: CrossAxisAlignment.start,
    //             mainAxisAlignment: MainAxisAlignment.start,
    //             children: <Widget>[
    //               Container(
    //                 padding: const EdgeInsets.only(top: 0.0, bottom: 0.0),
    //                 child: Row(
    //                   children: <Widget>[
    //                     IconButton(
    //                         icon: Image.asset(
    //                             'assets/ysr.png',
    //                             height: MediaQuery.of(context).size.height * 0.04,
    //                             width: MediaQuery.of(context).size.height * 0.04,
    //                         ),
    //                         onPressed: () => {},
    //
    //                     ),
    //                     Text(
    //                       'Vaidya Mithra',
    //                       style: TextStyle(
    //                         fontWeight: FontWeight.w600,
    //                         color: Colors.blue[900],
    //                         fontSize:
    //                             MediaQuery.of(context).size.height * 0.024,
    //                       ),
    //                       textAlign: TextAlign.left,
    //                     ),
    //                   ],
    //                 ),
    //               ),
    //
    //
    //
    //
    //             ],
    //           ),
    //         ),
    //       ),
    //
    //       Divider(
    //         height: SizeConfig.blockSizeVertical * 1,
    //         color: AppTheme.grey.withOpacity(.6),
    //       ),
    //       Expanded(
    //         child: ListView.builder(
    //           physics: const BouncingScrollPhysics(),
    //           padding: const EdgeInsets.all(0.0),
    //           itemCount: drawerList.length,
    //           itemBuilder: (BuildContext context, int index) {
    //             return inkwell(drawerList[index]);
    //           },
    //         ),
    //       ),
    //       Divider(
    //         height: SizeConfig.blockSizeVertical * 1,
    //         color: AppTheme.grey.withOpacity(0.6),
    //       ),
    //       Column(
    //         children: <Widget>[
    //           ListTile(
    //             title: Text(
    //               'Sign Out',
    //               style: TextStyle(
    //                 fontFamily: AppTheme.fontName,
    //                 fontWeight: FontWeight.w600,
    //                 fontSize: MediaQuery.of(context).size.height * 0.025,
    //                 color: AppTheme.darkText,
    //               ),
    //               textAlign: TextAlign.left,
    //             ),
    //             trailing: Icon(
    //               Icons.power_settings_new,
    //               color: Colors.red,
    //             ),
    //             onTap: () async {
    //               performLogoutAction();
    //
    //               /* */ /*SharedPreferences prefs = await SharedPreferences.getInstance();
    //               prefs.setString('check_loggedin', "NO");*/ /*
    //               await UserSecureStorage.setIfLogged("NO");
    //
    //               Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
    //                 builder: (BuildContext context) => SplashScreen(),), (Route route) => false,);*/
    //             },
    //           ),
    //           SizedBox(
    //             height: MediaQuery.of(context).padding.bottom,
    //           )
    //         ],
    //       ),
    //     ],
    //   ),
    // );
    return Scaffold(
      backgroundColor: AppTheme.notWhite.withOpacity(0.5),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            /// Header with image + text
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Image.asset(
                    'assets/ysr.png',
                    height: MediaQuery.of(context).size.height * 0.04,
                    width: MediaQuery.of(context).size.height * 0.04,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Vaidya Mithra',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.blue[900],
                        fontSize: MediaQuery.of(context).size.height * 0.024,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
            ),

            /// Divider
            Divider(
              height: SizeConfig.blockSizeVertical * 1,
              color: AppTheme.grey.withOpacity(0.6),
            ),

            /// ListView in Expanded to fill remaining space
            Expanded(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: drawerList.length,
                itemBuilder: (BuildContext context, int index) {
                  return inkwell(drawerList[index]);
                },
              ),
            ),

            /// Divider
            Divider(
              height: SizeConfig.blockSizeVertical * 1,
              color: AppTheme.grey.withOpacity(0.6),
            ),

            /// Logout section — WRAPPED with Safe space handler
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  ListTile(
                    title: Text(
                      'Sign Out',
                      style: TextStyle(
                        fontFamily: AppTheme.fontName,
                        fontWeight: FontWeight.w600,
                        fontSize: MediaQuery.of(context).size.height * 0.025,
                        color: AppTheme.darkText,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.power_settings_new,
                      color: Colors.red,
                    ),
                    onTap: () async {
                      performLogoutAction();
                    },
                  ),
                  // SizedBox(height: MediaQuery.of(context).padding.bottom),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget inkwell(DrawerList listData) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        splashColor: Colors.grey.withOpacity(0.1),
        highlightColor: Colors.transparent,
        onTap: () {
          navigationtoScreen(listData.index!);
        },
        child: Stack(
          children: <Widget>[
            Container(
              padding: EdgeInsets.only(
                  top: MediaQuery.of(context).size.height * 0.008,
                  bottom: MediaQuery.of(context).size.height * 0.00),
              child: Row(
                children: <Widget>[
                  Container(
                    width: SizeConfig.blockSizeHorizontal * 1,
                    height: SizeConfig.blockSizeVertical * 7,
                    // decoration: BoxDecoration(
                    //   color: widget.screenIndex == listData.index
                    //       ? Colors.blue
                    //       : Colors.transparent,
                    //   borderRadius: new BorderRadius.only(
                    //     topLeft: Radius.circular(0),
                    //     topRight: Radius.circular(16),
                    //     bottomLeft: Radius.circular(0),
                    //     bottomRight: Radius.circular(16),
                    //   ),
                    // ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(
                        MediaQuery.of(context).size.height * 0.005),
                  ),
                  listData.isAssetsImage
                      ? Container(
                          width: SizeConfig.blockSizeHorizontal * 8,
                          height: SizeConfig.blockSizeVertical * 3,
                          child: Image.asset(
                            listData.imageName,
                            color: widget.screenIndex == listData.index
                                ? Colors.blue
                                : AppTheme.nearlyBlack,
                            height: MediaQuery.of(context).size.height * 0.090,
                            width: MediaQuery.of(context).size.height * 0.090,
                          ),
                        )
                      : Icon(
                          listData.icon!.icon!,
                          color: widget.screenIndex == listData.index
                              ? Colors.blue
                              : AppTheme.nearlyBlack,
                          size: MediaQuery.of(context).size.height * 0.036,
                        ),
                  Padding(
                    padding: EdgeInsets.all(
                        MediaQuery.of(context).size.height * 0.005),
                  ),
                  Text(
                    listData.labelName,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: MediaQuery.of(context).size.height * 0.022,
                      color: widget.screenIndex == listData.index
                          ? Colors.blue
                          : AppTheme.nearlyBlack,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ],
              ),
            ),
            widget.screenIndex == listData.index
                ? AnimatedBuilder(
                    animation: widget.iconAnimationController!,
                    builder: (BuildContext context, Widget? child) {
                      return Transform(
                        transform: Matrix4.translationValues(
                            (MediaQuery.of(context).size.width * 0.75 - 64) *
                                (1.0 -
                                    widget.iconAnimationController!.value -
                                    1.0),
                            0.0,
                            0.0),
                        child: Padding(
                          padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.010,
                              bottom:
                                  MediaQuery.of(context).size.height * 0.010),
                          child: Container(
                            width:
                                MediaQuery.of(context).size.width * 0.75 - 64,
                            height: SizeConfig.blockSizeVertical * 7,
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.2),
                              borderRadius: new BorderRadius.only(
                                topLeft: Radius.circular(0),
                                topRight: Radius.circular(28),
                                bottomLeft: Radius.circular(0),
                                bottomRight: Radius.circular(28),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  )
                : const SizedBox()
          ],
        ),
      ),
    );
  }

  Future<void> navigationtoScreen(DrawerIndex indexScreen) async {
    widget.callBackIndex!(indexScreen);
  }

  void performLogoutAction() {
    // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
    connectivityservice.checkconnectivity().then((intenet) async {
      if (intenet != null && intenet) {
        progressDialog?.showMaterial(
            title: "Signing Out", message: "Please wait");

        LogOutResponseModel user = await apiService.PerfrormLogOutAction();

        if (user.response != null) {
          /*SharedPreferences prefs = await SharedPreferences.getInstance();
          prefs.setString('check_loggedin', "NO");*/
          await UserSecureStorage.setIfLogged("NO");

          /* */ /*SharedPreferences useridprefs = await SharedPreferences.getInstance();
          useridprefs.setString('user_id', "");*/ /*
          await UserSecureStorage.setUsername("");*/

          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (BuildContext context) => LoginScreen(),
            ),
            (Route route) => false,
          );
        } else if (user.error != null) {
          progressDialog?.dismiss();
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (BuildContext context) => LoginScreen(),
            ),
            (Route route) => false,
          );
          Fluttertoast.showToast(
              msg: user.error ?? '', toastLength: Toast.LENGTH_SHORT);
          /* final snackBar = SnackBar(content: Text("Sign-Out Failed, Try after some time"));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
          */
        } else {
          progressDialog?.dismiss();
          Fluttertoast.showToast(
              msg: user.error ?? '', toastLength: Toast.LENGTH_SHORT);
          customalert.showError(context);
        }

        /* Fluttertoast.showToast(
              msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/
      } else {
        progressDialog?.dismiss();
        final snackBar =
            SnackBar(content: Text("No Internet, Check Connectivity!"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    });
  }
}

enum DrawerIndex {
  HOME,
  Quality_Assessment,
  ChatSupport,
  Hospitals,
  CardSearch,
  CaseSearch,
  NWH_Referral,
  AasaraPatientBank,
  Nam_Bedpatientvisit,
  MedicoPatientVisit,
  MonthlyReviewMeeting,
  DCNWHonbedCases,
  CEONWHonbedCases,
  ProcedureSearch,
  PatientDischargeFeedback,
  PatientDischargeFeedbackSAM,
  DischargedPatients
}

class DrawerList {
  String labelName;
  Icon? icon;
  bool isAssetsImage;
  String imageName;
  DrawerIndex? index;

  DrawerList({
    this.isAssetsImage = false,
    this.labelName = '',
    this.icon,
    this.index,
    this.imageName = '',
  });
}
