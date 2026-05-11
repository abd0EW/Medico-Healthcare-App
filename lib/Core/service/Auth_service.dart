import 'package:flutter_medico/Core/service/supabase_client.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final client = SupabaseClientService.client;

  Future<AuthResponse> login({
    required String email,
    required String password,
  }) {
    return client.auth.signInWithPassword(email: email, password: password);
  }

  Future<AuthResponse> signUp({
    required String email,
    required String password,
  }) {
    return client.auth.signUp(email: email, password: password);
  }

  Future<void> logout() async {
    return await client.auth.signOut();
  }

  Future<void> resetPassword(String email) {
    return client.auth.resetPasswordForEmail(
      email,
      redirectTo: "ramzy.medico.app://reset-password/",
    );
  }

  Future<void> updatePassword(String password) {
    return client.auth.updateUser(UserAttributes(password: password));
  }

  Future<void> deleteAccount() async {
    try {
      final user = client.auth.currentUser;

      if (user != null) {
        print("بدء عملية الحذف للمستخدم: ${user.id}");

        // بننادي الوظيفة اللي كتبناها في الـ SQL فوق
        await client.rpc('delete_user_forever');

        print("تم حذف البيانات والحساب بنجاح!");

        await client.auth.signOut();
      }
    } catch (e) {
      print("حدث خطأ أثناء الحذف: $e");
    }
  }
}
