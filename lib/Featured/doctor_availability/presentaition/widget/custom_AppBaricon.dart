import 'package:flutter/material.dart';
import 'package:flutter_medico/Core/constans/color.dart';

class AppBarIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const AppBarIcon({super.key, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColor.bgColors,
            shape: BoxShape.circle,
            border: Border.all(color: AppColor.bgColors),
          ),
          child: Icon(icon, size: 20, color: AppColor.fixColor),
        ),
      ),
    );
  }
}
