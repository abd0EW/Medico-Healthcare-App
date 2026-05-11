import 'package:flutter_medico/Core/service/Appoinment_service.dart';
import 'package:flutter_medico/Featured/calender/data/CreateAppointmrnt.dart';
import 'package:flutter_medico/Featured/calender/data/getAAppointment.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

abstract class RepoAppointments {
  Future<List<AppointmentModel>> CreateAppointment({
    required AppointmentModel appointmentModel,
  });
  String? get currentUserId;
  Future<List<Getaappointment>> getAppointment();
  Future<void> deleteAppointment({required String id, required String slotId});
}

class RepoCreateAppointment extends RepoAppointments {
  AppoinmentService appointmentRemoteDataSource;
  RepoCreateAppointment(this.appointmentRemoteDataSource);
  @override
  String? get currentUserId => appointmentRemoteDataSource.currentUserId;
  @override
  Future<List<AppointmentModel>> CreateAppointment({
    required AppointmentModel appointmentModel,
  }) {
    final response = appointmentRemoteDataSource.create(
      model: appointmentModel,
    );
    return response;
  }

  @override
  Future<List<Getaappointment>> getAppointment() {
    final response = appointmentRemoteDataSource.getMyAppointments();
    return response;
  }

  @override
  Future<void> deleteAppointment({
    required String id,
    required String slotId,
  }) async {
    await appointmentRemoteDataSource.delete(id: id, slotId: slotId);
  }
}
