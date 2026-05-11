import 'package:flutter_medico/Featured/doctor_availability/data/model/model_slots.dart';

abstract class SlotsState {}

class SlotsLoading extends SlotsState {}

class SlotsSuccess extends SlotsState {
  final List<SlotModel> slot;
  int? indexSelectTime;
  String? slotSelectId;
  SlotsSuccess({required this.slot, this.indexSelectTime, this.slotSelectId});
  SlotsSuccess copyWith({int? indexSelectTime, List<SlotModel>? slot}) {
    return SlotsSuccess(
      slot: slot ?? this.slot,
      indexSelectTime: indexSelectTime ?? this.indexSelectTime,
    );
  }
}

class SlotsSuccessMessage extends SlotsState {
  final String message;
  SlotsSuccessMessage({required this.message});
}

class SlotsFail extends SlotsState {
  final String message;
  SlotsFail({required this.message});
}
