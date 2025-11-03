




import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:fluttertoast/fluttertoast.dart';


class ProcedureSearchScreen extends StatefulWidget {
  int selectedIndex = 0;

  @override
  _ProcedureSearchScreenState createState() => _ProcedureSearchScreenState();
}

class _ProcedureSearchScreenState extends State<ProcedureSearchScreen> {
  int _selectedIndex = 0;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();


  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("Procedure Search"), centerTitle: true,
          // leading: Icon(Icons.menu),
          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
            IconButton(
                icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
          ]
        /*actions: <Widget>[
            IconButton(
                icon: Icon(
                  Icons.logout,
                ),
                onPressed: () async {
                  prefs = await SharedPreferences.getInstance();
                  prefs.setString('check_loggedin', "NO");
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (BuildContext context) => LoginScreen(),
                    ),
                        (Route route) => false,
                  );
                }),
          ]*/
      ),
      body: ListView(
        children: <Widget>[
          Container(),
        ],
      ),

    );
  }

}
