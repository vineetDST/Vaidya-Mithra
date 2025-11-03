import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:ysr_mithra/models/login_model.dart';
import 'package:ysr_mithra/screens/Login/components/login_base.dart';
import 'package:ysr_mithra/screens/Navigation/navigation_home_screen.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/services/connectivity_service.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';
import 'package:ysr_mithra/utils/progress_dialog.dart';
import 'package:ysr_mithra/utils/user_secure_storage.dart';

// import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  @override
  LoginPageState createState() => LoginPageState();
}

class LoginPageState extends State<LoginScreen> {
  bool hidePassword = true;
  bool isApiCallProcess = false;
  static String? staticuseridvalue;
  static String? staticuserRolevalue;

  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();
  late LoginRequestModel loginRequestModel;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  APIService apiService = new APIService();
  ConnectivityService connectivityservice = new ConnectivityService();

  TextEditingController UserNumberEditTextController = TextEditingController();
  TextEditingController PasswordEditTextController = TextEditingController();

  TextEditingController _textCPFController = TextEditingController();

  ProgressDialog? progressDialog;

  /*SharedPreferences useridprefs;
  SharedPreferences prefs;
  SharedPreferences tokenprefs;
  SharedPreferences userRoleprefs;*/

  @override
  void initState() {
    super.initState();
    loginRequestModel = new LoginRequestModel();

    // Pre-production

    // DC
    /* setState(() {
      UserNumberEditTextController.text = "AP_D105";
      PasswordEditTextController.text = "trust";
    });*/

    // CEO
    // setState(() {
    //   UserNumberEditTextController.text = "MEDCO1_GGH_GNT";
    //   PasswordEditTextController.text = "trust"; // VHJ1c3RAMTI=
    // });

    /* // CEO
    setState(() {
      UserNumberEditTextController.text = "CEOAP";
      PasswordEditTextController.text = "Trust@12"; // VHJ1c3RAMTI=
    });*/

    // Production

    // DC
    /*setState(() {
      UserNumberEditTextController.text = "AP_D105";
      PasswordEditTextController.text = "RKDCEAST**005";
    });*/

    // CEO
    /* setState(() {
      UserNumberEditTextController.text = "2032";
      PasswordEditTextController.text = "Admin12345*#";
    });*/
  }

  @override
  Widget build(BuildContext context) {
    progressDialog =
        ProgressDialog(context: context, barrierDismissible: false);
    SizeConfig().init(context);

    return Loginbase(
      child: _uiSetup(context),
      inAsyncCall: isApiCallProcess,
      opacity: 0.3,
    );
  }

