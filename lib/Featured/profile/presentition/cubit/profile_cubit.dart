import 'dart:io';
import 'dart:typed_data';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_medico/Featured/auth/data/user_model.dart';
import 'package:flutter_medico/Featured/profile/data/paient_model.dart';
import 'package:flutter_medico/Featured/profile/presentition/cubit/profile_state.dart';
import 'package:flutter_medico/Featured/profile/data/repo_patient.dart';

class ProfileCubit extends Cubit<ProfileState> {
  RepoPatient repoPatient;

  ProfileCubit(this.repoPatient) : super(ProfileLoading());
  Future<void> fetchProfile() async {
    try {
      final user = await repoPatient.getData();
      emit(ProfileSuccess(patientModel: user));
    } catch (e) {
      emit(ProfileError("${e.toString()}"));
    }
  }

  Future<void> updateProfile(PatientModel patient) async {
    try {
      await repoPatient.updateDate(patient);
      await fetchProfile();
    } catch (e) {
      emit(ProfileError("${e.toString()}"));
    }
  }

  Future<void> updatePassword(String password) async {
    try {
      emit(ProfileLoading());
      await repoPatient.updatePassword(password);

      emit(ProfileUpdateSuccess());
    } catch (e) {
      emit(ProfileError("${e.toString()}"));
    }
  }

  Future<void> updateProfileImage(String Image) async {
    try {
      await repoPatient.updateImage(Image);
      await fetchProfile();
    } catch (e) {
      emit(ProfileError("${e.toString()}"));
    }
  }
}
