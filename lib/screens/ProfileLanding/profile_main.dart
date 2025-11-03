/**
 * Author: KrishnaBabuReddy
 */

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ysr_mithra/ChatBotWebview/chatbot_webview.dart';
import 'package:ysr_mithra/Providers/notifiers.dart';
import 'package:ysr_mithra/models/getuserdetails.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ysr_mithra/models/getuserdetails.dart';
import 'package:ysr_mithra/screens/Navigation/navigation_home_screen.dart';
import 'package:ysr_mithra/screens/splashscreen.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'dart:async';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:ysr_mithra/utils/user_secure_storage.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:ysr_mithra/utils/version_alert.dart';

import '../../ChatBotWebview/WebViewContainer.dart';

class ProfileMainPage extends StatefulWidget {
  @override
  _ProfileMainPageState createState() => _ProfileMainPageState();
}

class _ProfileMainPageState extends State<ProfileMainPage>
    with TickerProviderStateMixin {
  String progilephoto =
      'https://upload.wikimedia.org/wikipedia/commons/8/89/Portrait_Placeholder.png';

  APIService apiService = new APIService();
  CustomAlert customalert = new CustomAlert();
  ExceptionHandle excep = new ExceptionHandle();
  final scaffoldKey = GlobalKey<ScaffoldState>();
  GetUserDetails? getdetails;
  List<HomePageUserRoleVO> homePageUserRole = [];
  String? ErrorMessage;
  String? accesstokenValue;
  String? useridValue;
  String? passValue;

  AnimationController? animationController;
  bool multiple = true;
  String? appName;
  String? packageName;
  String? version;
  String? buildNumber;
  String? appversionvalue;
  VersionAlert versionalert = new VersionAlert();

  @override
  void initState() {
    getversionnum();
    getSharedPrefs();
    animationController = AnimationController(
        duration: const Duration(milliseconds: 2000), vsync: this);
    super.initState();
  }

  Future<Null> getSharedPrefs() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final username = await UserSecureStorage.getUsername() ?? '';
    final passname = await UserSecureStorage.getPassname() ?? '';
    final tokenvalue = await UserSecureStorage.getTokenvalue() ?? '';

    setState(() {
      // useridValue = prefs.getString('user_id') ?? '';
      useridValue = username;
      passValue = passname;

      // accesstokenValue = prefs.getString('Access_token') ?? '';
      accesstokenValue = tokenvalue;
    });
  }

  void getversionnum() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    appversionvalue = await UserSecureStorage.getAppVersionval() ?? '0.0.0';
    appName = packageInfo.appName;
    packageName = packageInfo.packageName;
    buildNumber = packageInfo.buildNumber;
    version = packageInfo.version;

    // String localvalsubstr = version.substring(2 , version.length);
    /* double localval = double.parse(localvalsubstr);
    double storeval = double.parse(appversionvalue);*/

    int servicesendnewval = getExtendedVersionNumber(appversionvalue ?? ''); // return 10020003

    int storeoldvalue = getExtendedVersionNumber(version ?? '');

    if (servicesendnewval > storeoldvalue) {
      versionalert.showversionalert(context, "Please update the App");
    }
  }

  // int getExtendedVersionNumber(String version) {
  //
  //   List versionCells = version.split('.');
  //   versionCells = versionCells.map((i) => int.parse(i)).toList();
  //   return versionCells[0] * 100000 + versionCells[1] * 1000 + versionCells[2];
  // }

  int getExtendedVersionNumber(String version) {
    print("version : $version");
    List<String> versionCells = version.split('.');

    // Ensure at least 3 components
    while (versionCells.length < 3) {
      versionCells.add('0'); // pad with '0'
    }

    // Now parse safely
    List<int> versionNumbers = versionCells.map((i) => int.tryParse(i) ?? 0).toList();

    return versionNumbers[0] * 100000 + versionNumbers[1] * 1000 + versionNumbers[2];
  }


  /*void getversionnum() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    appversionvalue = await UserSecureStorage.getAppVersionval() ?? '0.0';
    appName = packageInfo.appName;
    packageName = packageInfo.packageName;
    buildNumber = packageInfo.buildNumber;
    version = packageInfo.version;

    String localvalsubstr = version.substring(2 , version.length);
    double localval = double.parse(localvalsubstr);
    double storeval = double.parse(appversionvalue);

    if(storeval > localval ) {
      versionalert.showversionalert(context, "Please update the App");
    }

  }*/

  Future<bool> getData() async {
    await Future<dynamic>.delayed(const Duration(milliseconds: 0));
    return true;
  }

  @override
  void dispose() {
    animationController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      extendBodyBehindAppBar: true,
      extendBody: true,
      appBar: AppBar(title: Text("Home"), centerTitle: true,
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,

          actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'),
                onPressed: () async {
                  final _roleselected =
                      Provider.of<DrawerSelectedRole>(context, listen: false);
                  _roleselected.addRole("nothing");
                  print(_roleselected.selectedrole);
                }),
            /*IconButton(
              icon: Icon(
                Icons.chat,
                color: Colors.white,
              ),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (BuildContext context) {
                      return MyWebView();
                    },
                  ),
                );
              },
            )*/
          ]),
      body: Material(
          color: Colors.grey[200],
          child: FutureBuilder<dynamic>(
            future: apiService.gethomedetails(),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                try {
                  if (snapshot.data.homePageUserRoleVO.isEmpty) {
                    getdetails = snapshot.data;
                    homePageUserRole = (getdetails?.homePageUserRoleVO) ?? [];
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
                homePageUserRole = (getdetails?.homePageUserRoleVO) ?? [];

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    GestureDetector(
                      onTap: () {
/*
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (BuildContext context) {
                                    return MyWebView(url: 'https://uat.ysraarogyasri.ap.gov.in/chatbotapp/',
                                      userName: 'EGIN12',
                                      password: '999888',);
                                  },
                                ),
                              );*/

                        /*  Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) => MyWebView(url: 'https://uat.ysraarogyasri.ap.gov.in/chatbotapp/',
                                 userName: 'EGIN12',
                                 password: '999888',),));*/

                        /* Navigator.push(context,
                                  MaterialPageRoute(builder: (context) => WebViewContainer(userName: useridValue,
                                      password: passValue)));*/

                        /* Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (BuildContext context) {
                                    return MyWebView(url: 'https://uat.ysraarogyasri.ap.gov.in/chatbotapp/',
                                      userName: useridValue,
                                      password: passValue);
                                  },
                                ),
                              );*/

                        /*      Navigator.push(context,
                                  MaterialPageRoute(builder: (context) {
                                    WebViewContainer(userName: 'EGIN12',
                                        password: '999888');
                                  }));*/
                      },
                      child: ProfileHeader(
                        avatar: NetworkImage(progilephoto),
                        coverImage: AssetImage('assets/banner_dropdown.png'),
                        title: "User Info",
                        subtitle: "delegate.user",
                        actions: <Widget>[],
                      ),
                    ),
                    const SizedBox(height: 10.0),
                    Container(
                      padding: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.015,
                          right: MediaQuery.of(context).size.height * 0.015,
                          top: MediaQuery.of(context).size.height * 0.005),
                      // color: Colors.white,
                      child: Text(
                        "User Info :",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                            fontSize:
                                MediaQuery.of(context).size.height * 0.030,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[900]),
                      ),
                    ),
                    UserInfo(
                        username: getdetails?.userName != null
                            ? getdetails!.userName!
                            : 'NA',
                        location: getdetails?.distName != null
                            ? getdetails!.distName!
                            : 'NA'),
                    const SizedBox(height: 10.0),
                    Container(
                      padding: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.015,
                          right: MediaQuery.of(context).size.height * 0.015,
                          top: MediaQuery.of(context).size.height * 0.005),
                      // color: Colors.white,
                      child: Text(
                        "Roles Assigned :",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                            fontSize:
                                MediaQuery.of(context).size.height * 0.030,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[900]),
                      ),
                    ),
                    Expanded(
                      child: FutureBuilder<bool>(
                        future: getData(),
                        builder: (BuildContext context,
                            AsyncSnapshot<bool> snapshot) {
                          if (!snapshot.hasData) {
                            return const SizedBox();
                          } else {
                            return ListView(
                              shrinkWrap: true,
                              padding: const EdgeInsets.only(
                                  top: 0, left: 12, right: 12),
                              physics: const BouncingScrollPhysics(),
                              scrollDirection: Axis.vertical,
                              children: List<Widget>.generate(
                                homePageUserRole.length,
                                (int index) {
                                  final int count = homePageUserRole.length;
                                  final Animation<double> animation =
                                      Tween<double>(begin: 0.0, end: 1.0)
                                          .animate(
                                    CurvedAnimation(
                                      parent: animationController!,
                                      curve: Interval((1 / count) * index, 1.0,
                                          curve: Curves.fastOutSlowIn),
                                    ),
                                  );
                                  animationController!.forward();
                                  return RoleListView(
                                    animation: animation,
                                    animationController: animationController,
                                    listData: homePageUserRole[index],
                                    callBack: () {},
                                  );
                                },
                              ),

                              /* gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: multiple ? 2 : 1,
                                    mainAxisSpacing: 12.0,
                                    crossAxisSpacing: 12.0,
                                    childAspectRatio: 1.5,
                                  ),*/
                            );
                          }
                        },
                      ),
                    ),
                  ],
                );
              } else if (snapshot.hasError) {
                customalert.showError(context);
                return Container();
              }
              return Center(child: CircularProgressIndicator());
            },
          )),
    );
  }
}

