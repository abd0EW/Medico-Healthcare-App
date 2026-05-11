import 'package:equatable/equatable.dart';

class SlotModel extends Equatable {
  final id;
  final String startTime;
  final String endTime;
  bool isBooked;
  final int availabilityId;

  SlotModel({
    required this.id,
    required this.startTime,
    required this.endTime,
    required this.isBooked,
    required this.availabilityId,
  });

  factory SlotModel.fromJson(Map<String, dynamic> json) {
    return SlotModel(
      id: json['id'],
      startTime: json['start_time'],
      endTime: json['end_time'],
      isBooked: json['is_booked'],
      availabilityId: json['availability_id'],
    );
  }

  @override
  List<Object?> get props => [id, startTime, endTime, isBooked, availabilityId];
}
