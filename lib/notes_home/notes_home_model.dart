import '/auth/supabase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'notes_home_widget.dart' show NotesHomeWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class NotesHomeModel extends FlutterFlowModel<NotesHomeWidget> {
  ///  Local state fields for this page.

  List<NoteRowStruct> notesList = [];
  void addToNotesList(NoteRowStruct item) => notesList.add(item);
  void removeFromNotesList(NoteRowStruct item) => notesList.remove(item);
  void removeAtIndexFromNotesList(int index) => notesList.removeAt(index);
  void insertAtIndexInNotesList(int index, NoteRowStruct item) =>
      notesList.insert(index, item);
  void updateNotesListAtIndex(int index, Function(NoteRowStruct) updateFn) =>
      notesList[index] = updateFn(notesList[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (GetNotesAuth)] action in NotesHome widget.
  ApiCallResponse? notesApi;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
