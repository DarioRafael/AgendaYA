import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'task_editor_widget.dart' show TaskEditorWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TaskEditorModel extends FlutterFlowModel<TaskEditorWidget> {
  ///  Local state fields for this page.

  String? importance = 'Normal';

  bool? done = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TaskEditTitle widget.
  FocusNode? taskEditTitleFocusNode;
  TextEditingController? taskEditTitleTextController;
  String? Function(BuildContext, String?)? taskEditTitleTextControllerValidator;
  // State field(s) for TaskEditDesc widget.
  FocusNode? taskEditDescFocusNode;
  TextEditingController? taskEditDescTextController;
  String? Function(BuildContext, String?)? taskEditDescTextControllerValidator;
  // State field(s) for TaskEditImportance widget.
  String? taskEditImportanceValue;
  FormFieldController<String>? taskEditImportanceValueController;
  // State field(s) for TaskEditDone widget.
  bool? taskEditDoneValue;
  // Stores action output result for [Backend Call - Update Row(s)] action in Button widget.
  List<TasksRow>? teUpd;
  // Stores action output result for [Backend Call - Delete Row(s)] action in Button widget.
  List<TasksRow>? teDel;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    taskEditTitleFocusNode?.dispose();
    taskEditTitleTextController?.dispose();

    taskEditDescFocusNode?.dispose();
    taskEditDescTextController?.dispose();
  }
}
