import '/auth/supabase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'sketch_page_widget.dart' show SketchPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SketchPageModel extends FlutterFlowModel<SketchPageWidget> {
  ///  Local state fields for this page.

  List<SketchRowStruct> sketchesList = [];
  void addToSketchesList(SketchRowStruct item) => sketchesList.add(item);
  void removeFromSketchesList(SketchRowStruct item) =>
      sketchesList.remove(item);
  void removeAtIndexFromSketchesList(int index) => sketchesList.removeAt(index);
  void insertAtIndexInSketchesList(int index, SketchRowStruct item) =>
      sketchesList.insert(index, item);
  void updateSketchesListAtIndex(
          int index, Function(SketchRowStruct) updateFn) =>
      sketchesList[index] = updateFn(sketchesList[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (GetSketchesAuth)] action in SketchPage widget.
  ApiCallResponse? sketchApi;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
