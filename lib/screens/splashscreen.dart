import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ysr_mithra/screens/intermediate_screen_todesidelogin.dart';
import 'package:ysr_mithra/utils/SizeConfigGlobal.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  startTimeout() {
    return Timer(Duration(seconds: 2), changeScreen);
  }

  changeScreen() async {
    Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => IntermediatePage()),
        (Route<dynamic> route) => false);

    /* Navigator.of(context).push(
      MaterialPageRoute(
        builder: (BuildContext context){
           return IntermediatePage();
        },
      ),
    );*/
  }

  @override
  void initState() {
    super.initState();
    startTimeout();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    // Fixing App Orientation.
    SystemChrome.setPreferredOrientations(
        [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

    return Container(
      margin: EdgeInsets.only(
          left: MediaQuery.of(context).size.height * 0.00,
          right: MediaQuery.of(context).size.height * 0.00),
      color: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Expanded(
            child: Container(
                margin: EdgeInsets.only(
                    left: MediaQuery.of(context).size.height * 0.030,
                    right: MediaQuery.of(context).size.height * 0.030),
                color: Colors.white,
                child: new Image.asset(
                  'assets/ysrsplash.png',
                  width: SizeConfig.blockSizeHorizontal * 115,
                )),
          ),
        ],
      ),
    );

    /* new Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: <Widget>[
        new Expanded(
          child:  Container(color: Colors.white,),
          flex: 2,
        ),
        Expanded(
          flex: 5,
          child: Container(
              color: Colors.white,
              child: new Image.asset('assets/ysrsplash.png', fit: BoxFit.fill)),
        ),
        new Expanded(
          child: Container(color: Colors.white,),
          flex: 2,
        )
      ],
    );
*/

    /*  Container(
        child: new Image.asset('assets/Splashscreen_image.png', fit: BoxFit.fill));*/
  }
}
