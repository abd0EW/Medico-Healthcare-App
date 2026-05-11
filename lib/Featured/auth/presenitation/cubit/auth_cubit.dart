import 'package:bloc/bloc.dart';
import 'package:flutter_medico/Featured/auth/data/auth_repo.dart';
import 'package:flutter_medico/Featured/profile/data/paient_model.dart';
import 'package:flutter_medico/Featured/profile/data/repo_patient.dart';
import 'package:flutter_medico/supabase/supabase_excepitions.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final RepoAuth repoAuth;
  final RepoPatient repoDataSource;
  AuthCubit({required this.repoAuth, required this.repoDataSource})
    : super(AuthLoading());

  Future<void> login(String email, String password) async {
    try {
      final response = await repoAuth.authUserLogin(
        email: email,
        password: password,
      );
      if (response.user != null) {
        emit(AuthSuccess());
      } else {
        emit(AuthError("Login failed: User not found"));
      }
    } on AuthException catch (e) {
      emit(AuthError(e.message));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> signUp({
    required String email,
    required String password,
    required PatientModel patient,
  }) async {
    try {
      final response = await repoAuth.authUserSignUp(
        email: email,
        password: password,
      );

      if (response.user != null) {
        await repoDataSource.CreateProfile(patient: patient);
        emit(AuthSuccess());
      } else {
        emit(AuthError("Sign up failed"));
      }
    } on AuthException catch (e) {
      emit(AuthError(e.message));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  // إعادة تعيين كلمة المرور (Forgot Password)
  Future<void> resetPassword(String email) async {
    try {
      await repoAuth.resetPassword(email);
      // بنرجع لحالة الـ Initial مع رسالة نجاح في الـ UI (ممكن تعمل State مخصصة لو حبيت)
      emit(AuthInitial());
    } on AuthException catch (e) {
      emit(AuthError(e.message));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  // تحديث كلمة المرور (Update Password)
  Future<void> updatePassword(String newPassword) async {
    emit(AuthLoading());
    try {
      await repoAuth.updatePassword(newPassword);
      emit(AuthSuccess());
    } on AuthException catch (e) {
      emit(AuthError(e.message));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> deleteAccount() async {
    emit(AuthLoading());
    try {
      await repoAuth.deleteAccount();
      await repoAuth.signOut();
      emit(AuthInitial());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}
