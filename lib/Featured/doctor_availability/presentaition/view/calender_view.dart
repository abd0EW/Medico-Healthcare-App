import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Core/service/Appoinment_service.dart';
import 'package:flutter_medico/Core/service/doctor_service.dart';
import 'package:flutter_medico/Core/service/slots_service.dart';
import 'package:flutter_medico/Featured/doctor_availability/data/repo/repo_availability.dart';
import 'package:flutter_medico/Featured/doctor_availability/data/repo/repo_slot.dart';
import 'package:flutter_medico/Featured/doctor_availability/presentaition/availability/cubit/cubit/availability_cubit.dart';
import 'package:flutter_medico/Featured/doctor_availability/presentaition/slots/cubit/slots_cubit.dart';
import 'package:flutter_medico/Featured/doctor_availability/presentaition/slots/cubit/slots_state.dart';
import 'package:flutter_medico/Featured/doctor_availability/presentaition/widget/custom_app_alerts.dart';
import 'package:flutter_medico/Featured/doctor_availability/presentaition/widget/custom_bookingDay.dart';
import 'package:flutter_medico/Featured/doctor_availability/presentaition/widget/custom_bookingTime.dart';
import 'package:flutter_medico/Featured/calender/data/CreateAppointmrnt.dart';
import 'package:flutter_medico/Featured/calender/presentation/cubit/appointmrnts_cubit.dart';
import 'package:flutter_medico/shared/cusotm_btn.dart';
import 'package:flutter_medico/shared/custom_doctorImage.dart';
import 'package:flutter_medico/shared/custom_text.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:toastification/toastification.dart';
import 'package:quickalert/quickalert.dart';

class CalenderView extends StatefulWidget {
  final String? image;
  final doctorid;

  const CalenderView({super.key, this.image, this.doctorid});

  @override
  State<CalenderView> createState() => _CalenderViewState();
}

class _CalenderViewState extends State<CalenderView> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              AvailabilityCubit(SpRepoAvailability(DoctorService()))
                ..getDoctorAvailability(widget.doctorid.toString()),
        ),
        BlocProvider(
          create: (context) => SlotsCubit(SbSlotsRepo(SlotsService())),
        ),
      ],
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              centerTitle: true,
              title: CustomText(
                text: "Booking ",

                color: AppColor.fixColor,
                fontSize: 22,
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: CustomScrollView(
                slivers: [
                  SliverAppBar(
                    expandedHeight: 280,
                    pinned: true,
                    automaticallyImplyLeading: false,
                    backgroundColor: Colors.white,
                    flexibleSpace: FlexibleSpaceBar(
                      background: DoctorHeaderImage(
                        imagePath: widget.image!,
                        disfavo: false,
                      ),
                    ),
                  ),

                  SliverToBoxAdapter(
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(30),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Gap(12),
                            CustomText(text: "Appointment"),
                            const Gap(12),
                            CustomBookingDay(
                              doctorId: widget.doctorid.toString(),
                            ),
                            const Gap(12),
                            CustomText(text: "Available Time"),

                            Gap(12),
                            CustomBookingtime(),

                            const Gap(40),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            bottomSheet: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.09),
                    blurRadius: 20,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: SafeArea(
                child: CustomMainButton(
                  text: "Confirm",

                  onPressed: () {
                    final state = context.read<SlotsCubit>().state;
                    if (state is SlotsSuccess) {
                      final select = state.slot[state.indexSelectTime!];
                      context.read<AppointmrntsCubit>().CreateMyAppoinments(
                        appointmentModel: AppointmentModel(
                          slotsId: select.id,
                          day_of_week: select.availabilityId,
                          patientId: AppoinmentService().currentUserId,
                          docotrId: widget.doctorid,
                          id:
                              Supabase.instance.client.auth.currentUser?.id ??
                              "12",
                        ),
                      );
                      context.read<SlotsCubit>().confiremBooked(
                        select.id,
                        select.availabilityId.toString(),
                      );
                      AppAlerts.success(
                        context,
                        message:
                            "Your appointment has been booked successfully",
                      );
                      state.slotSelectId = select.id;
                    }
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
