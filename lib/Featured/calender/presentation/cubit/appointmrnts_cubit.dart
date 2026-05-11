import 'package:bloc/bloc.dart';

import 'package:flutter_medico/Featured/calender/data/CreateAppointmrnt.dart';
import 'package:flutter_medico/Featured/calender/data/getAAppointment.dart';
import 'package:flutter_medico/Featured/calender/data/repo_appointmrnts.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'appointmrnts_state.dart';

class AppointmrntsCubit extends HydratedCubit<AppointmentsState> {
  RepoAppointments repoAppointments;

  AppointmrntsCubit(this.repoAppointments) : super(Appointmrntsinit());

  List<Getaappointment>? getAllappointment;
  Future<void> CreateMyAppoinments({
    required AppointmentModel appointmentModel,
  }) async {
    emit(AppointmrntsLoad());
    try {
      final response = await repoAppointments.CreateAppointment(
        appointmentModel: appointmentModel,
      );

      emit(AppointmentsSuccess(appointmentModel: response));
    } catch (e) {
      emit(AppointmrntsFail(errorMessage: e.toString()));
    }
  }

  Future<void> getMyAppoinments() async {
    try {
      final response = await repoAppointments.getAppointment();
      getAllappointment = response;
      emit(AppointmentsSuccess(getAppointment: response));
    } catch (e) {
      emit(AppointmrntsFail(errorMessage: e.toString()));
    }
  }

  Future<void> deleteMyAppointments(String id, {required String slotId}) async {
    try {
      await repoAppointments.deleteAppointment(id: id, slotId: slotId);
      await getMyAppoinments();
    } catch (e) {
      emit(AppointmrntsFail(errorMessage: e.toString()));
    }
  }

  @override
  AppointmentsState? fromJson(Map<String, dynamic> json) {
    try {
      List<dynamic> list = json["appoinment"];

      List<Getaappointment> appointments = list
          .map((e) => Getaappointment.fromJson(e))
          .toList();

      return AppointmentsSuccess(getAppointment: appointments);
    } catch (e) {
      return null;
    }
  }

  @override
  Map<String, dynamic>? toJson(AppointmentsState state) {
    if (state is AppointmentsSuccess) {
      return {
        "appoinment": state.getAppointment?.map((e) => e.toJson()).toList(),
      };
    }
  }
}
