import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ysr_mithra/Providers/notifiers.dart';
import 'package:ysr_mithra/models/getuserdetails.dart';
import 'package:ysr_mithra/screens/Navigation/navigation_home_screen.dart';
import 'package:ysr_mithra/screens/splashscreen.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'dart:async';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:ysr_mithra/utils/user_secure_storage.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:ysr_mithra/utils/version_alert.dart';

class HomeScreen extends StatefulWidget {
  int selectedIndex = 0;
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? accesstokenValue;
  String? useridValue;
  String? s1;
  String? s2;
  APIService apiService = new APIService();
  CustomAlert customalert = new CustomAlert();
  ExceptionHandle excep = new ExceptionHandle();
  final scaffoldKey = GlobalKey<ScaffoldState>();
  GetUserDetails? getdetails;
  List<HomePageUserRoleVO> homePageUserRole = [];
  String? ErrorMessage;
  int _selectedIndex = 0;
  static LatLng? latLng;
  LocationData? currentLocation;
  PackageInfo? packageInfo;
  String? appName;
  String? packageName;
  String? version;
  String? buildNumber;
  String? appversionvalue;
  VersionAlert versionalert = new VersionAlert();

  @override
  void initState() {
    // getLocation();
    getversionnum();
    getSharedPrefs();
    super.initState();
  }

  Future<Null> getSharedPrefs() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final username = await UserSecureStorage.getUsername() ?? '';
    final tokenvalue = await UserSecureStorage.getTokenvalue() ?? '';

