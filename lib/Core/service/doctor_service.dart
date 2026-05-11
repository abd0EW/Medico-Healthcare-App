import 'package:flutter_medico/Core/service/supabase_client.dart';
import 'package:flutter_medico/Featured/doctor_availability/data/model/model_availabe.dart';
import 'package:flutter_medico/Featured/home/data/model_doctors.dart';

class DoctorService {
  final client = SupabaseClientService.client;

  Future<List<DoctorModel>> getDoctors() async {
    final res = await client
        .from("doctors")
        .select()
        .order("experience_years", ascending: false);

    return res.map((e) => DoctorModel.fromJson(e)).toList();
  }

  Future<List<DoctorModel>> getBySpecialty(String specialty) async {
    final res = await client
        .from("doctors")
        .select()
        .eq("specialty", specialty);

    return res.map((e) => DoctorModel.fromJson(e)).toList();
  }

  Future<List<DoctorAvailabilityModel>> getAvailability(String doctorId) async {
    try {
      final response = await client
          .from("Doctor_Availability")
          .select()
          .eq("id_doctor", doctorId)
          .order("day_of_week", ascending: true);

      return response.map((e) => DoctorAvailabilityModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception("Error fetching availability: $e");
    }
  }

  Future<List<DoctorModel>> searchDoctors(String query) async {
    final res = await client
        .from("doctors")
        .select()
        .eq("name", query)
        .ilike("name", "%$query%");

    return res.map((e) => DoctorModel.fromJson(e)).toList();
  }
}
