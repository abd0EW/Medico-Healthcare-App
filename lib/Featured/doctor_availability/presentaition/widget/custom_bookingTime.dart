import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Featured/doctor_availability/presentaition/slots/cubit/slots_cubit.dart';
import 'package:flutter_medico/Featured/doctor_availability/presentaition/slots/cubit/slots_state.dart';
import 'package:flutter_medico/Featured/doctor_availability/presentaition/widget/custom_selectCard.dart';
import 'package:flutter_medico/shared/custom_text.dart';

class CustomBookingtime extends StatelessWidget {
  late String id;
  String formatTime(String time) {
    final hour = int.parse(time.substring(0, 2));
    final minute = time.substring(3, 5);
    bool isPM = hour >= 12 ? true : false;
    final displayHour = hour % 12 == 0 ? 12 : hour % 12;

    return "$displayHour:$minute ${isPM ? "PM" : "AM"}";
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SlotsCubit, SlotsState>(
      buildWhen: (previous, current) =>
          current is SlotsLoading ||
          current is SlotsSuccess ||
          current is SlotsFail,
      builder: (context, state) {
        if (state is SlotsLoading) {
          return Center(
            child: CupertinoActivityIndicator(color: AppColor.fixColor),
          );
        }

        if (state is SlotsSuccess) {
          final sloting = state.slot;
          if (sloting.isEmpty) {
            return Text("No Time Available");
          }
          return SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: sloting.length,
              itemBuilder: (context, index) {
                final slot = sloting[index];
                final isSelected = state.indexSelectTime == index;

                return GestureDetector(
                  onTap: slot.isBooked
                      ? null
                      : () {
                          context.read<SlotsCubit>().getIndexTime(index);
                        },
                  child: CustomSelectcard(
                    width: 80,
                    horizontal: 8,
                    vertical: 8,
                    isColors: slot.isBooked
                        ? Colors.grey.shade300
                        : AppColor.bgColors,
                    isSelected: isSelected,
                    text: formatTime(slot.startTime),
                  ),
                );
              },
            ),
          );
        }

        return const Text("Select a day");
      },
    );
  }
}
