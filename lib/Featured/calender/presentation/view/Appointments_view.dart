import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_medico/Core/constans/color.dart';
import 'package:flutter_medico/Core/service/Appoinment_service.dart';
import 'package:flutter_medico/Core/service/supabase_client.dart';

import 'package:flutter_medico/Featured/calender/data/repo_appointmrnts.dart';
import 'package:flutter_medico/Featured/calender/presentation/cubit/appointmrnts_cubit.dart';
import 'package:flutter_medico/Featured/calender/presentation/widget/custom_bookedcard.dart';
import 'package:flutter_medico/Featured/home/presentation/widget/custom_card.dart';
import 'package:flutter_medico/shared/custom_text.dart';

class AppointmentsView extends StatelessWidget {
  const AppointmentsView({super.key});
  String formatTime(String time) {
    final hour = int.parse(time.substring(0, 2));
    final minute = time.substring(3, 5);
    bool isPM = hour >= 12 ? true : false;
    final displayHour = hour % 12 == 0 ? 12 : hour % 12;

    return "$displayHour:$minute ${isPM ? "PM" : "AM"}";
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AppointmrntsCubit(RepoCreateAppointment(AppoinmentService()))
            ..getMyAppoinments(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: CustomText(
            text: "All appointment",
            color: AppColor.fixColor,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          centerTitle: true,
        ),
        body: BlocBuilder<AppointmrntsCubit, AppointmentsState>(
          builder: (context, state) {
            if (state is AppointmrntsLoad) {
              return Center(
                child: CupertinoActivityIndicator(color: AppColor.fixColor),
              );
            }
            if (state is AppointmrntsFail) {
              return Center(child: CustomText(text: state.errorMessage));
            }
            if (state is AppointmentsSuccess) {
              return ListView.builder(
                itemBuilder: (context, index) {
                  final data = state.getAppointment![index];
                  print(data);
                  return Center(
                    child: CustomBookedcard(
                      image: data.doctor!.image ?? "",
                      job: data.doctor!.specialty ?? "",
                      start: formatTime(data.slot!.startTime ?? "4:00"),
                      day: data.slot!.dayName ?? "Sunday",

                      name: data.doctor!.name ?? "",
                      onPressed: () {
                        context.read<AppointmrntsCubit>().deleteMyAppointments(
                          data.id.toString(),
                          slotId: data.slotsId.toString(),
                        );
                      },
                    ),
                  );
                },
                itemCount: state.getAppointment?.length ?? 0,
              );
            }
            return SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

///Card(child: Text("${data["doctors"]["name"]}"));
