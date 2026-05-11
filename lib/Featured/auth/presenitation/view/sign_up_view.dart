import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Featured/auth/presenitation/cubit/auth_cubit.dart';
import 'package:flutter_medico/Featured/auth/presenitation/view/login_view.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_authBtn.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_geneder.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_glass.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_snakBar.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_text_field.dart';
import 'package:flutter_medico/Featured/profile/data/paient_model.dart';
import 'package:flutter_medico/shared/custom_text.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<SignUpView> {
  // موجود عندك بالفعل
  bool loading = false;

  // final optimization
  final TextEditingController _emailController = TextEditingController();

  // final optimization
  final TextEditingController _passwordController = TextEditingController();

  // final optimization
  final TextEditingController _nameController = TextEditingController();

  // final optimization
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  // final optimization
  final TextEditingController _phoneNumberController = TextEditingController();

  // final optimization
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();

  bool _isObscure = true;
  bool _isObscureConfirm = true;

  // شيلنا AppColor()
  // object creation optimization
  // final AppColor colors = AppColor();

  String male = "Male";

  String? gender;

  @override
  void dispose() {
    // memory leak prevention
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _confirmPasswordController.dispose();
    _phoneNumberController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      // rebuild optimization
      listenWhen: (previous, current) =>
          current is AuthSuccess ||
          current is AuthLoading ||
          current is AuthError,

      listener: (context, state) {
        if (state is AuthSuccess) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              // const optimization
              builder: (context) => const LoginView(),
            ),
            (route) => false,
          );
        } else if (state is AuthError) {
          // بدل print
          debugPrint(state.message);

          CustomSnak.show(context, state.message, AppColor.bgColors);
        }
      },

      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            // const optimization
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,

              colors: [AppColor.bgColors, AppColor.fixColor],
            ),
          ),

          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 60,

                pinned: false,

                backgroundColor: Colors.transparent,

                elevation: 0,

                floating: true,

                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: true,

                  title: const CustomText(
                    // const optimization
                    text: 'SignUp',
                    fontSize: 18,
                    color: AppColor.fixColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  // const optimization
                  padding: const EdgeInsets.symmetric(horizontal: 13),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      // const optimization
                      const Gap(0),

                      const CustomText(
                        // const optimization
                        text: "New Account",
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppColor.fixColor,
                      ),

                      // const optimization
                      const Gap(10),

                      Form(
                        key: _globalKey,

                        child: GlassContainer(
                          child: Column(
                            children: [
                              CustomTextField(
                                controller: _nameController,

                                label: "Name",

                                hintText: "my_name",
                              ),

                              // const optimization
                              const Gap(10),

                              CustomTextField(
                                controller: _emailController,

                                label: "Email",

                                hintText: "example@example.com",
                              ),

                              CustomTextField(
                                controller: _phoneNumberController,

                                label: "Phone Number",

                                hintText: "010*******",
                              ),

                              // const optimization
                              const Gap(10),

                              CustomTextField(
                                controller: _passwordController,

                                label: "Password",

                                hintText: "********",

                                isPassword: _isObscure,

                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _isObscure
                                        ? Icons.visibility_off
                                        : Icons.visibility,

                                    color: AppColor.fixColor,
                                  ),

                                  // rebuild طبيعي
                                  onPressed: () =>
                                      setState(() => _isObscure = !_isObscure),
                                ),
                              ),

                              // const optimization
                              const Gap(10),

                              CustomTextField(
                                controller: _confirmPasswordController,

                                label: "Confirm Password",

                                hintText: "********",

                                isPassword: _isObscureConfirm,

                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _isObscureConfirm
                                        ? Icons.visibility_off
                                        : Icons.visibility,

                                    color: AppColor.fixColor,
                                  ),

                                  // rebuild طبيعي
                                  onPressed: () => setState(
                                    () =>
                                        _isObscureConfirm = !_isObscureConfirm,
                                  ),
                                ),
                              ),

                              // const optimization
                              const Gap(8),

                              const Text(
                                "Gender",

                                style: TextStyle(
                                  fontWeight: FontWeight.bold,

                                  fontSize: 16,
                                ),
                              ),

                              // const optimization
                              const Gap(8),

                              Row(
                                children: [
                                  Expanded(
                                    child: GenderContainer(
                                      title: "Male",

                                      isSelected: gender == "male",

                                      // rebuild طبيعي
                                      onTap: () =>
                                          setState(() => gender = "male"),
                                    ),
                                  ),

                                  // const optimization
                                  const SizedBox(width: 15),

                                  Expanded(
                                    child: GenderContainer(
                                      title: "Female",

                                      isSelected: gender == "female",

                                      onTap: () =>
                                          setState(() => gender = "female"),
                                    ),
                                  ),
                                ],
                              ),

                              // const optimization
                              const Gap(20),

                              loading
                                  ? const CupertinoActivityIndicator()
                                  : SizedBox(
                                      width: double.infinity,

                                      height: 55,

                                      child: CustomAuthbtn(
                                        text: "Sign Up",

                                        onPressed: () async {
                                          // rebuild loading
                                          setState(() => loading = true);

                                          if (_globalKey.currentState!
                                              .validate()) {
                                            if (_passwordController.text !=
                                                _confirmPasswordController
                                                    .text) {
                                              CustomSnak.show(
                                                context,
                                                "Passwords do not match",
                                                Colors.red,
                                              );

                                              return;
                                            }

                                            if (gender == null) {
                                              CustomSnak.show(
                                                context,
                                                "Please select your gender",
                                                Colors.red,
                                              );

                                              return;
                                            }

                                            final patient = PatientModel(
                                              password: _passwordController.text
                                                  .trim(),

                                              fullName: _nameController.text
                                                  .trim(),

                                              phoneNumber:
                                                  _phoneNumberController.text
                                                      .trim(),

                                              gender: gender ?? "Male",

                                              email: _emailController.text
                                                  .trim(),
                                            );

                                            await context
                                                .read<AuthCubit>()
                                                .signUp(
                                                  patient: patient,

                                                  email: _emailController.text
                                                      .trim(),

                                                  password: _passwordController
                                                      .text
                                                      .trim(),
                                                );

                                            // rebuild loading
                                            setState(() => loading = false);
                                          }
                                        },
                                      ),
                                    ),

                              // const optimization
                              const Gap(20),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,

                                children: [
                                  // const optimization
                                  const Text("OR? "),

                                  GestureDetector(
                                    onTap: () => Navigator.pushAndRemoveUntil(
                                      context,

                                      MaterialPageRoute(
                                        // const optimization
                                        builder: (context) => const LoginView(),
                                      ),

                                      (route) => false,
                                    ),

                                    child: const Text(
                                      "Sign in",

                                      style: TextStyle(
                                        color: AppColor.fixColor,

                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      // const optimization
                      const Gap(100),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
