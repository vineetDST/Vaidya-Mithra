

import 'package:flutter/material.dart';

class CustomAlertDialog extends StatelessWidget {
  final Color bgColor;
  final String? title;
  final String? message;
  final String? positiveBtnText;
  final String? negativeBtnText;
  final Function? onPostivePressed;
  final Function? onNegativePressed;
  final double circularBorderRadius;

  CustomAlertDialog({
    this.title,
    this.message,
    this.circularBorderRadius = 15.0,
    this.bgColor = Colors.white,
    this.positiveBtnText,
    this.negativeBtnText,
    this.onPostivePressed,
    this.onNegativePressed,
  })  : assert(bgColor != null),
        assert(circularBorderRadius != null);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: title != null ?

      Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children:[
          Icon(Icons.info_outline,
          color: Colors.green,
          size: 50,
    ),
            // Text('  Alert Dialog Title. ')
          ]
      )

          : null,
      content: message != null ? Text(message!) : null,
      backgroundColor: bgColor,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(circularBorderRadius)),
      actions: <Widget>[




    // Row (
    // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    //   children: <Widget>[
    //
    //     negativeBtnText != null
    //         ?
    //
    //
    //
    //     RaisedButton(
    //
    //       shape: RoundedRectangleBorder(
    //         borderRadius: BorderRadius.circular(5.0),
    //       ),
    //       child: Text(
    //         negativeBtnText!,
    //         style: TextStyle(
    //           color: Colors.white70,
    //           fontSize: MediaQuery.of(context).size.height * 0.024,
    //         ),
    //       ),
    //       onPressed: () {
    //         Navigator.of(context, rootNavigator: true).pop('dialog');
    //       },
    //       color: Colors.black,
    //     )
    //
    //
    //
    //
    //
    //
    //
    //
    //
    //         : null,
    //     positiveBtnText != null
    //         ?
    //
    //
    //
    //
    //
    //
    //
    //     RaisedButton(
    //
    //       shape: RoundedRectangleBorder(
    //         borderRadius: BorderRadius.circular(5.0),
    //       ),
    //       child: Text(
    //         positiveBtnText!,
    //         style: TextStyle(
    //           color: Colors.white70,
    //           fontSize: MediaQuery.of(context).size.height * 0.024,
    //         ),
    //       ),
    //       onPressed: () async {
    //
    //         Navigator.of(context).pop();
    //
    //         if (onPostivePressed != null) {
    //           onPostivePressed!();
    //         }
    //       },
    //       color: Theme.of(context).accentColor,
    //     )
    //
    //
    //
    //
    //
    //
    //
    //
    //
    //
    //         : null,
    //
    //
    //     ]
    // ),
    //   ],
    Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: <Widget>[
        if (negativeBtnText != null)
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5.0),
              ),
            ),
            onPressed: () {
              Navigator.of(context, rootNavigator: true).pop('dialog');
            },
            child: Text(
              negativeBtnText!,
              style: TextStyle(
                color: Colors.white70,
                fontSize: MediaQuery.of(context).size.height * 0.024,
              ),
            ),
          ),
        if (positiveBtnText != null)
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.secondary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5.0),
              ),
            ),
            onPressed: () async {
              Navigator.of(context).pop();
              if (onPostivePressed != null) {
                onPostivePressed!();
              }
            },
            child: Text(
              positiveBtnText!,
              style: TextStyle(
                color: Colors.white70,
                fontSize: MediaQuery.of(context).size.height * 0.024,
              ),
            ),
          ),
      ],
    )









   ]
    );


  }
}