import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Featured/home/presentation/widget/custom_doctorState.dart';
import 'package:flutter_medico/shared/custom_info.dart';
import 'package:flutter_medico/shared/custom_text.dart';

class CustomCard extends StatelessWidget {
  final String imagePath;
  final String nameDoc;
  final String jobName;
  final String rating;
  final String experience;
  final void Function()? onTap;

  const CustomCard({
    super.key,
    required this.experience,
    required this.imagePath,
    required this.jobName,
    required this.rating,
    required this.nameDoc,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: const [
              BoxShadow(color: Colors.white, blurRadius: 20, spreadRadius: 2),
            ],
          ),
          width: double.infinity,
          height: 120,
          child: Card(
            color: AppColor.bgColors,
            elevation: 0,
            child: Row(
              children: [
                const Gap(8), // 3. الـ Gap ثابت دايماً فخلوه const
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      clipBehavior: Clip.antiAlias,
                      child: CachedNetworkImage(
                        imageUrl: imagePath,
                        placeholder: (context, url) =>
                            CupertinoActivityIndicator(
                              color: AppColor.fixColor,
                            ),
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.error), // const هنا
                        fit: BoxFit.cover,
                        memCacheHeight: 70, // ممتاز إنك حاطط دول للأداء
                        memCacheWidth: 60,
                      ),
                    ),
                  ],
                ),
                const Gap(20), // const هنا
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 4. شيل الـ const اللي كانت هنا
                      const Gap(3), // const هنا
                      CustomInfo(nameDoc: nameDoc, nameJob: jobName),
                      DoctorStatRow(rating: rating),
                      const Gap(1), // const هنا
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
