import 'dart:isolate';
import 'dart:ui';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:ysr_mithra/models/ChatBot_Bean.dart';
import 'package:ysr_mithra/models/getuserdetails.dart';
import 'package:ysr_mithra/screens/Navigation/navigation_home_screen.dart';
import 'package:ysr_mithra/services/api_service.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:ysr_mithra/utils/customalertdialog.dart';
import 'package:ysr_mithra/utils/exceptionshandle.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ysr_mithra/utils/user_secure_storage.dart';

class MyWebView extends StatefulWidget {
  const MyWebView({
    Key? key,
  }) : super(key: key);

  @override
  State<MyWebView> createState() => _MyWebViewState();
}

class _MyWebViewState extends State<MyWebView> {
  InAppWebViewController? _webViewController;

  final ReceivePort _port = ReceivePort();

  APIService apiService = new APIService();
  CustomAlert customalert = new CustomAlert();
  ExceptionHandle excep = new ExceptionHandle();
  ChatBotBean? chatbotresmain;
  String? ErrorMessage;
  String? chatboturllink;
  String userRoleValue = "";

  @override
  void initState() {
    // getSharedPrefs();
    super.initState();

    /* IsolateNameServer.registerPortWithName(
        _port.sendPort, 'downloader_send_port');
    _port.listen((dynamic data) {
      DownloadTaskStatus status = data[1];
      if (status == DownloadTaskStatus.complete) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
              'Download of document completed. Please check notification to access the downloaded document'),
        ));
      }
    });
    FlutterDownloader.registerCallback(downloadCallback);*/
  }

  Future getSharedPrefs() async {
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    final userrolevalue = await UserSecureStorage.getUserRole() ?? '';
    setState(() {
      userRoleValue = userrolevalue;
      // userRoleValue = prefs.getString('userRole_type') ?? '';
    });
  }

  @override
  void dispose() {
    IsolateNameServer.removePortNameMapping('downloader_send_port');
    super.dispose();
  }

  /* @pragma('vm:entry-point')
  static void downloadCallback(
      String id, DownloadTaskStatus status, int progress) {
    final SendPort send =
    IsolateNameServer.lookupPortByName('downloader_send_port');
    send?.send([id, status, progress]);
  }*/

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (BuildContext context) => NavigationHomeScreen("Main"),
          ),
          (Route route) => false,
        );
        /* if (await _webViewController.canGoBack()) {
          _webViewController.goBack();
          return false;
        } else {
          return true;
        }*/
        return false;
      },
      child: SafeArea(
        child: Scaffold(
          /*  appBar:AppBar(
            automaticallyImplyLeading: false,
          ),*/

          resizeToAvoidBottomInset: true,
          body: Material(
              color: Colors.grey[200],
              child: FutureBuilder<dynamic>(
                future: apiService.getChatdetails(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    try {
                      // if (snapshot.data.URL.notnull ) {
                      if (snapshot.data.URL != null ) {
                        chatbotresmain = snapshot.data;
                        chatboturllink = chatbotresmain!.URL;
                      }
                    } catch (_) {
                      if (snapshot.data.error != null) {
                        ErrorMessage = snapshot.data.error;
                        Fluttertoast.showToast(
                            msg: ErrorMessage ?? '', toastLength: Toast.LENGTH_LONG);

                        Future.delayed(Duration.zero, () {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (BuildContext context) =>
                                  NavigationHomeScreen("Main"),
                            ),
                            (Route route) => false,
                          );
                        });

                        // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => NavigationHomeScreen("Main"),),(Route route) => false,);

                        return Container();
                      } else {
                        customalert.showError(context);
                        return Container();
                      }
                    }

                    chatbotresmain = snapshot.data;
                    chatboturllink = chatbotresmain!.URL;

                    if (chatboturllink != null) {
                      return InAppWebView(
                        onWebViewCreated: ((InAppWebViewController controller) {
                          _webViewController = controller;
                        }),
                        initialUrlRequest:
                            // URLRequest(url: Uri.tryParse(chatboturllink)),
                        URLRequest(url: WebUri.uri(Uri.tryParse(chatboturllink ?? '')!)),

                        initialOptions: InAppWebViewGroupOptions(
                          crossPlatform: InAppWebViewOptions(
                            allowFileAccessFromFileURLs: true,
                            allowUniversalAccessFromFileURLs: true,
                            useOnDownloadStart: true,
                            javaScriptCanOpenWindowsAutomatically: true,
                            javaScriptEnabled: true,
                            verticalScrollBarEnabled: true,
                            useShouldOverrideUrlLoading: true,
                          ),
                        ),
                      );
                    } else {
                      /* Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                          builder: (BuildContext context) =>
                              NavigationHomeScreen("Main"),
                        ),
                        (Route route) => false,
                      );*/

                      Fluttertoast.showToast(
                          msg: "Chat Bot Link not generated for this User",
                          toastLength: Toast.LENGTH_LONG);

                      return Container();
                    }
                  } else if (snapshot.hasError) {
                    customalert.showError(context);
                    return Container();
                  }
                  return Center(child: CircularProgressIndicator());
                },
              )),
        ),
      ),
    );
  }

/*Future<void> downloadFile(String url, [String filename]) async {

    var hasStoragePermission = await Permission.storage.isGranted;
    if (!hasStoragePermission) {
      final status = await Permission.storage.request();
      hasStoragePermission = status.isGranted;
    }
    if (hasStoragePermission) {
      final taskId = await FlutterDownloader.enqueue(
          url: url,
          headers: {},
          // optional: header send with url (auth token etc)
          savedDir: (await getExternalStorageDirectory()).path,
          saveInPublicStorage: true,
          showNotification: true,
          fileName: filename);
    }
  }*/

}
