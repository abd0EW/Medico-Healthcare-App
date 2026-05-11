import 'dart:typed_data';

import 'package:flutter_medico/Core/service/profile_service.dart';
import 'package:flutter_medico/Featured/auth/data/user_model.dart';
import 'package:flutter_medico/Featured/profile/data/paient_model.dart';

abstract class RepoPatient {
  Future<void> CreateProfile({required PatientModel patient});
  Future<PatientModel> getData();
  Future<PatientModel> updateDate(PatientModel patient);
  Future<void> updateImage(String image);
  Future<void> updatePassword(String password);
}

class RepoGetPatient extends RepoPatient {
  final ProfileService profileService;
  RepoGetPatient(this.profileService);
  @override
  Future<PatientModel> getData() async {
    final response = await profileService.getProfile();

    return response;
  }

  @override
  Future<PatientModel> updateDate(PatientModel patient) {
    final response = profileService.updataProfiel(patient);
    return response;
  }

  @override
  Future<void> updateImage(String image) async {
    await profileService.updataProfielImage(image);
  }

  @override
  Future<void> CreateProfile({required PatientModel patient}) async {
    await profileService.createProfile(patient);
  }

  @override
  Future<void> updatePassword(String password) async {
    await profileService.updataPassword(password);
  }
}
