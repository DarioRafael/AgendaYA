import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'calendar_widget.dart' show CalendarWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CalendarModel extends FlutterFlowModel<CalendarWidget> {
  ///  Local state fields for this page.

  List<HolidayStruct> holidays = [];
  void addToHolidays(HolidayStruct item) => holidays.add(item);
  void removeFromHolidays(HolidayStruct item) => holidays.remove(item);
  void removeAtIndexFromHolidays(int index) => holidays.removeAt(index);
  void insertAtIndexInHolidays(int index, HolidayStruct item) =>
      holidays.insert(index, item);
  void updateHolidaysAtIndex(int index, Function(HolidayStruct) updateFn) =>
      holidays[index] = updateFn(holidays[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (GetHolidaysV6)] action in Calendar widget.
  ApiCallResponse? calHolidays;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
