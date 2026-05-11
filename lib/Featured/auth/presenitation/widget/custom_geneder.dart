import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_medico/Core/constans/color.dart';

class GenderContainer extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const GenderContainer({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60, // نفس ارتفاع الـ TextField تقريباً
        decoration: BoxDecoration(
          // بنستخدم نفس لون الـ CustomTextField بتاعك
          color: isSelected
              ? AppColor.bgColors
              // لون أغمق شوية لو مختارينه
              : Colors.blue.shade50.withOpacity(0.7),
          borderRadius: BorderRadius.circular(35),
          border: isSelected
              ? Border.all(
                  color: Colors.blue,
                  width: 2,
                ) // بوردر بسيط لو مختارين
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              title == "Male" ? Icons.male : Icons.female,
              color: isSelected ? Colors.blue : Colors.black54,
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? Colors.blue : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
