import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_medico/Core/service/Appoinment_service.dart';
import 'package:flutter_medico/Core/service/Auth_service.dart';
import 'package:flutter_medico/Core/service/doctor_service.dart';
import 'package:flutter_medico/Core/service/profile_service.dart';
import 'package:flutter_medico/Core/service/supabase_client.dart';
import 'package:flutter_medico/Featured/auth/data/auth_repo.dart';
import 'package:flutter_medico/Featured/auth/presenitation/cubit/auth_cubit.dart';
import 'package:flutter_medico/Featured/auth/presenitation/view/login_view.dart';
import 'package:flutter_medico/Featured/auth/presenitation/view/sign_up_view.dart';
import 'package:flutter_medico/Featured/calender/data/repo_appointmrnts.dart';
import 'package:flutter_medico/Featured/calender/presentation/cubit/appointmrnts_cubit.dart';
import 'package:flutter_medico/Featured/home/data/repo/repoDoctors.dart';
import 'package:flutter_medico/Featured/home/presentation/cubit/cubit/doctor_cubit.dart';
import 'package:flutter_medico/Featured/home/presentation/view/home_view.dart';
import 'package:flutter_medico/Featured/profile/data/repo_patient.dart';
import 'package:flutter_medico/Featured/profile/presentition/cubit/profile_cubit.dart';
import 'package:flutter_medico/root.dart';
import 'package:flutter_medico/splash_view.dart';

import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:supabase/supabase.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorageDirectory.web
        : HydratedStorageDirectory((await getTemporaryDirectory()).path),
  );
  // عملية الربط الفعلية
  await Supabase.initialize(
    url: "https://djwyngccscnmfjtwylgt.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImRqd3luZ2Njc2NubWZqdHd5bGd0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzczNzU2NTcsImV4cCI6MjA5Mjk1MTY1N30.Q2qlpjQmJ9e4OgUsVd-V_CMFiWJ2K5dFgn-2FAXifMw",
  );
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              DoctorCubit(RepoGetDortors((DoctorService())))
                ..getDoctorData(DoctorViewType.normal),
        ),
        BlocProvider(
          create: (context) => AuthCubit(
            repoAuth: RepoGetAuth(AuthService()),
            repoDataSource: RepoGetPatient(ProfileService()),
          ),
        ),
        BlocProvider(
          create: (context) =>
              ProfileCubit(RepoGetPatient(ProfileService()))..fetchProfile(),
        ),

        BlocProvider(
          create: (context) =>
              AppointmrntsCubit(RepoCreateAppointment(AppoinmentService())),
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashView(),
    );
  }
}
