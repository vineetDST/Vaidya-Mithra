import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:ysr_mithra/Providers/notifiers.dart';
import 'package:ysr_mithra/screens/splashscreen.dart';
import 'package:ysr_mithra/services/MyHttpOverrides.dart';
import 'package:ysr_mithra/testing/test_https.dart';
import 'package:ysr_mithra/utils/constants.dart';



/// Author: KrishnaBabuReddy
Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = new MyHttpOverrides();
  // await Permission.storage.request();
  runApp(

      /* DevicePreview(
          enabled: !kReleaseMode,
          builder: (BuildContext context) =>*/

      MultiProvider(providers: [
    ChangeNotifierProvider<MultipleNotifier>(
      create: (_) => MultipleNotifier([]),
    ),
    ChangeNotifierProvider<MultipleNotifierForTreatment>(
      create: (_) => MultipleNotifierForTreatment([]),
    ),
    ChangeNotifierProvider<DrawerSelectedRole>(
      create: (_) => DrawerSelectedRole(""),
    ),
    ChangeNotifierProvider<MultipleNotifierForFiltering>(
      create: (_) => MultipleNotifierForFiltering(""),
    ),
  ], child: MyApp())

      // ),

      );
}

/*
//  ENABLE BELOW BLOCK TO CROSSCHECK IN Different Android and Ios device
    runApp(
      DevicePreview(
        enabled: !kReleaseMode,
        builder: (BuildContext context) => MyApp(),
      ),
    );
}*/

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.blue[900],
    ));

    return MaterialApp(
      //color for scrollbar
      debugShowCheckedModeBanner: false,
      title: Constants.appName,

      theme: ThemeData(
        // snackBarTheme: SnackBarThemeData(contentTextStyle: TextStyle( fontSize:  26.0)),

        /*textTheme: TextTheme(
            button: TextStyle(
              color: Colors.white,
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.normal,
              fontSize:  16.0,
            ),
          ),*/

        // scroll color
        highlightColor: Colors.lightBlue,
      ),

      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
          child: child!,
        );
      },

      home: SplashScreen(),

      // Below code for testing 3rd party Https Service
      //   home: HomePage(),
    );
  }
}
