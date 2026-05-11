import 'package:flutter/material.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/shared/custom_text.dart';

class CustomAuthbtn extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  const CustomAuthbtn({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.fixColor,
        //  shape: RoundedRectangleType(borderRadius: BorderRadius.circular(15)),
        elevation: 5,
        shadowColor: AppColor.fixColor.withOpacity(0.4),
      ),
      child: CustomText(
        text: "$text",

        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
