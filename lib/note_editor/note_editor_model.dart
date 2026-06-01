import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'note_editor_widget.dart' show NoteEditorWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class NoteEditorModel extends FlutterFlowModel<NoteEditorWidget> {
  ///  Local state fields for this page.

  String? color = '#FFFFFF';

  bool? pinned = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for NoteTitleField widget.
  FocusNode? noteTitleFieldFocusNode;
  TextEditingController? noteTitleFieldTextController;
  String? Function(BuildContext, String?)?
      noteTitleFieldTextControllerValidator;
  // State field(s) for NoteContentField widget.
  FocusNode? noteContentFieldFocusNode;
  TextEditingController? noteContentFieldTextController;
  String? Function(BuildContext, String?)?
      noteContentFieldTextControllerValidator;
  // State field(s) for PinToggle widget.
  bool? pinToggleValue;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  NotesRow? noteNew;
  // Stores action output result for [Backend Call - Update Row(s)] action in Button widget.
  List<NotesRow>? noteUpd;
  // Stores action output result for [Backend Call - Delete Row(s)] action in Button widget.
  List<NotesRow>? noteDeleted;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    noteTitleFieldFocusNode?.dispose();
    noteTitleFieldTextController?.dispose();

    noteContentFieldFocusNode?.dispose();
    noteContentFieldTextController?.dispose();
  }
}
