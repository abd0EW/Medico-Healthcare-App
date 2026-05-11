import 'package:flutter_medico/Core/service/doctor_service.dart';
import 'package:flutter_medico/Featured/doctor_availability/data/model/model_availabe.dart';

abstract class RepoAvailability {
  Future<List<DoctorAvailabilityModel>> getAvailability(String doctorId);
}

class SpRepoAvailability extends RepoAvailability {
  DoctorService doctorRemoteDataSource;
  SpRepoAvailability(this.doctorRemoteDataSource);
  @override
  Future<List<DoctorAvailabilityModel>> getAvailability(String doctorId) async {
    final response = doctorRemoteDataSource.getAvailability(doctorId);
    return response;
  }
}
