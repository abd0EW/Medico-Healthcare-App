part of 'appointmrnts_cubit.dart';

@immutable
sealed class AppointmentsState {}

final class Appointmrntsinit extends AppointmentsState {}

final class AppointmrntsLoad extends AppointmentsState {}

class AppointmentsSuccess extends AppointmentsState {
  final List<AppointmentModel>? appointmentModel;
  final List<Getaappointment>? getAppointment;
  AppointmentsSuccess({this.appointmentModel, this.getAppointment});
}

class AppointmrntsFail extends AppointmentsState {
  final String errorMessage;
  AppointmrntsFail({required this.errorMessage});
}
