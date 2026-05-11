import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_medico/Featured/home/presentation/widget/custom_icon.dart';
import 'package:flutter_medico/Featured/profile/presentition/view/profile_setting.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ServicesList extends StatelessWidget {
  const ServicesList();
  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          DoctorItem(
            icon: FontAwesomeIcons.personRunning,
            value: "Physiotherapy",
            fontsize: 14,
          ),
          Gap(50),
          DoctorItem(
            icon: FontAwesomeIcons.heartPulse,
            value: "Cardiology",
            fontsize: 14,
          ),
          Gap(50),
          DoctorItem(
            icon: FontAwesomeIcons.tooth,
            value: "Dentistry",
            fontsize: 14,
          ),
        ],
      ),
    );
  }
}
