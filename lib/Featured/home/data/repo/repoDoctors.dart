import 'package:flutter_medico/Core/service/doctor_service.dart';
import 'package:flutter_medico/Featured/home/data/model_doctors.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class Repodoctors {
  Future<List<DoctorModel>> getDateDoctor();
  Future<List<DoctorModel>> getDateSpecialty(String specialty);
  Future<List<DoctorModel>> searchDoctors(String query);
}

class RepoGetDortors extends Repodoctors {
  DoctorService supbaseService;
  RepoGetDortors(this.supbaseService);
  @override
  Future<List<DoctorModel>> getDateDoctor() {
    final data = supbaseService.getDoctors();
    return data;
  }

  @override
  Future<List<DoctorModel>> getDateSpecialty(String specialty) {
    final data = supbaseService.getBySpecialty(specialty);
    return data;
  }

  @override
  Future<List<DoctorModel>> searchDoctors(String query) {
    final data = supbaseService.searchDoctors(query);
    return data;
  }
}
