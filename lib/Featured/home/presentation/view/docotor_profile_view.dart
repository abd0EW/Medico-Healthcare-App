import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Featured/doctor_availability/presentaition/view/calender_view.dart';
import 'package:flutter_medico/shared/custom_doctorImage.dart';
import 'package:flutter_medico/Featured/home/presentation/widget/custom_icon.dart';
import 'package:flutter_medico/shared/cusotm_btn.dart';
import 'package:flutter_medico/shared/custom_info.dart';
import 'package:flutter_medico/shared/custom_text.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class DocotorProfileView extends StatelessWidget {
  final String imagePath;
  final String nameDoc;
  final String job;
  final String rating;
  final String experience;
  final id;

  const DocotorProfileView({
    super.key,
    required this.imagePath,

    required this.job,
    required this.nameDoc,
    required this.rating,
    required this.experience,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: CustomText(
          text: "Doctor Info",
          color: AppColor.fixColor,
          fontSize: 22,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        children: [
          DoctorHeaderImage(imagePath: imagePath, disfavo: false),
          Row(
            children: [
              CustomText(
                text: nameDoc,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              const Spacer(),
              CustomText(
                text: rating,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              Icon(Icons.star, color: Colors.amber),
            ],
          ),
          CustomText(text: job, fontSize: 16, fontWeight: FontWeight.w600),
          const Gap(10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const DoctorItem(
                icon: FontAwesomeIcons.person,
                value: "100",
                label: "patients",
              ),
              DoctorItem(
                icon: FontAwesomeIcons.star,
                value: rating,
                label: "rating",
              ),
              DoctorItem(
                icon: FontAwesomeIcons.checkSquare,
                value: experience,
                label: "experience",
              ),
            ],
          ),
        ],
      ),
      bottomSheet: Container(
        color: Colors.white,
        height: 80,
        width: double.infinity,
        child: Column(
          children: [
            CustomMainButton(
              text: "Book Appointment",
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      CalenderView(image: imagePath, doctorid: id),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
