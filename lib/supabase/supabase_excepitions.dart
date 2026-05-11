import 'package:flutter_medico/supabase/supbase_error.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthExcep {
  AuthError handlerError(AuthException e) {
    switch (e.statusCode) {
      case '400':
        if (e.message.contains('credentials')) {
          return AuthError(
            'Invalid login credentials. Please check your email or password.',
          );
        }
        if (e.message.contains('already registered')) {
          return AuthError('This email is already registered.');
        }
        return AuthError('Bad request. Please verify the entered data.');

      case '401':
        return AuthError('Unauthorized. Please log in again.');

      case '422':
        if (e.message.contains('password')) {
          return AuthError(
            'Password is too weak. It must be at least 6 characters long.',
          );
        }
        return AuthError('The provided data is invalid or poorly formatted.');

      case '429':
        return AuthError(
          'Too many requests. Please wait a moment and try again.',
        );

      case '500':
      case '503':
        return AuthError('Server error. Please try again later.');

      default:
        // 2. Handling based on String matching (Network/Tokens)
        String errorMsg = e.message.toLowerCase();

        if (errorMsg.contains('network') || errorMsg.contains('connection')) {
          return AuthError(
            'Network failure. Please check your internet connection.',
          );
        }
        if (errorMsg.contains('timeout')) {
          return AuthError(
            'Connection timed out. The server is not responding.',
          );
        }
        if (errorMsg.contains('expired')) {
          return AuthError(
            'This link has expired. Please request a new password reset link.',
          );
        }
        if (errorMsg.contains('user not found')) {
          return AuthError('No user found with this information.');
        }

        // Default fallback
        return AuthError('An unexpected error occurred: ${e.message}');
    }
  }
}
