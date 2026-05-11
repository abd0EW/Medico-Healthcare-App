import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_medico/Featured/doctor_availability/data/repo/repo_slot.dart';
import 'package:flutter_medico/Featured/doctor_availability/presentaition/slots/cubit/slots_state.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

class SlotsCubit extends Cubit<SlotsState> {
  final RepoSlot repoSlot;
  SlotsCubit(this.repoSlot) : super(SlotsLoading());

  Future<void> getSlots(String availabilityId) async {
    try {
      final response = await repoSlot.getSlot(availabilityId);
      emit(SlotsSuccess(slot: response));
    } catch (e) {
      emit(SlotsFail(message: e.toString()));
    }
  }

  Future<void> confiremBooked(String id, String availabilityId) async {
    try {
      final response = await repoSlot.updateSlot(id);
      if (!response) {
        return;
      }
      // await getSlots(availabilityId);
    } catch (e) {
      emit(SlotsFail(message: e.toString()));
    }
  }

  Future<void> getIndexTime(int index) async {
    final currentState = state;
    try {
      if (currentState is SlotsSuccess) {
        emit(currentState.copyWith(indexSelectTime: index));
      }
    } catch (e) {
      emit(SlotsFail(message: e.toString()));
    }
  }
}
