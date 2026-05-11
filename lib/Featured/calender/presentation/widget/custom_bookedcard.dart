import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/shared/cusotm_btn.dart';

class CustomBookedcard extends StatelessWidget {
  final String image;
  final String name;
  final String job;
  final String day;
  final String start;
  void Function()? onPressed;

  CustomBookedcard({
    super.key,
    required this.onPressed,
    required this.image,
    required this.name,
    required this.job,
    required this.day,
    required this.start,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Container(
        width: 330,
        height: 255,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColor.bgColors, // نفس لون الفيجما
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 130,
                  height: 120,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(80),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: image,
                    fit: BoxFit.fill,
                    placeholder: (context, url) =>
                        CupertinoActivityIndicator(color: AppColor.fixColor),
                    errorWidget: (context, url, error) => Icon(Icons.error),
                  ),
                ),

                Gap(10),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        name,
                        style: TextStyle(
                          fontSize: 20,
                          color: AppColor.fixColor,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(job, style: const TextStyle(fontSize: 15)),

                      const SizedBox(height: 6),
                    ],
                  ),
                ),
              ],
            ),
            Gap(10),
            Row(
              children: [
                Card(
                  color: Colors.white,
                  child: Row(
                    children: [
                      Gap(10),
                      Icon(
                        Icons.calendar_month,
                        size: 20,
                        color: AppColor.fixColor,
                      ),
                      Gap(5),
                      Text(
                        day,
                        style: TextStyle(
                          fontSize: 17,
                          color: AppColor.fixColor,
                        ),
                      ),
                      Gap(20),
                    ],
                  ),
                ),
                Spacer(),
                Card(
                  child: Row(
                    children: [
                      Gap(20),
                      Icon(
                        Icons.access_time,
                        size: 17,
                        color: AppColor.fixColor,
                      ),
                      Gap(4),
                      Text(
                        start,
                        style: TextStyle(
                          fontSize: 17,
                          color: AppColor.fixColor,
                        ),
                      ),
                      Gap(20),
                    ],
                  ),
                ),
              ],
            ),
            Gap(10),
            CustomMainButton(text: "Cancel Booked", onPressed: onPressed),
          ],
        ),
      ),
    );
  }
}
