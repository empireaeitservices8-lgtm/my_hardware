import 'package:flutter/foundation.dart';

/// ViewModel managing user profile details and edit actions.
class ProfileViewModel extends ChangeNotifier {
  String _name = 'Anil Kumar';
  final String _phone = '+91 98765 43210';
  String _email = 'anil@example.com';

  String get name => _name;
  String get phone => _phone;
  String get email => _email;

  String get initials {
    final parts = _name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'U';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  void updateProfile({
    required String name,
    required String email,
  }) {
    if (name.trim().isNotEmpty) {
      _name = name.trim();
    }
    _email = email.trim();
    notifyListeners();
  }
}
