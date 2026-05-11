import 'package:flutter/material.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/shared/custom_text.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class DoctorItem extends StatelessWidget {
  final FaIconData icon;
  final String? value;
  final String? label;
  final double? fontsize;

  const DoctorItem({
    super.key,
    required this.icon,
    this.value,
    this.label,
    this.fontsize,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: AppColor.bgColors,
          child: FaIcon(icon, color: AppColor.fixColor),
        ),
        const SizedBox(height: 8),
        CustomText(
          text: value ?? "",
          fontWeight: FontWeight.bold,
          fontSize: fontsize ?? 16,
        ),
        CustomText(
          text: label ?? "",
          fontWeight: FontWeight.bold,
          fontSize: fontsize ?? 16,
        ),
      ],
    );
  }
}
