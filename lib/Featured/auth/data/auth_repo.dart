import 'package:flutter_medico/Core/service/Auth_service.dart';
import 'package:flutter_medico/Core/service/supabase_client.dart';
import 'package:flutter_medico/Featured/profile/data/repo_patient.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class RepoAuth {
  Future<AuthResponse> authUserLogin({
    required String password,
    required String email,
  });
  Future<AuthResponse> authUserSignUp({
    required String email,
    required String password,
  });
  Future<void> signOut();
  Future<void> resetPassword(String email);
  Future<void> updatePassword(String newPassword);
  Future<void> deleteAccount();
}

class RepoGetAuth extends RepoAuth {
  AuthService authRemoteDataSource;

  RepoGetAuth(this.authRemoteDataSource);
  @override
  Future<AuthResponse> authUserLogin({
    required String email,
    required String password,
  }) async {
    final response = await authRemoteDataSource.login(
      email: email,
      password: password,
    );
    return response;
  }

  @override
  Future<AuthResponse> authUserSignUp({
    required String email,
    required String password,
  }) async {
    final response = await authRemoteDataSource.signUp(
      email: email,
      password: password,
    );
    return response;
  }

  @override
  Future<void> resetPassword(String email) async {
    await authRemoteDataSource.resetPassword(email);
  }

  @override
  Future<void> signOut() async {
    await authRemoteDataSource.logout();
  }

  @override
  Future<void> updatePassword(String newPassword) async {
    await authRemoteDataSource.updatePassword(newPassword);
  }

  @override
  Future<void> deleteAccount() async {
    try {
      await authRemoteDataSource.deleteAccount();
    } catch (e) {
      throw Exception("Delete Account Failed: $e");
    }
  }
}
