import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'task_editor_model.dart';
export 'task_editor_model.dart';

/// Edit a task: title, optional description, importance, status.
class TaskEditorWidget extends StatefulWidget {
  const TaskEditorWidget({
    super.key,
    this.taskId,
    this.initTitle,
    this.initDescription,
    this.initImportance,
    this.initDone,
  });

  final String? taskId;
  final String? initTitle;
  final String? initDescription;
  final String? initImportance;
  final bool? initDone;

  static String routeName = 'TaskEditor';
  static String routePath = '/task-editor';

  @override
  State<TaskEditorWidget> createState() => _TaskEditorWidgetState();
}

class _TaskEditorWidgetState extends State<TaskEditorWidget> {
  late TaskEditorModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TaskEditorModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      safeSetState(() {
        _model.taskEditTitleTextController?.text = widget!.initTitle!;
      });
      safeSetState(() {
        _model.taskEditDescTextController?.text = widget!.initDescription!;
      });
      _model.importance = widget!.initImportance;
      safeSetState(() {});
      _model.done = widget!.initDone;
      safeSetState(() {});
    });

    _model.taskEditTitleTextController ??= TextEditingController();
    _model.taskEditTitleFocusNode ??= FocusNode();

    _model.taskEditDescTextController ??= TextEditingController();
    _model.taskEditDescFocusNode ??= FocusNode();

    _model.taskEditDoneValue = _model.done!;
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          automaticallyImplyLeading: true,
          title: Text(
            'Tarea',
            style: FlutterFlowTheme.of(context).titleLarge.override(
                  font: GoogleFonts.interTight(
                    fontWeight: FontWeight.w600,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleLarge.fontStyle,
                  ),
                  fontSize: 22.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w600,
                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Container(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: _model.taskEditTitleTextController,
                      focusNode: _model.taskEditTitleFocusNode,
                      obscureText: false,
                      decoration: InputDecoration(
                        labelText: 'Título',
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0x00000000),
                            width: 1.0,
                          ),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(4.0),
                            topRight: Radius.circular(4.0),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0x00000000),
                            width: 1.0,
                          ),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(4.0),
                            topRight: Radius.circular(4.0),
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0x00000000),
                            width: 1.0,
                          ),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(4.0),
                            topRight: Radius.circular(4.0),
                          ),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0x00000000),
                            width: 1.0,
                          ),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(4.0),
                            topRight: Radius.circular(4.0),
                          ),
                        ),
                        filled: true,
                      ),
                      style: TextStyle(),
                      maxLines: null,
                      validator: _model.taskEditTitleTextControllerValidator
                          .asValidator(context),
                    ),
                    TextFormField(
                      controller: _model.taskEditDescTextController,
                      focusNode: _model.taskEditDescFocusNode,
                      obscureText: false,
                      decoration: InputDecoration(
                        labelText: 'Descripción (opcional)',
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0x00000000),
                            width: 1.0,
                          ),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(4.0),
                            topRight: Radius.circular(4.0),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0x00000000),
                            width: 1.0,
                          ),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(4.0),
                            topRight: Radius.circular(4.0),
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0x00000000),
                            width: 1.0,
                          ),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(4.0),
                            topRight: Radius.circular(4.0),
                          ),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0x00000000),
                            width: 1.0,
                          ),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(4.0),
                            topRight: Radius.circular(4.0),
                          ),
                        ),
                        filled: true,
                      ),
                      style: TextStyle(),
                      maxLines: 5,
                      validator: _model.taskEditDescTextControllerValidator
                          .asValidator(context),
                    ),
                    FlutterFlowDropDown<String>(
                      controller: _model.taskEditImportanceValueController ??=
                          FormFieldController<String>(
                        _model.taskEditImportanceValue ??= _model.importance,
                      ),
                      options: ['Alta', 'Normal', 'Baja'],
                      onChanged: (val) async {
                        safeSetState(
                            () => _model.taskEditImportanceValue = val);
                        _model.importance = _model.taskEditImportanceValue;
                        safeSetState(() {});
                      },
                      textStyle:
                          FlutterFlowTheme.of(context).bodyMedium.override(
                                font: GoogleFonts.inter(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                      icon: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: FlutterFlowTheme.of(context).secondaryText,
                        size: 24.0,
                      ),
                      fillColor:
                          FlutterFlowTheme.of(context).secondaryBackground,
                      elevation: 2.0,
                      borderColor: FlutterFlowTheme.of(context).alternate,
                      borderWidth: 1.0,
                      borderRadius: 8.0,
                      margin:
                          EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                      hidesUnderline: true,
                      isOverButton: false,
                      isSearchable: false,
                      isMultiSelect: false,
                      labelText: 'Importancia',
                      labelTextStyle: TextStyle(),
                    ),
                    Container(
                      child: custom_widgets.TaskDateButtonV2(
                        taskId: widget!.taskId,
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Switch(
                          value: _model.taskEditDoneValue!,
                          onChanged: (newValue) async {
                            safeSetState(
                                () => _model.taskEditDoneValue = newValue!);
                            if (newValue!) {
                              _model.done = _model.taskEditDoneValue;
                              safeSetState(() {});
                            } else {
                              _model.done = _model.taskEditDoneValue;
                              safeSetState(() {});
                            }
                          },
                          activeColor: FlutterFlowTheme.of(context).primary,
                          activeTrackColor:
                              FlutterFlowTheme.of(context).accent1,
                          inactiveTrackColor:
                              FlutterFlowTheme.of(context).primaryBackground,
                          inactiveThumbColor:
                              FlutterFlowTheme.of(context).secondaryText,
                        ),
                        Container(
                          width: 8.0,
                        ),
                        Text(
                          'Completada',
                          style: TextStyle(),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.all(14.0),
                      child: FFButtonWidget(
                        onPressed: () async {
                          if (_model.taskEditTitleTextController.text == null ||
                              _model.taskEditTitleTextController.text == '') {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Escribe un título',
                                  style: TextStyle(),
                                ),
                                duration: Duration(milliseconds: 4000),
                              ),
                            );
                          } else {
                            await TasksTable().update(
                              data: {
                                'title':
                                    _model.taskEditTitleTextController.text,
                                'description':
                                    _model.taskEditDescTextController.text,
                                'importance': _model.importance,
                                'done': _model.done,
                              },
                              matchingRows: (rows) => rows.eqOrNull(
                                'id',
                                widget!.taskId,
                              ),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Tarea actualizada',
                                  style: TextStyle(),
                                ),
                                duration: Duration(milliseconds: 4000),
                              ),
                            );

                            context.pushNamed(TasksWidget.routeName);
                          }

                          safeSetState(() {});
                        },
                        text: 'Guardar',
                        icon: Icon(
                          Icons.save,
                          size: 20.0,
                        ),
                        options: FFButtonOptions(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          iconColor: Colors.white,
                          color: FlutterFlowTheme.of(context).primary,
                          textStyle: TextStyle(
                            color: Colors.white,
                          ),
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                    ),
                    FFButtonWidget(
                      onPressed: () async {
                        var confirmDialogResponse = await showDialog<bool>(
                              context: context,
                              builder: (alertDialogContext) {
                                return AlertDialog(
                                  title: Text('Eliminar tarea'),
                                  content: Text(
                                      '¿Seguro que quieres eliminar esta tarea?'),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(
                                          alertDialogContext, false),
                                      child: Text('Cancelar'),
                                    ),
                                    TextButton(
                                      onPressed: () => Navigator.pop(
                                          alertDialogContext, true),
                                      child: Text('Eliminar'),
                                    ),
                                  ],
                                );
                              },
                            ) ??
                            false;
                        await TasksTable().delete(
                          matchingRows: (rows) => rows.eqOrNull(
                            'id',
                            widget!.taskId,
                          ),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Tarea eliminada',
                              style: TextStyle(),
                            ),
                            duration: Duration(milliseconds: 4000),
                          ),
                        );

                        context.pushNamed(TasksWidget.routeName);

                        safeSetState(() {});
                      },
                      text: 'Eliminar',
                      icon: Icon(
                        Icons.delete_outline,
                        size: 20.0,
                      ),
                      options: FFButtonOptions(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        iconColor: FlutterFlowTheme.of(context).error,
                        color: Colors.transparent,
                        textStyle: TextStyle(
                          color: FlutterFlowTheme.of(context).error,
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ].divide(SizedBox(height: 16.0)),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
