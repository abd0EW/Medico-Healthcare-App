import 'package:flutter/material.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/shared/custom_text.dart';

class DoctorStatRow extends StatelessWidget {
  final String rating;

  const DoctorStatRow({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 60,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColor.fixColor,
            borderRadius: BorderRadius.circular(20),
          ),
          // هنا CustomText لو الـ Constructor بتاعه const تقدر تحطها
          child: const CustomText(
            text: "Info",
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        const Spacer(), // دي أساسية وممتازة للأداء

        Container(
          width: 60,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              // الأيقونة ثابتة دايماً، لازم تكون const
              const Icon(Icons.star, color: AppColor.fixColor, size: 20),

              const SizedBox(width: 4), // ثابتة

              CustomText(
                text:
                    rating, // دي متغيرة فمش هينفع نحط const للـ CustomText كله
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColor.fixColor,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
