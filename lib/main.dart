// import 'package:flutter/material.dart';
// import 'package:ysr_mithra/utils/constants.dart';
// main() async {
//
//     runApp(MyApp());
// }
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     // SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
//     //   statusBarColor: Colors.blue[900],
//     // ));
//
//     return MaterialApp(
//       //color for scrollbar
//       debugShowCheckedModeBanner: false,
//       title: Constants.appName,
//
//       theme: ThemeData(
//         // snackBarTheme: SnackBarThemeData(contentTextStyle: TextStyle( fontSize:  26.0)),
//
//         /*textTheme: TextTheme(
//             button: TextStyle(
//               color: Colors.white,
//               fontFamily: 'Montserrat',
//               fontWeight: FontWeight.normal,
//               fontSize:  16.0,
//             ),
//           ),*/
//
//         // scroll color
//         highlightColor: Colors.lightBlue,
//       ),
//
//     //   builder: (context, child) {
//     //     return MediaQuery(
//     //       data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
//     //       child: child,
//     //     );
//     //   },
//
//     //   home: SplashScreen(),
//     home : Container(
//         height : 300,
//         color : Colors.blue,
//     ),
//
//       // Below code for testing 3rd party Https Service
//       //   home: HomePage(),
//     );
//   }
// }

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:ysr_mithra/Providers/notifiers.dart';
import 'package:ysr_mithra/screens/splashscreen.dart';
import 'package:ysr_mithra/security/root_check.dart';
import 'package:ysr_mithra/services/MyHttpOverrides.dart';
import 'package:ysr_mithra/utils/constants.dart';

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = new MyHttpOverrides();
  // await Permission.storage.request();

  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.blue[900], // Status bar background
      statusBarIconBrightness: Brightness.light, // Android white icons
      statusBarBrightness: Brightness.dark, // iOS white icons
    ),
  );

  bool rooted = await RootCheck.isDeviceRooted();
  if (rooted) {
    runApp(RootedApp()); // show warning screen
  } else {
        runApp(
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
    ); // normal app
  }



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
    // SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    //   statusBarColor: Colors.blue[900],
    //   statusBarIconBrightness: Brightness.light, // Android white icons
    //   statusBarBrightness: Brightness.dark, // iOS white icons
    // ));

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
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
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

class RootedApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.warning, color: Colors.red, size: 80),
              SizedBox(height: 20),
              Text(
                "This device is rooted.\nFor security reasons, the app cannot run.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.black),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
