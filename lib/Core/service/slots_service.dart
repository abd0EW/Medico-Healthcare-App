import 'package:flutter_medico/Core/service/supabase_client.dart';
import 'package:flutter_medico/Featured/doctor_availability/data/model/model_slots.dart';

class SlotsService {
  final client = SupabaseClientService.client;

  Future<List<SlotModel>> getSlots(String availabilityId) async {
    final res = await client
        .from('slots')
        .select()
        .eq('availability_id', availabilityId)
        .order('start_time', ascending: true);

    return res.map((e) => SlotModel.fromJson(e)).toList();
  }

  Future<bool> bookSlot(String id) async {
    final res = await client
        .from("slots")
        .update({"is_booked": true})
        .eq("id", id)
        .eq("is_booked", false)
        .select();

    return res.isNotEmpty;
  }
}
