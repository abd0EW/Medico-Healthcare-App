part of 'availability_cubit.dart';

@immutable
sealed class AvailabilityState {}

final class AvailabilityLoading extends AvailabilityState {}

final class AvailabilitySuccess extends AvailabilityState {
  final List<DoctorAvailabilityModel> availabilityModel;
  final int indexSelectDay;
  AvailabilitySuccess({
    required this.availabilityModel,
    required this.indexSelectDay,
  });

  AvailabilitySuccess copyWith({
    int? indexSelectDay,
    final List<DoctorAvailabilityModel>? availabilityModel,
  }) {
    return AvailabilitySuccess(
      availabilityModel: availabilityModel ?? this.availabilityModel,
      indexSelectDay: indexSelectDay ?? this.indexSelectDay,
    );
  }
}

final class AvailabilityFail extends AvailabilityState {
  final String errorMessage;

  AvailabilityFail({required this.errorMessage});
}
