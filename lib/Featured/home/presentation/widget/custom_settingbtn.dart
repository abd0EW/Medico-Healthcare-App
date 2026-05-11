import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_medico/Featured/profile/presentition/view/profile_setting.dart';

class SettingsButton extends StatelessWidget {
  const SettingsButton();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 45,
      height: 45,
      decoration: const BoxDecoration(
        color: Color(0xFFDDE3FA),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ProfileSetting()),
        ),
        icon: const Icon(
          Icons.settings_outlined,
          color: Color(0xFF3F51B5),
          size: 24,
        ),
      ),
    );
  }
}
