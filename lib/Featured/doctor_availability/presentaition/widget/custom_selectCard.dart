import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/shared/custom_text.dart';

class CustomSelectcard extends StatelessWidget {
  bool isSelected;
  String text;
  Color isColors;
  double? width;
  num? height;
  double? horizontal;
  double? vertical;
  CustomSelectcard({
    super.key,
    required this.isSelected,
    required this.text,
    required this.isColors,
    this.height,
    this.width,
    this.horizontal,
    this.vertical,
  });
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      width: width ?? 100,

      margin: EdgeInsets.symmetric(horizontal: horizontal ?? 6),
      padding: EdgeInsets.symmetric(vertical: vertical ?? 12),

      decoration: BoxDecoration(
        color: isColors,
        borderRadius: BorderRadius.circular(18),

        border: Border.all(
          color: isSelected ? AppColor.fixColor : Colors.grey.shade300,
          width: isSelected ? 1.4 : 1,
        ),

        boxShadow: [
          BoxShadow(
            color: isSelected
                ? AppColor.fixColor.withOpacity(0.25)
                : Colors.black.withOpacity(0.04),
            blurRadius: isSelected ? 12 : 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: CustomText(
            text: text,
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            color: isSelected ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }
}
