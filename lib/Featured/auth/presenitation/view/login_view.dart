import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Featured/auth/presenitation/cubit/auth_cubit.dart';
import 'package:flutter_medico/Featured/auth/presenitation/view/sign_up_view.dart';
import 'package:flutter_medico/Featured/auth/presenitation/view/update_view.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_authBtn.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_glass.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_snakBar.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_text_field.dart';
import 'package:flutter_medico/Featured/profile/presentition/cubit/profile_cubit.dart';
import 'package:flutter_medico/Featured/profile/presentition/cubit/profile_state.dart';
import 'package:flutter_medico/root.dart';
import 'package:flutter_medico/shared/custom_text.dart';
import 'package:flutter_medico/supabase/supabase_excepitions.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginView> {
  bool loading = false;
  @override
  void initState() {
    super.initState();
    Supabase.instance.client.auth.onAuthStateChange.listen((data) {
      if (data.event == AuthChangeEvent.passwordRecovery) {
        // لو اللينك بتاع الباسورد اشتغل، انقله للصفحة اللي هيغير فيها
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => UpdatePasswordView()),
        );
      }
    });
  }

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isObscure = true;
  final AppColor colors = AppColor();

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listenWhen: (previous, current) =>
          current is AuthSuccess || current is AuthLoading,
      listener: (context, state) {
        if (state is AuthSuccess) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => Root()),
            (route) => false,
          );
        } else if (state is AuthError) {
          CustomSnak.show(context, state.message, AppColor.bgColors);
        }
      },
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColor.bgColors, AppColor.fixColor],
            ),
          ),
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 100,
                pinned: true,
                backgroundColor: Colors.transparent, // شفاف عشان الخلفية تبان
                elevation: 0,

                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: true,
                  title: CustomText(
                    text: 'Login',
                    fontSize: 18,
                    color: AppColor.fixColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 13),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Gap(20),
                      CustomText(
                        text: "Welcome",
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppColor.fixColor,
                      ),
                      const Gap(5),
                      CustomText(
                        text: "Sign in to continue",
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                      const Gap(40),

                      // استخدام الـ Glass Container هنا
                      GlassContainer(
                        child: Column(
                          children: [
                            CustomTextField(
                              controller: _emailController,
                              label: "Email",
                              hintText: "example@example.com",
                            ),
                            const Gap(20),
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
                                onPressed: () =>
                                    setState(() => _isObscure = !_isObscure),
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () async {
                                  await context.read<AuthCubit>().resetPassword(
                                    _emailController.text,
                                  );
                                  CustomSnak.show(
                                    context,
                                    "Go to email",
                                    AppColor.bgColors,
                                  );
                                },
                                child: Text(
                                  "Forgot Password?",
                                  style: TextStyle(color: AppColor.fixColor),
                                ),
                              ),
                            ),
                            const Gap(20),

                            loading
                                ? CupertinoActivityIndicator()
                                : SizedBox(
                                    width: double.infinity,
                                    height: 55,
                                    child: CustomAuthbtn(
                                      text: "Login",

                                      onPressed: () async {
                                        setState(() => loading = true);
                                        await context.read<AuthCubit>().login(
                                          _emailController.text,
                                          _passwordController.text,
                                        );
                                        setState(() => loading = false);
                                      },
                                    ),
                                  ),
                            const Gap(20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text("New here? "),
                                GestureDetector(
                                  onTap: () => Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => SignUpView(),
                                    ),
                                    (route) => false,
                                  ),
                                  child: Text(
                                    "Create Account",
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

//import 'package:flutter/material.dart';
