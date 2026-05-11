import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Featured/home/presentation/cubit/cubit/doctor_cubit.dart';
import 'package:flutter_medico/Featured/home/presentation/widget/custom_specialty.dart';
import 'package:flutter_medico/shared/custom_text.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AllDoctorView extends StatefulWidget {
  const AllDoctorView({super.key});

  @override
  State<AllDoctorView> createState() => _AllDoctorViewState();
}

class _AllDoctorViewState extends State<AllDoctorView> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          backgroundColor: Colors.white,

          appBar: AppBar(
            automaticallyImplyLeading: false,
            toolbarHeight: 100,
            elevation: 0,
            scrolledUnderElevation: 0,
            backgroundColor: Colors.white,

            titleSpacing: 15,

            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomText(
                  text: "Doctors",
                  color: Color(0xff3E69FE),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),

                const Gap(12),

                Material(
                  elevation: 2,
                  shadowColor: Colors.black12,
                  borderRadius: BorderRadius.circular(40),
                  child: SizedBox(
                    height: 48,
                    child: TextField(
                      onSubmitted: (_) {
                        FocusScope.of(context).nextFocus();
                      },
                      onChanged: (value) async {
                        context.read<DoctorCubit>().searchDoctors(value);
                      },
                      cursorColor: const Color(0xff3E69FE),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,

                        hintText: "Search doctor...",
                        hintStyle: const TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),

                        prefixIcon: Icon(
                          Icons.search,
                          color: AppColor.fixColor,
                        ),

                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 12,
                        ),

                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(40),
                          borderSide: const BorderSide(color: Colors.white),
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(40),
                          borderSide: BorderSide(
                            color: AppColor.fixColor,
                            width: 1,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(70),
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 10,
                  right: 10,
                  bottom: 10,
                  top: 8,
                ),
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                    color: const Color(0xffF5F7FB),
                    borderRadius: BorderRadius.circular(30),
                  ),

                  child: const TabBar(
                    dividerColor: Colors.transparent,
                    indicatorSize: TabBarIndicatorSize.tab,

                    indicator: BoxDecoration(
                      color: Color(0xff3E69FE),
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),

                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.grey,

                    labelStyle: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),

                    tabs: [
                      Tab(
                        icon: FaIcon(FontAwesomeIcons.tooth),
                        text: "Dentist",
                      ),

                      Tab(
                        icon: FaIcon(FontAwesomeIcons.heartPulse),
                        text: "Cardiology",
                      ),

                      Tab(
                        icon: FaIcon(FontAwesomeIcons.personRunning),
                        text: "Physio",
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          body: const TabBarView(
            physics: BouncingScrollPhysics(),
            children: [
              CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                    sliver: SpecialtyDoctorList(specialtyName: "Dentist"),
                  ),
                ],
              ),

              CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                    sliver: SpecialtyDoctorList(specialtyName: "Cardiologist"),
                  ),
                ],
              ),

              CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                    sliver: SpecialtyDoctorList(specialtyName: "Physiotherapy"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