class ProfileHeader extends StatelessWidget {
  final ImageProvider coverImage;
  final ImageProvider avatar;
  final String title;
  final String? subtitle;
  final List<Widget>? actions;

  const ProfileHeader(
      {Key? key,
      required this.coverImage,
      required this.avatar,
      required this.title,
      this.subtitle,
      this.actions})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Ink(
          height: MediaQuery.of(context).size.height * 0.270,
          decoration: BoxDecoration(
            image: DecorationImage(image: coverImage, fit: BoxFit.cover),
          ),
        ),
        /* Ink(
          height: 200,
          decoration: BoxDecoration(
            color: Colors.black38,
          ),
        ),*/

        Container(
          width: double.infinity,
          margin:
              EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.200),
          child: Column(
            children: <Widget>[
              Avatar(
                //for image from server
                // image: avatar,
                image: AssetImage('assets/userinfo.png'),
                radius: MediaQuery.of(context).size.height * 0.09,
                backgroundColor: Colors.lightGreen[400]!,
                borderColor: Colors.green,
                borderWidth: MediaQuery.of(context).size.height * 0.00,
              ),

              /* Text(
                title,
                style: TextStyle(
                    fontSize: MediaQuery.of(context).size.height * 0.040,
                    color: Colors.black),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 5.0),
                Text(
                  subtitle,
                  style: TextStyle(
                      fontSize: MediaQuery.of(context).size.height * 0.030,
                      color: Colors.black),
                ),]*/
            ],
          ),
        )
      ],
    );
  }
}

