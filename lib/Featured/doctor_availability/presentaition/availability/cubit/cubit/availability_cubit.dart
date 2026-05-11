import 'package:bloc/bloc.dart';
import 'package:flutter_medico/Featured/doctor_availability/data/repo/repo_availability.dart';
import 'package:flutter_medico/Featured/home/presentation/view/docotor_profile_view.dart';
import 'package:flutter_medico/Featured/doctor_availability/data/model/model_availabe.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'availability_state.dart';

class AvailabilityCubit extends HydratedCubit<AvailabilityState> {
  RepoAvailability repoAvailability;
  AvailabilityCubit(this.repoAvailability) : super(AvailabilityLoading());

  Future<List<DoctorAvailabilityModel>?> getDoctorAvailability(
    String doctorId,
  ) async {
    try {
      final response = await repoAvailability.getAvailability(doctorId);
      emit(AvailabilitySuccess(availabilityModel: response, indexSelectDay: 0));
    } catch (e) {
      emit(AvailabilityFail(errorMessage: e.toString()));
    }
  }

  Future<void> getIndexDay(int index) async {
    final cureentState = state;
    try {
      if (cureentState is AvailabilitySuccess) {
        emit(cureentState.copyWith(indexSelectDay: index));
      }
    } catch (e) {
      emit(AvailabilityFail(errorMessage: e.toString()));
    }
  }

  @override
  AvailabilityState? fromJson(Map<String, dynamic> json) {
    try {
      final List<dynamic> availableJson = json['available'];

      List<DoctorAvailabilityModel> list = availableJson
          .map((e) => DoctorAvailabilityModel.fromJson(e))
          .toList();
      return AvailabilitySuccess(availabilityModel: list, indexSelectDay: 0);
    } catch (e) {
      throw Exception("Error in Hydrated:$e");
    }
  }

  @override
  Map<String, dynamic>? toJson(AvailabilityState state) {
    if (state is AvailabilitySuccess) {
      return {
        "available": state.availabilityModel.map((e) => e.toJson()).toList(),
      };
    }
  }
}