  Widget _uiSetup(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      body: Container(
        // color: Colors.indigo,
        padding: EdgeInsets.symmetric(
            vertical: MediaQuery.of(context).size.height * 0.00,
            horizontal: MediaQuery.of(context).size.height * 0.00),
        child: Form(
          key: globalFormKey,
          child: Column(
            children: <Widget>[
              SizedBox(height: SizeConfig.blockSizeVertical * 6),
              Expanded(
                flex: 1,
                child: Padding(
                  padding: new EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.025,
                      right: MediaQuery.of(context).size.height * 0.025,
                      bottom: MediaQuery.of(context).size.height * 0.025),
                  child: new Image.asset(
                    "assets/aplogo_image.png",
                    fit: BoxFit
                        .fill, // I thought this would fill up my Container but it doesn't
                  ),
                ),
              ),
              SizedBox(height: SizeConfig.blockSizeVertical * 2),
              Padding(
                padding: new EdgeInsets.only(
                    left: MediaQuery.of(context).size.height * 0.025,
                    right: MediaQuery.of(context).size.height * 0.025,
                    bottom: MediaQuery.of(context).size.height * 0.015),
                child: new TextFormField(
                  controller: UserNumberEditTextController,
                  textCapitalization: TextCapitalization.characters,
                  style: TextStyle(color: Colors.black45),
                  keyboardType: TextInputType.emailAddress,
                  // onSaved: (input) => loginRequestModel.email = input,
                  onSaved: (input) {
                    if (input != null) {
                      loginRequestModel.email = input;
                    }
                  },
                  // validator: (input) => input.length < 3
                  //     ? "Username should be more than 3 characters"
                  //     : null,
                  validator: (input) {
                    if (input == null || input.isEmpty) {
                      return "Username is required";
                    } else if (input.length < 3) {
                      return "Username should be more than 3 characters";
                    }
                    return null;
                  },

                  /* validator: (input) => !input.contains('@')
                              ? "Email Id should be valid"
                              : null,*/
                  decoration: new InputDecoration(
                    isDense: true,
                    contentPadding: EdgeInsets.fromLTRB(
                      MediaQuery.of(context).size.height * 0.025,
                      MediaQuery.of(context).size.height * 0.025,
                      MediaQuery.of(context).size.height * 0.025,
                      MediaQuery.of(context).size.height * 0.025,
                    ),
                    filled: true,
                    fillColor: Colors.black12,
                    hintText: "Enter UserName*",
                    hintStyle: TextStyle(color: Colors.black26),
                    /* // below code for rectangular box even without touching
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                            // below code only for underline with custom color
                            focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    color: Theme.of(context).accentColor)),
                                                                           */
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                      borderSide: BorderSide(color: Colors.lightBlue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(5.0)),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    prefixIcon: Icon(
                      Icons.person,
                      color: Colors.black45,
                    ),
                  ),
                ),
              ),
              SizedBox(height: SizeConfig.blockSizeVertical * 2),
              Padding(
                padding: new EdgeInsets.only(
                    left: MediaQuery.of(context).size.height * 0.025,
                    right: MediaQuery.of(context).size.height * 0.025,
                    bottom: MediaQuery.of(context).size.height * 0.025),
                child: new TextFormField(
                  controller: PasswordEditTextController,
                  style: TextStyle(color: Colors.black45),
                  keyboardType: TextInputType.text,
                  // onSaved: (input) => loginRequestModel.password =
                  //     base64.encode(utf8.encode(input)),
                  // validator: (input) => input.length < 3
                  //     ? "Password should be more than 3 characters"
                  //     : null,
                  onSaved: (input) {
                    if (input != null) {
                      loginRequestModel.password =
                          base64.encode(utf8.encode(input));
                    }
                  },
                  validator: (input) {
                    if (input == null || input.trim().length < 3) {
                      return "Password should be more than 3 characters";
                    }
                    return null;
                  },

                  obscureText: hidePassword,

                  // obscureText: PasswordEditTextController.text.length < 8 ? hidePassword : ,

                  // obscuringCharacter : "#",
                  decoration: new InputDecoration(
                    isDense: true,
                    contentPadding: EdgeInsets.fromLTRB(
                      MediaQuery.of(context).size.height * 0.025,
                      MediaQuery.of(context).size.height * 0.025,
                      MediaQuery.of(context).size.height * 0.025,
                      MediaQuery.of(context).size.height * 0.025,
                    ),
                    filled: true,
                    fillColor: Colors.black12,
                    hintText: "Enter Password*",
                    hintStyle: TextStyle(color: Colors.black26),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                      borderSide: BorderSide(color: Colors.lightBlue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(5.0)),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    prefixIcon: Icon(
                      Icons.lock,
                      color: Colors.black45,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          hidePassword = !hidePassword;
                        });
                      },
                      color: Colors.black45,
                      icon: Icon(hidePassword
                          ? Icons.visibility_off
                          : Icons.visibility),
                    ),
                  ),
                ),
              ),

              /* new MaskedTextField
              (
              maskedTextFieldController: _textCPFController,
              mask: "xxx.xxx.xxx-xx",
              maxLength: 14,
              keyboardType: TextInputType.number,
              inputDecoration: new InputDecoration(
                  hintText: "Write you Document here", labelText: "CPF"),
            ),*/

              SizedBox(height: SizeConfig.blockSizeVertical * 2),
              Container(
                // height: 200,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        stops: [0.5, 0.9],
                        colors: [Colors.blue[900]!, Colors.blue[300]!])),
                // child: FlatButton(
                //   padding: EdgeInsets.symmetric(
                //       vertical: SizeConfig.blockSizeVertical * 2,
                //       horizontal: SizeConfig.blockSizeHorizontal * 20),
                //   onPressed: () async {
                //     connectivityservice.checkconnectivity().then((intenet) {
                //       if (intenet != null && intenet) {
                //         // Internet Present Case
                //         if (validateAndSave()) {
                //           print(loginRequestModel.toJson());
                //           setState(() {
                //             isApiCallProcess = true;
                //           });
                //
                //           apiService
                //               .login(loginRequestModel)
                //               .then((value) async {
                //             if (value != null) {
                //               setState(() {
                //                 isApiCallProcess = false;
                //               });
                //               if (value.userid.isNotEmpty) {
                //                 staticuseridvalue = value.userid;
                //
                //                 /*  useridprefs = await SharedPreferences.getInstance();
                //                 useridprefs.setString('user_id', value.userid);*/
                //                 await UserSecureStorage.setUsername(
                //                     value.userid);
                //
                //                 await UserSecureStorage.setPassname(
                //                     base64.encode(utf8.encode(
                //                         PasswordEditTextController.text)));
                //
                //                 /*tokenprefs = await SharedPreferences.getInstance();
                //                 tokenprefs.setString('Access_token', value.token);*/
                //                 await UserSecureStorage.setTokenvalue(
                //                     value.token);
                //
                //                 await UserSecureStorage.setAppVersionval(
                //                     value.apkVersion);
                //
                //                 /*prefs = await SharedPreferences.getInstance();
                //                 prefs.setString('check_loggedin', "YES");*/
                //                 await UserSecureStorage.setIfLogged("YES");
                //
                //                 staticuserRolevalue = value.userRole;
                //
                //                 /*userRoleprefs = await SharedPreferences.getInstance();
                //                 userRoleprefs.setString('userRole_type', value.userRole);*/
                //                 await UserSecureStorage.setUserRole(
                //                     value.userRole);
                //
                //                  final snackBar =
                //                      SnackBar(content: Text(value.token));
                //                 ScaffoldMessenger.of(context).showSnackBar(snackBar);
                //
                //                 Navigator.of(context).pushAndRemoveUntil(
                //                   MaterialPageRoute(
                //                     builder: (BuildContext context) =>
                //                         NavigationHomeScreen("Main"),
                //                   ),
                //                   (Route route) => false,
                //                 );
                //               } else {
                //                 /*  String errormsg = value.message;
                //
                //                 Fluttertoast.showToast(msg: errormsg, toastLength: Toast.LENGTH_LONG);*/
                //
                //                  final snackBar =
                //                      SnackBar(content: Text(value.message));
                //                 ScaffoldMessenger.of(context).showSnackBar(snackBar);
                //               }
                //             }
                //           });
                //         }
                //       } else {
                //         // No-Internet Case
                //          final snackBar = SnackBar(content: Text("no internet"));
                //         ScaffoldMessenger.of(context).showSnackBar(snackBar);
                //       }
                //     });
                //
                //     // validateentriesatsubmit();
                //
                //     /* PermissionHandler().openAppSettings().then((bool hasOpened) =>
                //         debugPrint('App Settings opened: ' + hasOpened.toString()));
                //
                //     PermissionHandler().openAppSettings();*/
                //   },
                //   child: Text(
                //     "Login",
                //     style: TextStyle(color: Colors.white),
                //   ),
                //   shape: StadiumBorder(),
                // ),

