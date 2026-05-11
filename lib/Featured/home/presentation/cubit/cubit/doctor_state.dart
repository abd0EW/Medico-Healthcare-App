part of 'doctor_cubit.dart';

enum DoctorViewType { normal, search, filter }

@immutable
sealed class DoctorState {}

/// الحالة الابتدائية
final class DoctorInit extends DoctorState {}

/// تحميل الدكاترة
final class DoctorLoad extends DoctorState {}

/// حالة النجاح (واحدة فقط لكل الحالات)
final class DoctorSuccess extends DoctorState {
  final List<DoctorModel>? topDoctors;
  final List<DoctorModel>? filteredDoctors;
  final List<DoctorModel>? searchDoctors;
  // ...
  final DoctorViewType type;

  DoctorSuccess({
    this.topDoctors,
    this.filteredDoctors,
    this.searchDoctors,
    this.type = DoctorViewType.normal,
  });
}

/// حالة الخطأ
final class DoctorFail extends DoctorState {
  final String errorMessage;

  DoctorFail({required this.errorMessage});
}
