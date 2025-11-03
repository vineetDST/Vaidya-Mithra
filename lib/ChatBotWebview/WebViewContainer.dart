import 'package:flutter/material.dart';
// import 'package:flutter_webview_pro/webview_flutter.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';



class WebViewContainer extends StatefulWidget {
    String? userName;
    String? password;



    WebViewContainer({
    Key? key,
    this.userName,
    this.password,
  }) : super(key: key);

  @override
  createState() => _WebViewContainerState();
}

class _WebViewContainerState extends State<WebViewContainer> {
  var _url;
  final _key = UniqueKey();

  _WebViewContainerState();

  late InAppWebViewController _webViewController;

  @override
  Widget build(BuildContext context) {
    final fullUrl =
        'https://uat.ysraarogyasri.ap.gov.in/chatbotapp?userName=${widget.userName}&password=${widget.password}';

    return Scaffold(
        appBar:AppBar(title: Text("Chat Box"), centerTitle: true,
            // leading: Icon(Icons.menu),
            // backgroundColor: Colors.redAccent,

            actions: <Widget>[
              IconButton(
                  icon: Image.asset('assets/ysr.png'), onPressed: () => {}),
            ]),


        body:


        InAppWebView(

          onWebViewCreated: ((InAppWebViewController controller) {
            _webViewController = controller;
          }),
          initialUrlRequest: URLRequest(
              // url: Uri.tryParse('https://uat.ysraarogyasri.ap.gov.in/chatbotapp?userName=${widget.userName}&password=${widget.password}')),
            url: WebUri.uri(Uri.parse(fullUrl)),



         /* shouldOverrideUrlLoading: (controller, navigationAction) async {
            if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
              final shouldPerformDownload =
                  navigationAction.iosSourceFrame ?? false;
              final url = navigationAction.request.url;
              if (url != null && shouldPerformDownload == true) {
                await downloadFile(url.toString());
                return NavigationActionPolicy.ALLOW;
              }
            }
            return NavigationActionPolicy.ALLOW;
          },
          onDownloadStartRequest: (controller, downloadStartRequest) async {
            await downloadFile(downloadStartRequest.url.toString(),
                downloadStartRequest.suggestedFilename);
          },*/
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
















       /* Column(
          children: [
            Expanded(
                child: WebView(
                    key: _key,
                    javascriptMode: JavascriptMode.unrestricted,
                  initialUrl:
                  'https://uat.ysraarogyasri.ap.gov.in/chatbotapp?userName=${widget.userName}&password=${widget.password}',
                ))
          ],
        )*/








        )
    );
  }
}