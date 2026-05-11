import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Featured/auth/presenitation/view/login_view.dart';
import 'package:flutter_medico/main.dart';
import 'package:flutter_medico/root.dart';
import 'package:flutter_medico/shared/custom_text.dart';
import 'package:lottie/lottie.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  void _navigateToNext() async {
    await Future.delayed(const Duration(seconds: 4));

    final session = Supabase.instance.client.auth.currentSession;

    if (session == null) {
      _goToLogin();
    } else {
      // 3. فحص هل المستخدم موجود في جدول الـ Patients
      try {
        final data = await Supabase.instance.client
            .from('Patients')
            .select('id_patient')
            .eq('id_patient', session.user.id)
            .maybeSingle();

        if (data != null && mounted) {
          _goToRoot();
        } else {
          await Supabase.instance.client.auth.signOut();
          _goToLogin();
        }
      } catch (e) {
        _goToLogin();
      }
    }
  }

  void _goToLogin() {
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginView()),
      );
    }
  }

  void _goToRoot() {
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Root()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.fixColor,
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            LottieBuilder.asset("asset/Doctor.json", width: 300),
            const Gap(20),
            CustomText(
              text: "Health & Care",
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
            const Gap(5),
            CustomText(
              text: "Health First",
              color: Colors.white.withOpacity(0.8),
              fontSize: 16,
            ),
          ],
        ),
      ),
    );
  }
}
