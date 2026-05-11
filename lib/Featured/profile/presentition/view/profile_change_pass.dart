import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Featured/auth/presenitation/cubit/auth_cubit.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_authBtn.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_snakBar.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_text_field.dart';
import 'package:flutter_medico/Featured/profile/presentition/cubit/profile_cubit.dart';
import 'package:flutter_medico/Featured/profile/presentition/cubit/profile_state.dart';
import 'package:flutter_medico/shared/custom_text.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileChangePassword extends StatefulWidget {
  const ProfileChangePassword({super.key});

  @override
  State<ProfileChangePassword> createState() => _ProfileChangePasswordState();
}

class _ProfileChangePasswordState extends State<ProfileChangePassword> {
  // controllers final عشان ميتغيروش
  final TextEditingController passwordController = TextEditingController();

  final TextEditingController confirmPasswordController =
      TextEditingController();

  final TextEditingController oldPasswordController = TextEditingController();

  // final أفضل
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool isPasswordVisible = true;
  bool isConfirmPasswordVisible = true;
  bool isOldPasswordVisible = true;

  // وفر object creation كل rebuild
  final supabase = Supabase.instance.client;

  @override
  void dispose() {
    // مهم جدًا لتجنب memory leak
    passwordController.dispose();
    confirmPasswordController.dispose();
    oldPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // بدل ما يجيب instance كل rebuild
    final email = supabase.auth.currentUser?.email ?? '';

    return Scaffold(
      // const optimization
      backgroundColor: Colors.white,

      appBar: AppBar(
        centerTitle: true,

        // const لو CustomText constructor const
        title: const CustomText(
          text: 'Change Password',
          color: AppColor.fixColor,
          fontSize: 24,
          fontWeight: FontWeight.w600,
        ),

        // ثابت
        backgroundColor: Colors.transparent,

        // ثابت
        elevation: 0,

        // const optimization
        iconTheme: const IconThemeData(color: AppColor.fixColor),
      ),

      // rebuild هيحصل بس مع تغير state من bloc
      body: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is ProfileUpdateSuccess) {
            CustomSnak.show(
              context,
              "Password updated successfully",
              Colors.green,
            );

            Navigator.pop(context);
          }
        },

        builder: (context, state) {
          return Padding(
            // const optimization
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

            child: SingleChildScrollView(
              child: Column(
                children: [
                  CustomTextField(
                    controller: oldPasswordController,
                    label: 'Old Password',
                    hintText: "*******",

                    // rebuild طبيعي بسبب setState
                    isPassword: isOldPasswordVisible,

                    color: AppColor.bgColors,

                    suffixIcon: IconButton(
                      icon: Icon(
                        isOldPasswordVisible
                            ? Icons.visibility_off
                            : Icons.visibility,

                        color: AppColor.fixColor,
                      ),

                      // rebuild للصفحة كلها
                      // الأفضل بعدين تعمل widget منفصلة للpassword field
                      onPressed: () => setState(() {
                        isOldPasswordVisible = !isOldPasswordVisible;
                      }),
                    ),
                  ),

                  // const optimization
                  const Gap(10),

                  Align(
                    alignment: Alignment.centerRight,

                    child: InkWell(
                      onTap: () async {
                        // print يفضل يتشال release
                        debugPrint("Email for reset: $email");

                        await context.read<AuthCubit>().resetPassword(email);
                      },

                      child: const Text(
                        "Forgot Password?",

                        // const optimization
                        style: TextStyle(
                          color: AppColor.fixColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  // const optimization
                  const Gap(20),

                  // const optimization
                  const Divider(),

                  // const optimization
                  const Gap(20),

                  Form(
                    key: formKey,

                    child: Column(
                      children: [
                        CustomTextField(
                          controller: passwordController,
                          label: 'New Password',
                          hintText: "*******",

                          isPassword: isPasswordVisible,

                          color: AppColor.bgColors,

                          suffixIcon: IconButton(
                            icon: Icon(
                              isPasswordVisible
                                  ? Icons.visibility_off
                                  : Icons.visibility,

                              color: AppColor.fixColor,
                            ),

                            // rebuild كامل للصفحة
                            onPressed: () => setState(() {
                              isPasswordVisible = !isPasswordVisible;
                            }),
                          ),
                        ),

                        // const optimization
                        const Gap(20),

                        CustomTextField(
                          controller: confirmPasswordController,

                          label: 'Confirm New Password',
                          hintText: "*******",

                          isPassword: isConfirmPasswordVisible,

                          color: AppColor.bgColors,

                          suffixIcon: IconButton(
                            icon: Icon(
                              isConfirmPasswordVisible
                                  ? Icons.visibility_off
                                  : Icons.visibility,

                              color: AppColor.fixColor,
                            ),

                            onPressed: () => setState(() {
                              isConfirmPasswordVisible =
                                  !isConfirmPasswordVisible;
                            }),
                          ),
                        ),

                        // const optimization
                        const Gap(30),

                        SizedBox(
                          width: double.infinity,
                          height: 55,

                          child: state is ProfileUpdateLoading
                              ? const Center(
                                  // const optimization
                                  child: CupertinoActivityIndicator(
                                    color: AppColor.fixColor,
                                  ),
                                )
                              : CustomAuthbtn(
                                  text: "Change Password",

                                  onPressed: () {
                                    FocusScope.of(context).unfocus();

                                    if (passwordController.text !=
                                        confirmPasswordController.text) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            "new passwords do not match",
                                          ),

                                          backgroundColor: Colors.red,
                                        ),
                                      );

                                      return;
                                    }

                                    if (passwordController.text.length < 6) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            "short password, must be at least 6 characters",
                                          ),
                                        ),
                                      );

                                      return;
                                    }

                                    context.read<ProfileCubit>().updatePassword(
                                      passwordController.text,
                                    );
                                  },
                                ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
