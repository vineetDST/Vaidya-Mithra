import 'dart:isolate';
import 'dart:ui';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class MyWebView extends StatefulWidget {
  final String url;
  final String userName;
  final String password;

    MyWebView({
    Key? key,
    required this.url,
    required this.userName,
    required this.password,
  }) : super(key: key);

  @override
  State<MyWebView> createState() => _MyWebViewState();
}

class _MyWebViewState extends State<MyWebView> {
  late InAppWebViewController _webViewController;

  final ReceivePort _port = ReceivePort();

  @override
  void initState() {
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
    final fullUrl =
        '${widget.url}?userName=${widget.userName}&password=${widget.password}';


    return WillPopScope(
      onWillPop: () async {
        if (await _webViewController.canGoBack()) {
          _webViewController.goBack();
          return false;
        } else {
          return true;
        }
      },
      child: SafeArea(
        child: Scaffold(

          /*  appBar:AppBar(

            automaticallyImplyLeading: false,


          ),*/

          resizeToAvoidBottomInset: true,
          body: InAppWebView(

              onWebViewCreated: ((InAppWebViewController controller) {
                _webViewController = controller;
              }),
              initialUrlRequest: URLRequest(
                  // url: Uri.tryParse('${widget.url}?userName=${widget.userName}&password=${widget.password}')
                   url : WebUri.uri(Uri.parse(fullUrl)),
              ),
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
              shouldOverrideUrlLoading: (controller, navigationAction) async {
                if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {

                  /* final shouldPerformDownload = navigationAction.iosSourceFrame ?? false;
                final url = navigationAction.request.url;
                if (url != null && shouldPerformDownload == true) {
                  await downloadFile(url.toString());
                  return NavigationActionPolicy.ALLOW;
                }*/


                }
                return NavigationActionPolicy.ALLOW;
              },


              onDownloadStartRequest: (controller, url) async {
                String fileName = url.url.path
                    .split('/')
                    .last;
                @pragma('vm:entry-point')
                var urlFiles = "https://uat.ysraarogyasri.ap.gov.in/chatbot/$fileName";

                /* if (kDebugMode) {
        print("$url");
      }*/

                void launchURLfiles() async =>
                    await canLaunch(urlFiles)
                        ? await launch(urlFiles)
                        : throw 'Could not launch';
                launchURLfiles();
              }





            /* onDownloadStartRequest: (controller, downloadStartRequest) async {

             *//* await downloadFile(downloadStartRequest.url.toString(),
                  downloadStartRequest.suggestedFilename);*//*

            },*/



          ),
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
