import 'package:flutter_medico/Core/service/slots_service.dart';
import 'package:flutter_medico/Featured/doctor_availability/data/model/model_slots.dart';

abstract class RepoSlot {
  Future<List<SlotModel>> getSlot(String availabilityId);
  Future<bool> updateSlot(String id);
}

class SbSlotsRepo extends RepoSlot {
  SlotsService slotRemoteDataSource;
  SbSlotsRepo(this.slotRemoteDataSource);
  @override
  Future<List<SlotModel>> getSlot(String availabilityId) async {
    final response = await slotRemoteDataSource.getSlots(availabilityId);
    return response;
  }

  @override
  Future<bool> updateSlot(String id) async {
    final response = await slotRemoteDataSource.bookSlot(id);
    return response;
  }
}
