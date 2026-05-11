import 'package:flutter/material.dart';
import 'package:flutter_medico/shared/custom_text.dart';

class CustomSnak {
  static void show(BuildContext context, String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: CustomText(
          text: message,
          color: Colors.black,
          fontWeight: FontWeight.w600,
        ),
        backgroundColor: color, // fixColor بتاعك
        behavior:
            SnackBarBehavior.floating, // بيخلي شكلها عصري و "طايرة" فوق الـ UI
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 3),
      ),
    );
  }
}
