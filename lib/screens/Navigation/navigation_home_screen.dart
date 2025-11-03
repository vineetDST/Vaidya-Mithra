import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ysr_mithra/AasaraPatientBank/aasara_patient_account_update.dart';
import 'package:ysr_mithra/NamBedPatientVisit/nam_bed_patientvisitnew.dart';
import 'package:ysr_mithra/PHCtoNWHreferral/pchTOnwhReferral.dart';
import 'package:ysr_mithra/ProcedureSearch/procedure_search_main.dart';
import 'package:ysr_mithra/screens/CEONWHOnBedCases/ceonwhonbedcases.dart';
import 'package:ysr_mithra/screens/Card%20Search/cardsearch_screen.dart';
import 'package:ysr_mithra/screens/Case%20Search/casesearch_screen.dart';
import 'package:ysr_mithra/screens/DCNWHonbedCases/dcnwhonbedcases.dart';
import 'package:ysr_mithra/screens/DischargeFeedback/patientdischargefeedback.dart';
import 'package:ysr_mithra/screens/DischargeFeedbackSAM/patientdischargefeedbacksam.dart';
import 'package:ysr_mithra/screens/DischargedPatients/discharged_patients.dart';
import 'package:ysr_mithra/screens/Home/home_screen.dart';
import 'package:ysr_mithra/screens/Hospitals/hospitals_screen.dart';
import 'package:ysr_mithra/screens/MedicoPatientVisit/medico_patientvisit.dart';
import 'package:ysr_mithra/screens/MonthlyReview/monthlyreview.dart';
import 'package:ysr_mithra/screens/Navigation/components/drawer_user_controller.dart';
import 'package:ysr_mithra/screens/Navigation/components/home_drawer.dart';
import 'package:ysr_mithra/screens/ProfileLanding/profile_main.dart';
import 'package:ysr_mithra/screens/Quality%20Assessment/quality_assessment_screen.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysr_mithra/utils/user_secure_storage.dart';

import '../../ChatBotWebview/chatbot_webview.dart';

class NavigationHomeScreen extends StatefulWidget {
  final String MenuType;
  NavigationHomeScreen(this.MenuType, {Key? key}) : super(key: key);

  int selectedIndex = 0;

  @override
  _NavigationHomeScreenState createState() => _NavigationHomeScreenState();
}

class _NavigationHomeScreenState extends State<NavigationHomeScreen> {
  Widget? screenView;
  DrawerIndex? drawerIndex;
  int _selectedIndex = 0;
  String? useridValue;
  String? passValue;

  @override
  void initState() {
    getSharedPrefs();

    if (widget.MenuType == "Main") {
      drawerIndex = DrawerIndex.HOME;
      // screenView =  HomeScreen();
      screenView = ProfileMainPage();
    } else if (widget.MenuType == "AasaraAC") {
      drawerIndex = DrawerIndex.AasaraPatientBank;
      screenView = AasaraPatientBankScreen();
    } else if (widget.MenuType == "PatientDischargeFeed") {
      drawerIndex = DrawerIndex.PatientDischargeFeedback;
      screenView = DischargePatientScreen();
    } else if (widget.MenuType == "SamPatientDischargeFeed") {
      drawerIndex = DrawerIndex.PatientDischargeFeedbackSAM;
      screenView = DischargePatientScreenSAM();
    } else if (widget.MenuType == "ProcedureSearch") {
      drawerIndex = DrawerIndex.ProcedureSearch;
      screenView = ProcedureSearchScreen();
    } else if (widget.MenuType == "Referral") {
      drawerIndex = DrawerIndex.NWH_Referral;
      screenView = PHCtoNWHreferralScreen();
    } else if (widget.MenuType == "QualityAssessment") {
      drawerIndex = DrawerIndex.Quality_Assessment;
      screenView = QualityAssessmentScreen();
    } else if (widget.MenuType == "DischargedPatients") {
      drawerIndex = DrawerIndex.DischargedPatients;
      screenView = DischargedPatientsScreen();
    } else if (widget.MenuType == "MedcoOnBed") {
      drawerIndex = DrawerIndex.MedicoPatientVisit;
      screenView = MedicoPatientVisitScreen();
    } else if (widget.MenuType == "DCONBedNwh") {
      drawerIndex = DrawerIndex.DCNWHonbedCases;
      screenView = DCNWHonbedCasesScreen();
    } else if (widget.MenuType == "CEOONBedNwh") {
      drawerIndex = DrawerIndex.CEONWHonbedCases;
      screenView = CEONWHonbedCasesScreen();
    } else {
      drawerIndex = DrawerIndex.Nam_Bedpatientvisit;
      screenView = NamBedPatientVisitScreen();
    }
    super.initState();
  }

