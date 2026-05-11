import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/shared/custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({super.key, required this.nameDoc, required this.nameJob});
  final String nameJob;
  final String nameDoc;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      width: 200,
      child: Card(
        color: Colors.white,
        child: ListTile(
          title: CustomText(
            text: this.nameDoc,
            fontSize: 15,
            color: AppColor.fixColor,
            fontWeight: FontWeight.bold,
          ),
          subtitle: CustomText(
            text: this.nameJob,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
    ;
  }
}
