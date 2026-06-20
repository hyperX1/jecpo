import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:jecpoapp/core/utils/app_context/app_context.dart';

class AppSnackBar {
  static void showMessage(String message) {
    Future(() {
      ScaffoldMessenger.of(GlobalContext.currentContext!)
          .showSnackBar(SnackBar(content: Text(message,
        style: TextStyle(color: Colors.white),),backgroundColor: Colors.green,));
    });
  }

  static void showErrorMessage(String message) {
    Future(() {
      ScaffoldMessenger.of(GlobalContext.currentContext!).showSnackBar(SnackBar(
        content: Text(
          message,
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.red,
      ));
    });
  }

  static void showToast(String message,
      {ToastGravity gravity = ToastGravity.BOTTOM, isError = false}) {
    Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: gravity,
        timeInSecForIosWeb: 1,
        backgroundColor: isError ?  Colors.red : Colors.black87,
        textColor: Colors.white,
        fontSize: 16.0);
  }
}
