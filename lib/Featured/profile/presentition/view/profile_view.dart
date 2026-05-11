import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Featured/auth/presenitation/view/login_view.dart';
import 'package:flutter_medico/Featured/doctor_availability/presentaition/widget/custom_app_alerts.dart';
import 'package:flutter_medico/Featured/profile/data/paient_model.dart';
import 'package:flutter_medico/Featured/profile/presentition/cubit/profile_cubit.dart';
import 'package:flutter_medico/Featured/profile/presentition/cubit/profile_state.dart';
import 'package:flutter_medico/Featured/profile/presentition/view/profile_setting.dart';
import 'package:flutter_medico/Featured/profile/presentition/view/profile_update.dart';
import 'package:flutter_medico/Featured/profile/presentition/widget/custom_menuItem.dart';
import 'package:flutter_medico/Featured/profile/presentition/widget/user_image.dart';
import 'package:flutter_medico/shared/custom_text.dart';
import 'package:image_picker/image_picker.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  File? imageUrl;
  String? oldImageUrl;
  bool isInit = false;
  String name = '';
  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();

    final pickedImage = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );

    if (pickedImage == null) return;

    setState(() {
      imageUrl = File(pickedImage.path);
      oldImageUrl = null;
    });
    await context.read<ProfileCubit>().updateProfileImage(imageUrl?.path ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      buildWhen: (previous, current) =>
          current is ProfileSuccess || current is ProfileLoading,
      builder: (context, state) {
        if (state is ProfileLoading) {
          return const Scaffold(
            body: Center(child: CupertinoActivityIndicator()),
          );
        }
        if (state is ProfileError) {
          return Scaffold(body: Center(child: Text(state.message)));
        }
        if (state is ProfileSuccess) {
          if (!isInit) {
            oldImageUrl = state.patientModel.image;
            name = state.patientModel.fullName ?? '';

            isInit = true;
          }

          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              title: const CustomText(
                text: 'My Profile',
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
                const SizedBox(height: 20),

                UserImage(
                  isEditable: true,
                  FileImage: imageUrl?.path,
                  oldImageUrl: imageUrl == null ? oldImageUrl : imageUrl?.path,
                  onTap: pickImage,
                ),
                const SizedBox(height: 15),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF9FAFF),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(35),
                        topRight: Radius.circular(35),
                      ),
                    ),
                    child: ListView(
                      children: [
                        const SizedBox(height: 20),
                        ProfileMenuItem(
                          icon: Icons.person_outline,
                          title: 'Profile',
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ProfileUpdate(),
                            ),
                          ),
                        ),

                        ProfileMenuItem(
                          icon: Icons.settings_outlined,
                          title: 'Settings',
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ProfileSetting(),
                            ),
                          ),
                        ),

                        ProfileMenuItem(
                          icon: Icons.logout,
                          title: 'Logout',
                          onTap: () {
                            AppAlerts.question(
                              context: context,
                              title: "Are you sure to Logout?",
                              message: " ",
                              onConfirm: () {
                                // Handle logout logic here
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }
        return SizedBox.shrink();
      },
    );
  }
}
