import '/auth/supabase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'tasks_widget.dart' show TasksWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TasksModel extends FlutterFlowModel<TasksWidget> {
  ///  Local state fields for this page.

  List<TaskRowStruct> tasksList = [];
  void addToTasksList(TaskRowStruct item) => tasksList.add(item);
  void removeFromTasksList(TaskRowStruct item) => tasksList.remove(item);
  void removeAtIndexFromTasksList(int index) => tasksList.removeAt(index);
  void insertAtIndexInTasksList(int index, TaskRowStruct item) =>
      tasksList.insert(index, item);
  void updateTasksListAtIndex(int index, Function(TaskRowStruct) updateFn) =>
      tasksList[index] = updateFn(tasksList[index]);

  List<HolidayStruct> holidays = [];
  void addToHolidays(HolidayStruct item) => holidays.add(item);
  void removeFromHolidays(HolidayStruct item) => holidays.remove(item);
  void removeAtIndexFromHolidays(int index) => holidays.removeAt(index);
  void insertAtIndexInHolidays(int index, HolidayStruct item) =>
      holidays.insert(index, item);
  void updateHolidaysAtIndex(int index, Function(HolidayStruct) updateFn) =>
      holidays[index] = updateFn(holidays[index]);

  DateTime? dueDate;

  bool? hasDate = false;

  String? importance = 'Normal';

  List<TaskRowV2Struct> tasksV2 = [];
  void addToTasksV2(TaskRowV2Struct item) => tasksV2.add(item);
  void removeFromTasksV2(TaskRowV2Struct item) => tasksV2.remove(item);
  void removeAtIndexFromTasksV2(int index) => tasksV2.removeAt(index);
  void insertAtIndexInTasksV2(int index, TaskRowV2Struct item) =>
      tasksV2.insert(index, item);
  void updateTasksV2AtIndex(int index, Function(TaskRowV2Struct) updateFn) =>
      tasksV2[index] = updateFn(tasksV2[index]);

  List<TaskRowV3Struct> tasksPending = [];
  void addToTasksPending(TaskRowV3Struct item) => tasksPending.add(item);
  void removeFromTasksPending(TaskRowV3Struct item) =>
      tasksPending.remove(item);
  void removeAtIndexFromTasksPending(int index) => tasksPending.removeAt(index);
  void insertAtIndexInTasksPending(int index, TaskRowV3Struct item) =>
      tasksPending.insert(index, item);
  void updateTasksPendingAtIndex(
          int index, Function(TaskRowV3Struct) updateFn) =>
      tasksPending[index] = updateFn(tasksPending[index]);

  List<TaskRowV3Struct> tasksDone = [];
  void addToTasksDone(TaskRowV3Struct item) => tasksDone.add(item);
  void removeFromTasksDone(TaskRowV3Struct item) => tasksDone.remove(item);
  void removeAtIndexFromTasksDone(int index) => tasksDone.removeAt(index);
  void insertAtIndexInTasksDone(int index, TaskRowV3Struct item) =>
      tasksDone.insert(index, item);
  void updateTasksDoneAtIndex(int index, Function(TaskRowV3Struct) updateFn) =>
      tasksDone[index] = updateFn(tasksDone[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (GetTasksPending)] action in Tasks widget.
  ApiCallResponse? pLoad;
  // Stores action output result for [Backend Call - API (GetTasksDone)] action in Tasks widget.
  ApiCallResponse? dLoad;
  // Stores action output result for [Backend Call - API (GetHolidaysV5)] action in Tasks widget.
  ApiCallResponse? hLoad;
  // Stores action output result for [Backend Call - Update Row(s)] action in IconButton widget.
  List<TasksRow>? tgP;
  // Stores action output result for [Backend Call - API (GetTasksPending)] action in IconButton widget.
  ApiCallResponse? pTgP;
  // Stores action output result for [Backend Call - API (GetTasksDone)] action in IconButton widget.
  ApiCallResponse? dTgP;
  // Stores action output result for [Backend Call - Delete Row(s)] action in IconButton widget.
  List<TasksRow>? dlP;
  // Stores action output result for [Backend Call - API (GetTasksPending)] action in IconButton widget.
  ApiCallResponse? pDlP;
  // Stores action output result for [Backend Call - API (GetTasksDone)] action in IconButton widget.
  ApiCallResponse? dDlP;
  // Stores action output result for [Backend Call - Update Row(s)] action in IconButton widget.
  List<TasksRow>? tgD;
  // Stores action output result for [Backend Call - API (GetTasksPending)] action in IconButton widget.
  ApiCallResponse? pTgD;
  // Stores action output result for [Backend Call - API (GetTasksDone)] action in IconButton widget.
  ApiCallResponse? dTgD;
  // Stores action output result for [Backend Call - Delete Row(s)] action in IconButton widget.
  List<TasksRow>? dlD;
  // Stores action output result for [Backend Call - API (GetTasksPending)] action in IconButton widget.
  ApiCallResponse? pDlD;
  // Stores action output result for [Backend Call - API (GetTasksDone)] action in IconButton widget.
  ApiCallResponse? dDlD;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
