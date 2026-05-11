import 'package:flutter_medico/Core/service/supabase_client.dart';

import 'package:flutter_medico/Featured/calender/data/CreateAppointmrnt.dart';
import 'package:flutter_medico/Featured/calender/data/getAAppointment.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AppoinmentService {
  final client = SupabaseClientService.client;

  Future<List<AppointmentModel>> create({
    required AppointmentModel model,
  }) async {
    final res = await client
        .from('appointments')
        .insert(model.toJson())
        .select();

    return res.map((e) => AppointmentModel.fromJson(e)).toList();
  }

  String get currentUserId =>
      Supabase.instance.client.auth.currentUser?.id ?? '';

  Future<void> delete({required String id, required String slotId}) async {
    await client.from('appointments').delete().eq("id", id);
    await client
        .from("slots")
        .update({"is_booked": false}) // بنغير الحالة لـ false
        .eq("id", slotId);
  }

  Future<List<Getaappointment>> getMyAppointments() async {
    final userId = client.auth.currentUser!.id;

    final res = await client
        .from('appointments')
        .select('''
        *,
        doctors!appointments_docotr_id_fkey (
          id_doctor,
          name,
          specialty,
          image
        ),
        slots (
          id,
          start_time,
          end_time,
          Doctor_Availability (
            day_of_week
          )
        )
      ''')
        .eq('patient_id', userId);

    return res.map((e) => Getaappointment.fromJson(e)).toList();
  }
}
