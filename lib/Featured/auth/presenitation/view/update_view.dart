import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Featured/auth/presenitation/cubit/auth_cubit.dart';
import 'package:flutter_medico/Featured/auth/presenitation/view/login_view.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_authBtn.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_glass.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_snakBar.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_text_field.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;

class UpdatePasswordView extends StatefulWidget {
  const UpdatePasswordView({super.key});

  @override
  State<UpdatePasswordView> createState() => _UpdatePasswordScreenState();
}

class _UpdatePasswordScreenState extends State<UpdatePasswordView> {
  TextEditingController passwordController = TextEditingController();
  bool _isLoading = false;

  final Color fixColor = const Color(0xff3E69FE);
  final Color bgColors = const Color(0xffCAD6FF);
  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listenWhen: (previous, current) =>
          current is AuthSuccess ||
          current is AuthLoading ||
          current is AuthError,
      listener: (context, state) {
        if (state is AuthSuccess) {
          if (mounted) {
            CustomSnak.show(
              context,
              "Password updated successfully!",
              AppColor.bgColors,
            );

            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => LoginView()),
              (route) => false,
            );
          }
        }
        if (state is AuthError) {
          setState(() {
            _isLoading = false;
          });
          CustomSnak.show(context, state.message, AppColor.bgColors);
        }
      },
      child: Scaffold(
        backgroundColor: bgColors, // لون الخلفية اللي بعته
        body: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [bgColors, AppColor.fixColor],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 80),
                const Text(
                  "Update\nPassword",
                  style: TextStyle(
                    color: AppColor.fixColor,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Enter your new password below",
                  style: TextStyle(color: Colors.black54, fontSize: 16),
                ),
                const SizedBox(height: 40),

                // تصميم الـ Container الزجاجي زي اللي في الصورة
                GlassContainer(
                  child: Column(
                    children: [
                      CustomTextField(
                        controller: passwordController,
                        label: "New Password",
                        hintText: "***********",
                      ),
                      const SizedBox(height: 25),

                      SizedBox(
                        width: double.infinity,
                        height: 55,

                        child: _isLoading
                            ? const CupertinoActivityIndicator(
                                color: AppColor.fixColor,
                              )
                            : CustomAuthbtn(
                                text: "Update Now",
                                onPressed: () async {
                                  setState(() {
                                    _isLoading = true;
                                  });
                                  await context
                                      .read<AuthCubit>()
                                      .updatePassword(passwordController.text);
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
