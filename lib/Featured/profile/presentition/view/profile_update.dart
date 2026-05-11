import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_authBtn.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_geneder.dart';
import 'package:flutter_medico/Featured/auth/presenitation/widget/custom_text_field.dart';
import 'package:flutter_medico/Featured/profile/data/paient_model.dart';
import 'package:flutter_medico/Featured/profile/presentition/cubit/profile_cubit.dart';
import 'package:flutter_medico/Featured/profile/presentition/cubit/profile_state.dart';
import 'package:flutter_medico/Featured/profile/presentition/widget/user_image.dart';
import 'package:flutter_medico/shared/custom_text.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileUpdate extends StatefulWidget {
  const ProfileUpdate({super.key});

  @override
  State<ProfileUpdate> createState() => _ProfileUpdateState();
}

class _ProfileUpdateState extends State<ProfileUpdate> {
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _name = TextEditingController();
  bool isLoading = false;
  File? newImage;
  String? oldImageUrl;
  String genderValue = "";
  bool isInit = false;
  @override
  void dispose() {
    _email.dispose();
    _phone.dispose();
    _name.dispose();
    super.dispose();
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();

    final pickedImage = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );

    if (pickedImage == null) return;

    setState(() {
      newImage = File(pickedImage.path);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      buildWhen: (previous, current) =>
          current is ProfileUpdateSuccess || current is ProfileUpdateLoading,
      builder: (context, state) {
        if (state is ProfileLoading) {
          return const Scaffold(
            body: Center(child: CupertinoActivityIndicator()),
          );
        }

        if (state is ProfileSuccess) {
          if (!isInit) {
            _email.text = state.patientModel.email ?? "";
            _phone.text = state.patientModel.phoneNumber ?? "";
            _name.text = state.patientModel.fullName ?? "";
            genderValue = state.patientModel.gender ?? "";
            oldImageUrl = state.patientModel.image;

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
            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    const SizedBox(height: 20),

                    UserImage(
                      isEditable: true,
                      onTap: pickImage,

                      oldImageUrl: newImage != null
                          ? newImage!.path
                          : oldImageUrl,
                      FileImage: newImage?.path,
                    ),

                    const SizedBox(height: 30),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 20,
                      ),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(35),
                          topRight: Radius.circular(35),
                        ),
                      ),
                      child: Column(
                        children: [
                          CustomTextField(
                            controller: _name,
                            label: "Name",
                            color: AppColor.bgColors,
                          ),

                          CustomTextField(
                            controller: _email,
                            label: "Email",
                            color: AppColor.bgColors,
                          ),

                          CustomTextField(
                            controller: _phone,
                            label: "Phone",
                            color: AppColor.bgColors,
                          ),

                          const SizedBox(height: 20),

                          Row(
                            children: [
                              Expanded(
                                child: GenderContainer(
                                  title: "Male",
                                  isSelected: genderValue == "male",
                                  onTap: () =>
                                      setState(() => genderValue = "male"),
                                ),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: GenderContainer(
                                  title: "Female",
                                  isSelected: genderValue == "female",
                                  onTap: () =>
                                      setState(() => genderValue = "female"),
                                ),
                              ),
                            ],
                          ),

                          const Gap(20),

                          isLoading
                              ? const CupertinoActivityIndicator(
                                  color: AppColor.fixColor,
                                )
                              : SizedBox(
                                  width: 200,
                                  height: 55,
                                  child: CustomAuthbtn(
                                    text: "Update Profile",
                                    onPressed: () async {
                                      setState(() {
                                        isLoading = true;
                                      });
                                      FocusScope.of(context).unfocus();

                                      await context
                                          .read<ProfileCubit>()
                                          .updateProfile(
                                            PatientModel(
                                              fullName: _name.text,
                                              phoneNumber: _phone.text,
                                              gender: genderValue,
                                              email: _email.text,
                                              image: newImage != null
                                                  ? newImage!.path
                                                  : oldImageUrl,
                                            ),
                                          );
                                      setState(() {
                                        isLoading = false;
                                      });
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
          );
        }

        if (state is ProfileError) {
          return Scaffold(body: Center(child: Text(state.message)));
        }

        return const Scaffold(body: SizedBox.shrink());
      },
    );
  }
}
