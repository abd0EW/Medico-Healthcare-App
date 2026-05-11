import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Featured/auth/presenitation/cubit/auth_cubit.dart';
import 'package:flutter_medico/Featured/auth/presenitation/view/login_view.dart';
import 'package:flutter_medico/Featured/doctor_availability/presentaition/widget/custom_app_alerts.dart';
import 'package:flutter_medico/Featured/profile/presentition/cubit/profile_cubit.dart';
import 'package:flutter_medico/Featured/profile/presentition/cubit/profile_state.dart';
import 'package:flutter_medico/Featured/profile/presentition/view/profile_change_pass.dart';
import 'package:flutter_medico/Featured/profile/presentition/widget/custom_menuItem.dart';
import 'package:flutter_medico/shared/custom_text.dart';

class ProfileSetting extends StatelessWidget {
  const ProfileSetting({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthInitial) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const LoginView()),
            (route) => false,
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const CustomText(
            text: 'Settings',
            color: AppColor.fixColor,
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),

        body: Column(
          children: [
            ProfileMenuItem(
              icon: Icons.password_rounded,
              title: 'Change Password',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfileChangePassword(),
                ),
              ),
            ),
            ProfileMenuItem(
              icon: Icons.logout,
              title: 'Delete Account',
              onTap: () async {
                await context.read<AuthCubit>().deleteAccount();
              },
            ),
          ],
        ),
      ),
    );
  }
}
