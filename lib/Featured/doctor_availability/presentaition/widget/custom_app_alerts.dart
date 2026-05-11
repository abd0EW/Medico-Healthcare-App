import 'package:flutter/material.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Featured/auth/presenitation/view/login_view.dart';
import 'package:quickalert/quickalert.dart';

class AppAlerts {
  /// ✅ Success (Booking, Done, etc)
  static void success(
    BuildContext context, {
    required String message,
    String title = "Success",
  }) {
    QuickAlert.show(
      context: context,
      type: QuickAlertType.success,
      title: title,
      text: message,

      confirmBtnText: "OK",
      confirmBtnColor: Colors.green,
    );
  }

  /// ❌ Error (API, Fail, etc)
  static void error(
    BuildContext context, {
    required String message,
    String title = "Error",
  }) {
    QuickAlert.show(
      context: context,
      type: QuickAlertType.error,
      title: title,
      text: message,
      confirmBtnText: "OK",
      confirmBtnColor: Colors.red,
    );
  }

  /// ⚠️ Confirm (Cancel appointment, delete, etc)
  static void confirmCancel({
    required BuildContext context,
    required String message,
    required VoidCallback onConfirm,
    String title = "Cancel Appointment",
  }) {
    QuickAlert.show(
      context: context,
      type: QuickAlertType.confirm,
      title: title,
      text: message,
      confirmBtnText: "Yes",
      cancelBtnText: "No",
      confirmBtnColor: Colors.red,
      onConfirmBtnTap: () {
        Navigator.pop(context);
        onConfirm();
      },
    );
  }

  static void question({
    required BuildContext context,
    required String message,
    required VoidCallback onConfirm,
    String? title,
  }) {
    QuickAlert.show(
      context: context,

      type: QuickAlertType.confirm,
      title: title,

      text: message, // أتأكد إن المتغير ده متعرف عندك
      confirmBtnText: "Yes",
      cancelBtnText: "No",
      animType: QuickAlertAnimType.slideInLeft,
      autoCloseDuration: null,
      borderRadius: 20,
      //  barrierColor: AppColor().fixColor.withOpacity(0.5),
      confirmBtnColor: AppColor.fixColor,

      showCancelBtn: true,
      cancelBtnTextStyle: TextStyle(color: Colors.grey[700]),
      onConfirmBtnTap: () {
        Navigator.pop(context);

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const LoginView()),
          (route) => false,
        );
      },
      onCancelBtnTap: () {
        Navigator.pop(context);
      },
    );
  }
}
