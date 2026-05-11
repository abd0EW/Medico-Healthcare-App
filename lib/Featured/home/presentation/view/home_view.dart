import 'dart:developer';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter_medico/Featured/home/presentation/widget/custom_icon.dart';
import 'package:flutter_medico/Featured/home/presentation/widget/custom_servcise.dart';
import 'package:flutter_medico/Featured/home/presentation/widget/custom_settingbtn.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Featured/home/presentation/cubit/cubit/doctor_cubit.dart';
import 'package:flutter_medico/Featured/home/presentation/view/docotor_profile_view.dart';
import 'package:flutter_medico/Featured/home/presentation/widget/custom_card.dart';
import 'package:flutter_medico/Featured/home/presentation/widget/custom_container.dart';
import 'package:flutter_medico/Featured/profile/presentition/cubit/profile_cubit.dart';
import 'package:flutter_medico/Featured/profile/presentition/cubit/profile_state.dart';
import 'package:flutter_medico/Featured/profile/presentition/view/profile_setting.dart';
import 'package:flutter_medico/shared/custom_text.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 90,
              pinned: true,
              floating: true,
              backgroundColor: Colors.white,
              elevation: 0,
              scrolledUnderElevation: 0,
              flexibleSpace: FlexibleSpaceBar(
                background: Padding(
                  padding: const EdgeInsets.only(top: 50),
                  child: BlocBuilder<ProfileCubit, ProfileState>(
                    buildWhen: (previous, current) =>
                        current is ProfileSuccess || current is ProfileLoading,
                    builder: (context, state) {
                      if (state is ProfileLoading) {
                        return const Center(
                          child: CupertinoActivityIndicator(),
                        );
                      }

                      if (state is ProfileSuccess) {
                        final patient = state.patientModel;

                        return Row(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white),
                              ),
                              child:
                                  patient.image != null &&
                                      patient.image!.isNotEmpty
                                  ? Image.file(
                                      File(patient.image!),
                                      fit: BoxFit.cover,
                                    )
                                  : const Icon(Icons.person, size: 30),
                            ),

                            const Gap(10),

                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const CustomText(
                                  text: "Hi, WelcomeBack",
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.fixColor,
                                ),

                                const Gap(2),

                                CustomText(
                                  text: patient.fullName ?? "Guest",
                                  fontSize: 17,
                                  fontWeight: FontWeight.lerp(
                                    FontWeight.w400,
                                    FontWeight.w700,
                                    0.5,
                                  ),
                                  color: Colors.black54,
                                ),
                              ],
                            ),

                            const Spacer(),

                            const SettingsButton(),
                          ],
                        );
                      }

                      return const SizedBox();
                    },
                  ),
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(18),

                  CustomText(
                    text: "Services",
                    fontSize: 20,
                    fontWeight: FontWeight.lerp(
                      FontWeight.w400,
                      FontWeight.w700,
                      0.5,
                    ),
                    color: AppColor.fixColor,
                  ),

                  const Gap(8),

                  const ServicesList(),
                  const Gap(10),

                  const CustomText(
                    text: "Top Doctor",
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppColor.fixColor,
                  ),

                  const Gap(20),
                ],
              ),
            ),

            BlocBuilder<DoctorCubit, DoctorState>(
              builder: (context, state) {
                if (state is DoctorLoad) {
                  return const SliverFillRemaining(
                    child: Center(
                      child: CupertinoActivityIndicator(
                        color: AppColor.fixColor,
                      ),
                    ),
                  );
                }

                if (state is DoctorFail) {
                  return SliverFillRemaining(
                    child: Center(child: CustomText(text: state.errorMessage)),
                  );
                }

                if (state is DoctorSuccess) {
                  final data = state.topDoctors;

                  return SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final doctor = data![index];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: CustomCard(
                          rating: doctor.rating,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DocotorProfileView(
                                  imagePath: doctor.image,
                                  id: doctor.idDoctor,
                                  job: doctor.specialty,
                                  nameDoc: doctor.name,
                                  rating: doctor.rating.toString(),
                                  experience: doctor.experienceYears.toString(),
                                ),
                              ),
                            );
                          },
                          experience: "${doctor.experienceYears}+ experience",
                          imagePath: doctor.image,
                          jobName: doctor.specialty,
                          nameDoc: doctor.name,
                        ),
                      );
                    }, childCount: data!.length > 4 ? 4 : data.length),
                  );
                }

                return const SliverToBoxAdapter(child: SizedBox.shrink());
              },
            ),
          ],
        ),
      ),
    );
  }
}
