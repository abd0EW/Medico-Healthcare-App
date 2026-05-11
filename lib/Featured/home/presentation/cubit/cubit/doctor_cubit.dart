import 'package:bloc/bloc.dart';
import 'package:flutter_medico/Featured/home/data/model_doctors.dart';
import 'package:flutter_medico/Featured/home/data/repo/repoDoctors.dart';
import 'package:meta/meta.dart';

part 'doctor_state.dart';

class DoctorCubit extends Cubit<DoctorState> {
  final Repodoctors repodoctor;

  List<DoctorModel> _topDoctors = [];
  List<DoctorModel> _filteredDoctors = [];

  DoctorCubit(this.repodoctor) : super(DoctorInit());

  Future<void> getDoctorData(DoctorViewType type) async {
    emit(DoctorLoad());

    try {
      final response = await repodoctor.getDateDoctor();

      _topDoctors = response;

      emit(DoctorSuccess(topDoctors: _topDoctors, type: type));
    } catch (e) {
      emit(DoctorFail(errorMessage: e.toString()));
    }
  }

  Future<void> getDoctorspecialty(String specialty) async {
    emit(DoctorLoad());

    try {
      final response = await repodoctor.getDateSpecialty(specialty);

      final filter = response.where((doc) {
        return doc.specialty.toLowerCase() == specialty.toLowerCase();
      }).toList();

      _filteredDoctors = response;

      emit(
        DoctorSuccess(
          topDoctors: _topDoctors,
          filteredDoctors: filter,
          type: DoctorViewType.filter,
        ),
      );
    } catch (e) {
      emit(DoctorFail(errorMessage: e.toString()));
    }
  }

  Future<void> searchDoctors(String query) async {
    if (query.trim().isEmpty) {
      emit(
        DoctorSuccess(
          topDoctors: _topDoctors,
          filteredDoctors: _filteredDoctors,
          type: DoctorViewType.normal,
        ),
      );
      return;
    }

    try {
      final filter = query.toLowerCase();

      List<DoctorModel> source = _filteredDoctors.isNotEmpty
          ? _filteredDoctors
          : _topDoctors;

      final list = source.where((e) {
        return e.name.toLowerCase().contains(filter);
      }).toList();

      emit(
        DoctorSuccess(
          searchDoctors: list,
          type: DoctorViewType.search,
          topDoctors: _topDoctors,
          filteredDoctors: _filteredDoctors,
        ),
      );
    } catch (e) {
      emit(DoctorFail(errorMessage: e.toString()));
    }
  }
}
