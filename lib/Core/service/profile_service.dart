import 'package:flutter/foundation.dart';
import 'package:flutter_medico/Core/service/supabase_client.dart';
import 'package:flutter_medico/Featured/auth/data/user_model.dart';
import 'package:flutter_medico/Featured/profile/data/paient_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileService {
  final client = SupabaseClientService.client;

  Future<void> createProfile(PatientModel patient) async {
    try {
      final userId = client.auth.currentUser?.id;

      if (userId == null) throw Exception("User not authenticated");

      final patients = patient.copyWith(id_patient: userId);
      await client.from("Patients").insert(patient.toJson()).select();
    } catch (e) {
      if (kDebugMode) {
        print("Error creating profile: $e");
      }
      rethrow;
    }
  }

  Future<PatientModel> getProfile() async {
    String userId = client.auth.currentUser?.id ?? "";
    final response = await client
        .from("Patients")
        .select()
        .eq("id_patient", userId)
        .single();
    print("===============================");
    print(response);
    return PatientModel.fromJson(response);
  }

  Future<PatientModel> updataProfiel(PatientModel patient) async {
    final authResponse = await Supabase.instance.client.auth.updateUser(
      UserAttributes(email: patient.email),
    );
    final response = await client
        .from("Patients")
        .update(patient.toJson())
        .eq("id_patient", Supabase.instance.client.auth.currentUser!.id)
        .select()
        .single();
    return PatientModel.fromJson(response);
  }

  Future<void> updataPassword(String password) async {
    final authResponse = await Supabase.instance.client.auth.updateUser(
      UserAttributes(password: password),
    );
    final response = await client
        .from("Patients")
        .update({"password": password})
        .eq("id_patient", Supabase.instance.client.auth.currentUser!.id)
        .select()
        .single();
  }

  Future<void> updataProfielImage(String image) async {
    final response = await client
        .from("Patients")
        .update({"image": image})
        .eq("id_patient", Supabase.instance.client.auth.currentUser!.id)
        .select()
        .single();
  }
}