                child: TextButton(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        vertical: SizeConfig.blockSizeVertical * 2,
                        horizontal: SizeConfig.blockSizeHorizontal * 20,
                      ),
                      // backgroundColor: Colors.blue, // Add background color if needed
                      shape: const StadiumBorder(),
                    ),
                    onPressed: () async {
                      connectivityservice.checkconnectivity().then((intenet) {
                        if (intenet != null && intenet) {
                          // Internet Present Case

                          if (validateAndSave()) {
                            print(loginRequestModel.toJson());
                            setState(() {
                              isApiCallProcess = true;
                            });

                            apiService
                                .login(loginRequestModel)
                                .then((value) async {
                              if (value != null) {
                                print("vaue : $value");
                                setState(() {
                                  isApiCallProcess = false;
                                });

                                if (value.userid!.isNotEmpty) {
                                  staticuseridvalue = value.userid;

                                  /*  useridprefs = await SharedPreferences.getInstance();
                                useridprefs.setString('user_id', value.userid);*/
                                  await UserSecureStorage.setUsername(
                                      value.userid!);

                                  await UserSecureStorage.setPassname(
                                      base64.encode(utf8.encode(
                                          PasswordEditTextController.text)));

                                  /*tokenprefs = await SharedPreferences.getInstance();
                                tokenprefs.setString('Access_token', value.token);*/
                                  await UserSecureStorage.setTokenvalue(
                                      value.token!);

                                  await UserSecureStorage.setAppVersionval(
                                      value.apkVersion!);

                                  /*prefs = await SharedPreferences.getInstance();
                                prefs.setString('check_loggedin', "YES");*/
                                  await UserSecureStorage.setIfLogged("YES");

                                  staticuserRolevalue = value.userRole;

                                  /*userRoleprefs = await SharedPreferences.getInstance();
                                userRoleprefs.setString('userRole_type', value.userRole);*/
                                  await UserSecureStorage.setUserRole(
                                      value.userRole!);

                                  Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                      builder: (BuildContext context) =>
                                          NavigationHomeScreen("Main"),
                                    ),
                                    (Route route) => false,
                                  );
                                } else {
                                  /*  String errormsg = value.message;

                                Fluttertoast.showToast(msg: errormsg, toastLength: Toast.LENGTH_LONG);*/

                                  final snackBar = SnackBar(
                                    content: Text(value.message!),
                                  );
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(snackBar);
                                }
                              }
                            });
                          }
                        } else {
                          // No-Internet Case
                          final snackBar =
                              SnackBar(content: Text("no internet"));
                          ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        }
                      });

                      // validateentriesatsubmit();

                      /* PermissionHandler().openAppSettings().then((bool hasOpened) =>
                        debugPrint('App Settings opened: ' + hasOpened.toString()));

                    PermissionHandler().openAppSettings();*/
                    },
                    child: Text(
                      "Login",
                      style: TextStyle(color: Colors.white),
                    )),
              ),
              SizedBox(height: SizeConfig.blockSizeVertical * 3),
              Expanded(
                child: Align(
                  alignment: FractionalOffset.bottomLeft,
                  child: Padding(
                    padding: EdgeInsets.only(top: 10.0),
                    child: Container(
                      height: SizeConfig.blockSizeVertical * 12,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          new Divider(
                              thickness: 1,
                              height: SizeConfig.blockSizeVertical * 1,
                              color: Colors.black45),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        // flex: 1,
                                        child:
                                            Image.asset("assets/apgovlogo.png"),
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  flex: 7,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    // mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Expanded(
                                        child: Container(
                                          alignment: Alignment.center,
                                          child: Text(
                                              "Dr NTR Vaidya Seva Trust",
                                              style: TextStyle(
                                                  inherit: true,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.022,
                                                  color: Colors.black)),
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          alignment: Alignment.topCenter,
                                          child: Text(
                                            "Government of Andhra Pradesh",
                                            style: TextStyle(
                                                inherit: true,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.022,
                                                color: Colors.black),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool validateAndSave() {
    final form = globalFormKey.currentState;
    if (form != null && form.validate()) {
      form.save();
      return true;
    }
    return false;
  }

  // void validateentriesatsubmit() {
  //   connectivityservice.checkconnectivity().then((intenet) {
  //     if (intenet != null && intenet) {
  //       if (UserNumberEditTextController.text == "" ||
  //           UserNumberEditTextController.text == null) {
  //         Fluttertoast.showToast(
  //             msg: 'Please Enter User Name', toastLength: Toast.LENGTH_LONG);
  //       } else if (PasswordEditTextController.text == "" ||
  //           PasswordEditTextController.text == null) {
  //         Fluttertoast.showToast(
  //             msg: "Please Enter Password", toastLength: Toast.LENGTH_SHORT);
  //       } else {
  //         /* setState(() {
  //           loginWithOTPRequestModel.cardnum = UserNumberEditTextController.text;
  //           loginWithOTPRequestModel.actionty = "login";
  //           loginWithOTPRequestModel.otpval = "OTPval";
  //         });*/
  //         // Fluttertoast.showToast(msg: 'Do API CALLING', toastLength: Toast.LENGTH_LONG);
  //         connectivityservice.checkconnectivity().then((intenet) async {
  //           if (intenet != null && intenet) {
  //             // progressDialog.showMaterial(
  //             //     title: "Authenticating", message: "Please wait");
  //
  //             LoginResponseModelnew user = await apiService.loginNew(
  //                 UserNumberEditTextController.text,
  //                 PasswordEditTextController.text);
  //
  //             if (user.userid.isNotEmpty) {
  //               progressDialog?.dismiss();
  //               staticuseridvalue = user.userid;
  //
  //               /*  useridprefs = await SharedPreferences.getInstance();
  //                               useridprefs.setString('user_id', value.userid);*/
  //               await UserSecureStorage.setUsername(user.userid);
  //
  //               /*tokenprefs = await SharedPreferences.getInstance();
  //                               tokenprefs.setString('Access_token', value.token);*/
  //               await UserSecureStorage.setTokenvalue(user.accessToken);
  //
  //               /*prefs = await SharedPreferences.getInstance();
  //                               prefs.setString('check_loggedin', "YES");*/
  //               await UserSecureStorage.setIfLogged("YES");
  //
  //               staticuserRolevalue = user.userRole;
  //
  //               /*userRoleprefs = await SharedPreferences.getInstance();
  //                               userRoleprefs.setString('userRole_type', value.userRole);*/
  //               await UserSecureStorage.setUserRole(user.userRole);
  //
  //               final snackBar = SnackBar(content: Text(user.userRole));
  //               ScaffoldMessenger.of(context).showSnackBar(snackBar);
  //
  //               Navigator.of(context).pushAndRemoveUntil(
  //                 MaterialPageRoute(
  //                   builder: (BuildContext context) =>
  //                       NavigationHomeScreen("Main"),
  //                 ),
  //                 (Route route) => false,
  //               );
  //             } else if (user.message != null) {
  //               progressDialog?.dismiss();
  //                final snackBar = SnackBar(content: Text(user.message));
  //               ScaffoldMessenger.of(context).showSnackBar(snackBar);
  //             } else {
  //               progressDialog?.dismiss();
  //               Fluttertoast.showToast(
  //                   msg: "In-Valid User", toastLength: Toast.LENGTH_SHORT);
  //             }
  //
  //             /* Fluttertoast.showToast(
  //             msg: "Amaravathi Card List", toastLength: Toast.LENGTH_SHORT);*/
  //           } else {
  //             progressDialog?.dismiss();
  //              final snackBar =
  //                  SnackBar(content: Text("No Internet, Check Connectivity!"));
  //             ScaffoldMessenger.of(context).showSnackBar(snackBar);
  //           }
  //         });
  //       }
  //     } else {
  //       // No-Internet Case
  //        final snackBar =
  //            SnackBar(content: Text("No Internet, Check Connectivity!"));
  //       ScaffoldMessenger.of(context).showSnackBar(snackBar);
  //     }
  //   });
  // }
}
