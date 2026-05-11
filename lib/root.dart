import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Featured/doctor_availability/presentaition/view/all_doctor_view.dart';
import 'package:flutter_medico/Featured/calender/presentation/view/Appointments_view.dart';
import 'package:flutter_medico/Featured/home/presentation/view/home_view.dart';
import 'package:flutter_medico/Featured/profile/presentition/view/profile_view.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  // استخدام PageController للتحكم في التنقل بين الصفحات
  final PageController controller = PageController();
  int indexScreen = 0;

  final List<Widget> screens = const [
    HomeView(),
    AllDoctorView(),
    AppointmentsView(),
    ProfileView(),
  ];

  // دالة مسؤولة عن تغيير الصفحة عند الضغط على الأيقونة
  void _onItemTapped(int index) {
    setState(() {
      indexScreen = index;
    });
    controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 100),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: PageView(
        controller: controller,
        onPageChanged: (index) {
          setState(() => indexScreen = index);
        },
        children: screens,
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(16, 0, 16, 20),
        child: Container(
          height: 70,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: AppColor.fixColor.withOpacity(
                  0.60,
                ), // ظل خفيف جداً للأرضية
                blurRadius: 0,
                spreadRadius: 0,
                offset: const Offset(0, 0),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // داخل الـ Row في الـ bottomNavigationBar
              _buildNavItem(Icons.home_outlined, 0), // الرئيسية
              _buildNavItem(
                Icons.person_search_outlined,
                1,
              ), // استكشاف الأطباء (بدل الشات)
              _buildNavItem(Icons.calendar_month_outlined, 2), // المواعيد
              _buildNavItem(Icons.person_outline, 3), // الملف الشخصي
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    return IconButton(
      icon: Icon(
        icon,
        color: indexScreen == index
            ? Colors.white
            : Colors.white.withOpacity(0.5),
        size: indexScreen == index ? 32 : 28, // تكبير الأيقونة المختارة قليلاً
      ),
      onPressed: () => _onItemTapped(index),
    );
  }
}