    setState(() {
      // useridValue = prefs.getString('user_id') ?? '';
      useridValue = username;

      // accesstokenValue = prefs.getString('Access_token') ?? '';
      accesstokenValue = tokenvalue;
    });
  }

  void getversionnum() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    appversionvalue = await UserSecureStorage.getAppVersionval() ?? '0.0';
    appName = packageInfo.appName;
    packageName = packageInfo.packageName;
    buildNumber = packageInfo.buildNumber;
    version = packageInfo.version;

    // String localvalsubstr = version.substring(2, version.length);
    // double localval = double.parse(localvalsubstr);
    // double storeval = double.parse(appversionvalue);
    //
    // if (storeval > localval) {
    //   versionalert.showversionalert(context, "Please update the App");
    // }

    int servicesendnewval = getExtendedVersionNumber(appversionvalue ?? ''); // return 10020003

    int storeoldvalue = getExtendedVersionNumber(version ?? '');

    if (servicesendnewval > storeoldvalue) {
      versionalert.showversionalert(context, "Please update the App");
    }


  }

  int getExtendedVersionNumber(String version) {
    List versionCells = version.split('.');
    versionCells = versionCells.map((i) => int.parse(i)).toList();
    return versionCells[0] * 100000 + versionCells[1] * 1000 + versionCells[2];
  }

  getLocation() async {
    var location = new Location();
    location.onLocationChanged.listen((currentLocation) {
      print("currentLocation");
      print(currentLocation.latitude);
      print(currentLocation.longitude);
      if(currentLocation.latitude != null && currentLocation.longitude != null){
        setState(() {
          latLng = LatLng(currentLocation.latitude!, currentLocation.longitude!);
        });
      }
      else {
        print("Location not found");
      }

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Colors.grey.shade300,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(title: Text("Home"), centerTitle: true,
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,

          actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'),
                onPressed: () async {
                  final _multiplefilter =
                      Provider.of<MultipleNotifierForFiltering>(context);
                  _multiplefilter.addcategory("nothing");

                  print(_multiplefilter.selectedcategory);
                }),
          ]),
      /*
            actions: <Widget>[
              IconButton(
                  icon: Icon(Icons.logout),
                  // Image.asset('assets/logout_mainscreen.png'),
                  onPressed: () async => {
                        prefs = await SharedPreferences.getInstance(),
                        prefs.setString('check_loggedin', "NO"),
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (BuildContext context) => SplashScreen(),
                          ),
                          (Route route) => false,
                        )
                      }),
            ]),*/
      body: Material(
          child: FutureBuilder<dynamic>(
        future: apiService.gethomedetails(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            try {
              if (snapshot.data.homePageUserRoleVO.isEmpty) {
                getdetails = snapshot.data;
                homePageUserRole = (getdetails?.homePageUserRoleVO ??  null) ?? [] ;
              }
            } catch (_) {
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

            getdetails = snapshot.data;
            homePageUserRole = (getdetails?.homePageUserRoleVO ?? null ) ?? [];

            return Container(
              color: Colors.white,
              child: ListView(
                children: <Widget>[
                  /*  Padding(
                      padding: new EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.0,
                          right: MediaQuery.of(context).size.height * 0.0,
                          bottom: MediaQuery.of(context).size.height * 0.0),
                      child: new Image.asset(
                        "assets/Banner_image.png",
                        fit: BoxFit
                            .fill, // I thought this would fill up my Container but it doesn't
                      ),
                    ),*/
                  Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: MediaQuery.of(context).size.height * 0.008,
                        vertical: MediaQuery.of(context).size.height * 0.004),
                    color: Colors.white,
                    child: Card(
                      elevation: 0.0,
                      color: Colors.blue[100],
                      child: Container(
                        /*padding: const EdgeInsets.symmetric(
                              horizontal: 10.0, vertical: 10.0),*/
                        child: Column(
                          children: <Widget>[
                            ListTile(
                              title: Center(
                                child: Text("User Information",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.028)),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal:
                                      MediaQuery.of(context).size.height *
                                          0.009,
                                  vertical: MediaQuery.of(context).size.height *
                                      0.009),
                              color: Colors.white,
                              child: Card(
                                color: Colors.blueGrey[50],
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(20.0),
                                      bottomLeft: Radius.circular(20.0),
                                      bottomRight: Radius.circular(20.0),
                                    ),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                      horizontal:
                                          MediaQuery.of(context).size.height *
                                              0.012,
                                      vertical:
                                          MediaQuery.of(context).size.height *
                                              0.012),
                                  child: Column(
                                    children: <Widget>[
                                      ListTile(
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.014,
                                            vertical: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.005),
                                        title: Text("User Name"),
                                        subtitle: Text(
                                            // getdetails.userName != null
                                            //     ? getdetails.userName
                                            //     : 'User Name',
                                            getdetails?.userName  ??  'User Name',
                                        ),
                                        leading: Icon(Icons.person),
                                      ),
                                      Divider(),
                                      ListTile(
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.014,
                                            vertical: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.005),
                                        leading: Icon(Icons.my_location),
                                        title: Text("Location"),
                                        subtitle: Text(
                                            getdetails?.distName != null
                                                ? getdetails!.distName!
                                                : 'Location',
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
                            ListTile(
                              title: Center(
                                child: Text("Roles Assigned",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            MediaQuery.of(context).size.height *
                                                0.028)),
                              ),
                            ),
                            ListView.builder(
                              physics: ScrollPhysics(),
                              // physics: const AlwaysScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: homePageUserRole.length,
                              itemBuilder: (BuildContext context, int index) {
                                HomePageUserRoleVO getdetails =
                                    homePageUserRole[index];

                                return Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal:
                                          MediaQuery.of(context).size.height *
                                              0.009,
                                      vertical:
                                          MediaQuery.of(context).size.height *
                                              0.009),
                                  color: Colors.white,
                                  child: Card(
                                    color: Colors.blueGrey[50],
                                    child: Container(
                                      child: Column(
                                        children: <Widget>[
                                          ListTile(
                                            title: Text("Role Name"),
                                            subtitle: Text(
                                                getdetails?.roleName != null
                                                    ? getdetails!.roleName!
                                                    : 'Role Name'),
                                            leading: Icon(Icons.perm_identity),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );

                                /*
                                  ListTile(
                                  title: Text(gethospitalsnew.hospName),
                                  subtitle: Text(gethospitalsnew.district),
                                );*/
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          } else if (snapshot.hasError) {
            customalert.showError(context);
            return Container();
          }
          return Center(child: CircularProgressIndicator());
        },
      )),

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
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      int selected = index;

      if (selected == 1) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) => NavigationHomeScreen("Bottom"),
          ),
          (Route route) => false,
        );
      }

      widget.selectedIndex = index;
      _selectedIndex = widget.selectedIndex;

      Fluttertoast.showToast(msg: "test", toastLength: Toast.LENGTH_LONG);
      print(selected);
    });
  }
}
