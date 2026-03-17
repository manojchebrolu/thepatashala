import 'package:flutter/material.dart';

import '../models/classModel.dart';
import '../models/staffModel.dart';


class StaffProvider extends ChangeNotifier {
  StaffModel? _user;
  StaffModel? get user => _user;

  classModel? _Class;
  classModel? get Class => _Class;

  void setClass(classModel Class) {
    _Class = Class;
    notifyListeners(); // rebuild UI
  }

  void setUser(StaffModel user) {
    _user = user;
    notifyListeners(); // rebuild UI
  }

  void logout() {
    _user = null;
    _Class = null;
    notifyListeners();
  }
}