class Avatar extends StatelessWidget {
  final ImageProvider image;
  final Color borderColor;
  final Color? backgroundColor;
  final double radius;
  final double borderWidth;

  const Avatar(
      {Key? key,
      required this.image,
      this.borderColor = Colors.grey,
      this.backgroundColor,
      this.radius = 30,
      this.borderWidth = 5})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius + borderWidth,
      backgroundColor: borderColor,
      child: CircleAvatar(
        radius: radius,
        backgroundColor: backgroundColor != null
            ? backgroundColor
            : Theme.of(context).primaryColor,
        child: CircleAvatar(
          backgroundColor: Colors.white,
          radius: radius - borderWidth,
          backgroundImage: image,
        ),
      ),
    );
  }
}

class UserInfo extends StatelessWidget {
  final username;
  final location;
  UserInfo({this.username, this.location});
  @override
  Widget build(BuildContext context) {
    return Container(
      /* height: MediaQuery.of(context).size.height * 0.520,
        width: MediaQuery.of(context).size.height * 0.400,*/
      padding: EdgeInsets.all(5),
      child: Column(
        children: <Widget>[
          Card(
            child: Container(
              // color: Colors.blueGrey[50],
              color: Colors.white,
              // alignment: Alignment.topCenter,
              padding: EdgeInsets.all(0),
              child: Column(
                children: <Widget>[
                  Column(
                    children: <Widget>[
                      ...ListTile.divideTiles(
                        color: Colors.grey,
                        tiles: [
                          Container(
                            padding: EdgeInsets.all(
                                MediaQuery.of(context).size.height * 0.00),
                            /* height: MediaQuery.of(context).size.height * 0.120,
                            width: MediaQuery.of(context).size.height * 0.400,*/
                            child: ListTile(
                              leading: Container(
                                height:
                                    MediaQuery.of(context).size.height * 0.040,
                                width:
                                    MediaQuery.of(context).size.height * 0.040,
                                padding: EdgeInsets.all(
                                    MediaQuery.of(context).size.height * 0.00),
                                child: Icon(
                                  Icons.person,
                                  color: Colors.orange[700],
                                ),
                              ),
                              title: Text("User Name",
                                  style: TextStyle(
                                    fontFamily: 'Varela',
                                    color: Colors.blue,
                                    fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.024,
                                  )),
                              subtitle: Text(username,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontFamily: 'Varela',
                                    fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.028,
                                    color: Colors.black,
                                  )),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.all(
                                MediaQuery.of(context).size.height * 0.00),
                            /*height: MediaQuery.of(context).size.height * 0.120,
                            width: MediaQuery.of(context).size.height * 0.400,*/
                            child: ListTile(
                              leading: Container(
                                height:
                                    MediaQuery.of(context).size.height * 0.040,
                                width:
                                    MediaQuery.of(context).size.height * 0.040,
                                padding: EdgeInsets.all(
                                    MediaQuery.of(context).size.height * 0.00),
                                child: Icon(
                                  Icons.my_location,
                                  color: Colors.orange[700],
                                ),
                              ),
                              title: Text("Location",
                                  style: TextStyle(
                                    fontFamily: 'Varela',
                                    fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.024,
                                    color: Colors.blue,
                                    // color: Color(0xFF545D68)
                                  )),
                              subtitle: Text(location,
                                  style: TextStyle(
                                    fontFamily: 'Varela',
                                    fontSize:
                                        MediaQuery.of(context).size.height *
                                            0.028,
                                    color: Colors.black,
                                  )),
                            ),
                          ),
                        ],
                      ),
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

class RoleListView extends StatelessWidget {
  final HomePageUserRoleVO? listData;
  final VoidCallback? callBack;
  final AnimationController? animationController;
  final Animation<double>? animation;

  const RoleListView(
      {Key? key,
      required this.listData,
      required this.callBack,
        required this.animationController,
        required this.animation})
      : super(key: key);



  @override
  Widget build(BuildContext context) {

    if (animationController == null || animation == null) {
      return SizedBox(); // or return a fallback static widget
    }
    return AnimatedBuilder(
      animation: animationController!,
      builder: (BuildContext context, Widget? child) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.110,
          padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height * 0.009,
              vertical: MediaQuery.of(context).size.height * 0.009),
          color: Colors.grey[200],
          child: FadeTransition(
            opacity: animation!,
            child: Transform(
              transform: Matrix4.translationValues(
                  0.0, 50 * (1.0 - animation!.value!), 0.0),
              child: AspectRatio(
                aspectRatio: 1.5,
                child: ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(4.0)),
                  child: Container(
                    color: Colors.white,

                    // color: Colors.orange[700],
                    padding: EdgeInsets.all(
                        MediaQuery.of(context).size.height * 0.00),
                    /*height: MediaQuery.of(context).size.height * 0.120,
                            width: MediaQuery.of(context).size.height * 0.400,*/
                    child: ListTile(
                      leading: Container(
                        height: MediaQuery.of(context).size.height * 0.040,
                        width: MediaQuery.of(context).size.height * 0.040,
                        padding: EdgeInsets.all(
                            MediaQuery.of(context).size.height * 0.00),
                        child: Icon(
                          Icons.person,
                          color: Colors.orange[900],
                        ),
                      ),
                      title: Text("Role Name",
                          style: TextStyle(
                            fontFamily: 'Varela',
                            fontSize:
                                MediaQuery.of(context).size.height * 0.024,
                            color: Colors.blue,
                            // color: Color(0xFF545D68)
                          )),
                      subtitle: Text(listData!.roleName!,
                          style: TextStyle(
                            fontFamily: 'Varela',
                            fontSize:
                                MediaQuery.of(context).size.height * 0.027,
                            color: Colors.black,
                          )
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
