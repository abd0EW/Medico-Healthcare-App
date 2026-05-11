import 'package:equatable/equatable.dart';

class DoctorAvailabilityModel extends Equatable {
  final String? id;
  final String doctorId;
  final String dayOfWeek;

  const DoctorAvailabilityModel({
    this.id,
    required this.doctorId,
    required this.dayOfWeek,
  });

  factory DoctorAvailabilityModel.fromJson(Map<String, dynamic> json) {
    return DoctorAvailabilityModel(
      id: json['id']?.toString(),
      doctorId: json['id_doctor'] as String,
      dayOfWeek: json['day_of_week'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'id_doctor': doctorId,
      'day_of_week': dayOfWeek,
    };
  }

  @override
  List<Object?> get props => [id, doctorId, dayOfWeek];
}
