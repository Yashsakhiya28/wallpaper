
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Utils {
  static void hideKeyboardInApp(BuildContext context) {
    var currentFocus = FocusScope.of(context);
    if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
      FocusManager.instance.primaryFocus!.unfocus();
    }
  }


  //
  // static getFormattedDate({required String format, required String date}) {
  //   int convertedDate = int.parse(date);
  //   return DateFormat(format).format(DateTime.fromMillisecondsSinceEpoch(convertedDate).toLocal());
  // }





}