  Future<Null> getSharedPrefs() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final username = await UserSecureStorage.getUsername() ?? '';
    final passname = await UserSecureStorage.getPassname() ?? '';

    setState(() {
      // useridValue = prefs.getString('user_id') ?? '';
      useridValue = username;
      passValue = passname;
    });
  }

  @override
  Widget build(BuildContext context) {
    // SystemChrome.setEnabledSystemUIOverlays([]);

    SizeConfig().init(context);
    return Material(
      child: SafeArea(
        top: false,
        bottom: false,
        child: Scaffold(
          backgroundColor: Colors.white,
          body: DrawerUserController(
            screenIndex: drawerIndex! ,
            drawerWidth: SizeConfig.blockSizeHorizontal * 70,
            onDrawerCall: (DrawerIndex drawerIndexdata) {
              changeIndex(drawerIndexdata);
              //callback from drawer for replace screen as user need with passing DrawerIndex(Enum index)
            },
            screenView: screenView!,
            //we replace screen view as we need on navigate starting screens like MyHomePage, HelpScreen, FeedbackScreen, etc...
          ),
          /* bottomNavigationBar: BottomNavigationBar(
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                title: Text('Home'),
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.search),
                title: Text('Search'),
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.verified_user),
                title: Text('Profile'),
              ),
            ],
            currentIndex: _selectedIndex,
            selectedItemColor: Colors.amber[800],
            onTap: _onItemTapped,
          ),*/
        ),
      ),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      int selected = index;

      if (selected == 1) {
        // screenView =  TestScreen();
      }

      widget.selectedIndex = index;
      _selectedIndex = widget.selectedIndex;

      Fluttertoast.showToast(msg: "test", toastLength: Toast.LENGTH_LONG);
      print(selected);
    });
  }

  void changeIndex(DrawerIndex drawerIndexdata) {
    if (drawerIndex != drawerIndexdata) {
      drawerIndex = drawerIndexdata;
      if (drawerIndex == DrawerIndex.HOME) {
        setState(() {
          // screenView =  HomeScreen();
          screenView = ProfileMainPage();
        });
      } else if (drawerIndex == DrawerIndex.Quality_Assessment) {
        setState(() {
          screenView = QualityAssessmentScreen();
        });
      } else if (drawerIndex == DrawerIndex.Hospitals) {
        setState(() {
          screenView = HospitalScreen();

          // screenView = HospitalScreenForBloc();
        });
      } else if (drawerIndex == DrawerIndex.CardSearch) {
        setState(() {
          screenView = CardSearchScreen();
        });
      } else if (drawerIndex == DrawerIndex.CaseSearch) {
        setState(() {
          screenView = CaseSearchScreen();
        });
      } else if (drawerIndex == DrawerIndex.NWH_Referral) {
        setState(() {
          screenView = PHCtoNWHreferralScreen();
        });
      } else if (drawerIndex == DrawerIndex.AasaraPatientBank) {
        setState(() {
          screenView = AasaraPatientBankScreen();
        });
      } else if (drawerIndex == DrawerIndex.Nam_Bedpatientvisit) {
        setState(() {
          screenView = NamBedPatientVisitScreen();
        });
      } else if (drawerIndex == DrawerIndex.MonthlyReviewMeeting) {
        setState(() {
          screenView = MonthlyReviewMeeting();
        });
      } else if (drawerIndex == DrawerIndex.DCNWHonbedCases) {
        setState(() {
          screenView = DCNWHonbedCasesScreen();
        });
      } else if (drawerIndex == DrawerIndex.CEONWHonbedCases) {
        setState(() {
          screenView = CEONWHonbedCasesScreen();
        });
      } else if (drawerIndex == DrawerIndex.MedicoPatientVisit) {
        setState(() {
          screenView = MedicoPatientVisitScreen();
        });
      } else if (drawerIndex == DrawerIndex.ChatSupport) {
        setState(() {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MyWebView()),
          );
        });

        /* setState(() {
          screenView = MyWebView(url: 'https://uat.ysraarogyasri.ap.gov.in/chatbotapp/',
              userName: 'GNTP84',
              password: 'trust');
        });*/

      } else if (drawerIndex == DrawerIndex.DischargedPatients) {
        setState(() {
          screenView = DischargedPatientsScreen();
        });
      } else if (drawerIndex == DrawerIndex.ProcedureSearch) {
        setState(() {
          screenView = ProcedureSearchScreen();
        });
      } else if (drawerIndex == DrawerIndex.PatientDischargeFeedback) {
        setState(() {
          screenView = DischargePatientScreen();
        });
      } else if (drawerIndex == DrawerIndex.PatientDischargeFeedbackSAM) {
        setState(() {
          screenView = DischargePatientScreenSAM();
        });
      } else {
        //do in your way......
      }
    }
  }
}
