import 'package:flutter/foundation.dart';

enum UserRole { none, seller, customer }

class RoleController extends ChangeNotifier {
  UserRole _role = UserRole.none;
  UserRole get role => _role;

  void setRole(UserRole role) {
    _role = role;
    notifyListeners();
  }
}