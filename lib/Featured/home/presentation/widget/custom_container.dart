import 'package:flutter/material.dart';
import 'package:flutter_medico/Core/constans/color.dart';

class CustomContainer extends StatelessWidget {
  final String imagePath;
  const CustomContainer({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        height: 80,
        width: 102,

        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppColor.fixColor,
        ),

        child: Image.asset("${imagePath}", height: 70, width: 90),
      ),
    );
  }
}
