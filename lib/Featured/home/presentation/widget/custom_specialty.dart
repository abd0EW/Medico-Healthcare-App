import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Featured/home/presentation/cubit/cubit/doctor_cubit.dart';
import 'package:flutter_medico/Featured/home/presentation/view/docotor_profile_view.dart';
import 'package:flutter_medico/Featured/home/presentation/widget/custom_card.dart';

class SpecialtyDoctorList extends StatefulWidget {
  final String specialtyName;
  const SpecialtyDoctorList({super.key, required this.specialtyName});

  @override
  State<SpecialtyDoctorList> createState() => _SpecialtyDoctorListState();
}

class _SpecialtyDoctorListState extends State<SpecialtyDoctorList> {
  @override
  void initState() {
    super.initState();
    // بنادي على الدكاترة حسب التخصص من الكيوبت
    context.read<DoctorCubit>().getDoctorspecialty(widget.specialtyName);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DoctorCubit, DoctorState>(
      builder: (context, state) {
        if (state is DoctorLoad) {
          return const SliverFillRemaining(
            child: Center(
              child: CupertinoActivityIndicator(color: AppColor.fixColor),
            ),
          );
        }

        if (state is DoctorFail) {
          return SliverFillRemaining(
            child: Center(child: Text(state.errorMessage)),
          );
        }

        if (state is DoctorSuccess) {
          List data;
          if (state.type == DoctorViewType.search) {
            data = state.searchDoctors ?? [];
          } else if (state.type == DoctorViewType.filter) {
            data = state.filteredDoctors ?? [];
          } else {
            data = state.filteredDoctors ?? [];
          }

          if (data.isEmpty) {
            return const SliverFillRemaining(
              child: Center(child: Text("No doctors found in this specialty")),
            );
          }

          return SliverPadding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final doctor = data[index]; // نستخدم القائمة الصحيحة هنا
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: CustomCard(
                    rating: doctor.rating,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DocotorProfileView(
                            imagePath: doctor.image,
                            id: doctor.idDoctor.toString(),
                            job: doctor.specialty,
                            nameDoc: doctor.name,
                            rating: doctor.rating.toString(),
                            experience: doctor.experienceYears.toString(),
                          ),
                        ),
                      );
                    },
                    experience: "${doctor.experienceYears}+ years experience",
                    imagePath: doctor.image,
                    jobName: doctor.specialty,
                    nameDoc: doctor.name,
                  ),
                );
              }, childCount: data.length),
            ),
          );
        }

        return const SliverFillRemaining(child: SizedBox.shrink());
      },
    );
  }
}
