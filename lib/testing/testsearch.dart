import 'dart:io';
import 'dart:typed_data';
import 'package:intl/intl.dart';

import 'package:fluttertoast/fluttertoast.dart';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';

// import 'package:flutter_pdfview/flutter_pdfview.dart';
// import 'package:advance_pdf_viewer/advance_pdf_viewer.dart';
// import 'package:advance_pdf_viewer/advance_pdf_viewer.dart';

class PendingAppDetails extends StatefulWidget {
  @override
  pendingappdetailsstate createState() => pendingappdetailsstate();
}

class pendingappdetailsstate extends State<PendingAppDetails> {
  int _selectedIndex = 1;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  TextEditingController searchEditTextController = TextEditingController();
  bool isKeyboardVisible = false;
  bool isVisibilityTrue = false;

  // PDFDocument? document;

  @override
  void initState() {
    super.initState();
    KeyboardVisibilityController().onChange.listen((bool visible) {
      setState(() {
        isKeyboardVisible = visible;
      });
    });
  }

  @override
  void dispose() {
    // Dispose the controller when the widget is disposed
    searchEditTextController.dispose();
    super.dispose();
  }

  /*void filterSearchResults(String query) {
    displayfinallistmainaftersearch!.clear();
    if (query.isNotEmpty) {
      for (int i = 0; i < pDetailslistmain!.length; i++) {

        if (pDetailslistmain![i].enrollment!.fullName!.toLowerCase().contains(
            query.toLowerCase()) ||
            pDetailslistmain![i].miscCaseNo!.toLowerCase().contains(
                query.toLowerCase())

        ) {
          setState(() {
            displayfinallistmainaftersearch!.add(pDetailslistmain![i]);
          });
        }
      }
    } else {
      for (int i = 0; i < pDetailslistmain!.length; i++) {
        setState(() {
          displayfinallistmainaftersearch!.add(pDetailslistmain![i]);
        });
      }
    }
  }*/

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      // key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
          title: Text(
            "widget.serviceName",
            style: TextStyle(
              color: Color(0xFFffffff),
              fontSize: MediaQuery.of(context).size.height * 0.024,
              fontWeight: FontWeight.bold,
            ),
          ),
          bottomOpacity: 0.0,
          elevation: 0.0,
          backgroundColor: Color(0xFF9DCD5F),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(0),
            ),
          ),
          centerTitle: true,
          /*leading: Builder(
            builder: (BuildContext context) {
              return IconButton(
                icon: Image.asset('assets/custombackbutton.png'),
                // Put icon of your preference.
                onPressed: () {
                  Navigator.of(context).pop();
                },
              );
            },
          ),*/

          // backgroundColor: Colors.redAccent,
          actions: <Widget>[
            /*  IconButton(
                icon: Image.asset('assets/aplogo.png'), onPressed: () => {}),*/
          ]),
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Stack(
          children: <Widget>[
            Container(
              height: MediaQuery.of(context).size.height * 0.050,
              width: double.infinity,
              decoration: const BoxDecoration(
                  color: Color(0xFF9DCD5F),
                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30))),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.015,
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.height * 0.025),
              child: Material(
                elevation: 5.0,
                borderRadius: BorderRadius.all(Radius.circular(20)),
                child: TextField(
                  onChanged: (value) {
                    setState(() {
                      // filterSearchResults(value);
                    });

                    /* if (displayfinallistmainaftersearch!.length >0)
                    {
                      setState(() {
                        isVisibilityTrue = false;
                      });
                    } else {
                      setState(() {
                        isVisibilityTrue = true;
                      });
                    }*/
                  },
                  controller: searchEditTextController,
                  cursorColor: Theme.of(context).primaryColor,
                  style: TextStyle(color: Colors.black, fontSize: 18),
                  decoration: InputDecoration(
                      hintText: "Search Applications",
                      hintStyle: TextStyle(color: Colors.black38, fontSize: 16),

                      /* prefixIcon: Material(
                              elevation: 0.0,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(30)),
                              child: Icon(Icons.search),
                            ),*/

                      suffix: GestureDetector(
                          onTap: () {
                            searchEditTextController.clear();
                            // filterSearchResults(searchEditTextController.text);
                            isVisibilityTrue = false;
                          },
                          child: Icon(Icons.clear)),
                      border: InputBorder.none,
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 25, vertical: 13)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

/*void ConvertToDoc(File tempFile) async{
    document = await PDFDocument.fromFile(tempFile);
    // Open PDF using Flutter PDFView
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => PDFViewerPage(pdfData: document!),
      ),
    );
  }*/
}
