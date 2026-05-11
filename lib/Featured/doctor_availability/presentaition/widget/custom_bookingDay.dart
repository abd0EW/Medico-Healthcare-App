import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Featured/doctor_availability/presentaition/availability/cubit/cubit/availability_cubit.dart';
import 'package:flutter_medico/Featured/doctor_availability/presentaition/slots/cubit/slots_cubit.dart';
import 'package:flutter_medico/Featured/doctor_availability/presentaition/widget/custom_bookingTime.dart';
import 'package:flutter_medico/Featured/doctor_availability/presentaition/widget/custom_selectCard.dart';
import 'package:flutter_medico/shared/custom_text.dart';
import 'package:intl/intl.dart';

class CustomBookingDay extends StatefulWidget {
  final String doctorId;
  const CustomBookingDay({super.key, required this.doctorId});
  @override
  State<CustomBookingDay> createState() => _CustomBookingDayState();
}

class _CustomBookingDayState extends State<CustomBookingDay> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final state = context.read<AvailabilityCubit>().state;
      if (state is AvailabilitySuccess && state.availabilityModel.isNotEmpty) {
        final firstDay = state.availabilityModel[0];
        await context.read<SlotsCubit>().getSlots(firstDay.id.toString());
      }
    });
  }

  // الدالة اللي بتحسب التاريخ بناءً على اسم اليوم القادم من السوبابيز
  Map<String, String> getFormattedDate(String dayFromDB) {
    Map<String, int> weekDays = {
      'monday': 1,
      'tuesday': 2,
      'wednesday': 3,
      'thursday': 4,
      'friday': 5,
      'saturday': 6,
      'sunday': 7,
    };

    int targetDay = weekDays[dayFromDB.toLowerCase()] ?? 7;
    DateTime now = DateTime.now();
    int currentDay = now.weekday;

    int difference = targetDay - currentDay;
    // لو اليوم هو النهاردة أو عدى، بنجيب الأسبوع الجاي
    if (difference <= 0) difference += 7;

    DateTime finalDate = now.add(Duration(days: difference));

    return {
      'dayName': DateFormat('EEEE').format(finalDate), // مثلاً: Sunday
      'date': DateFormat('d MMM').format(finalDate), // مثلاً: 10 May
    };
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AvailabilityCubit, AvailabilityState>(
      buildWhen: (previous, current) =>
          current is AvailabilitySuccess ||
          current is AvailabilityLoading ||
          current is AvailabilityFail,
      builder: (context, state) {
        if (state is AvailabilityLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColor.fixColor),
          );
        }
        if (state is AvailabilitySuccess) {
          return SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: state.availabilityModel.length,
              itemBuilder: (context, index) {
                final availability = state.availabilityModel[index];

                // هنا بنستدعي الدالة ونبعتلها اسم اليوم من الداتابيز (مثلاً "Sunday")
                final dateInfo = getFormattedDate(availability.dayOfWeek);

                bool isSelected = state.indexSelectDay == index;

                return GestureDetector(
                  onTap: () async {
                    context.read<AvailabilityCubit>().getIndexDay(index);
                    await context.read<SlotsCubit>().getSlots(
                      availability.id.toString(),
                    );
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColor.fixColor : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected
                            ? Colors.transparent
                            : Colors.grey.shade300,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppColor.fixColor.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : [],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomText(
                          text: dateInfo['dayName']!,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: isSelected ? Colors.white : Colors.black87,
                        ),
                        const SizedBox(height: 4),
                        // عرض التاريخ (مثلاً 10 May)
                        CustomText(
                          text: dateInfo['date']!,
                          fontSize: 12,
                          color: isSelected
                              ? Colors.white.withOpacity(0.9)
                              : Colors.grey,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        }
        return const Center(child: Text("No Time Available "));
      },
    );
  }
}
