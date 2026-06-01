import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import '/backend/api_requests/api_manager.dart';
import 'backend/supabase/supabase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  /// DSL app state authMsg
  String _authMsg = '';
  String get authMsg => _authMsg;
  set authMsg(String value) {
    _authMsg = value;
  }

  /// DSL app state authBad
  bool _authBad = false;
  bool get authBad => _authBad;
  set authBad(bool value) {
    _authBad = value;
  }
}
