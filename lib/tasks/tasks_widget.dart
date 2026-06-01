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
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'tasks_model.dart';
export 'tasks_model.dart';

/// User to-do tasks plus 2026 public holidays from the API.
class TasksWidget extends StatefulWidget {
  const TasksWidget({super.key});

  static String routeName = 'Tasks';
  static String routePath = '/tasks';

  @override
  State<TasksWidget> createState() => _TasksWidgetState();
}

class _TasksWidgetState extends State<TasksWidget> {
  late TasksModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TasksModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.pLoad = await TasksV6APIGroup.getTasksPendingCall.call(
        token: currentJwtToken,
      );

      _model.tasksPending = ((_model.pLoad?.jsonBody ?? '')
              .toList()
              .map<TaskRowV3Struct?>(TaskRowV3Struct.maybeFromMap)
              .toList() as Iterable<TaskRowV3Struct?>)
          .withoutNulls
          .toList()
          .cast<TaskRowV3Struct>();
      safeSetState(() {});
      _model.dLoad = await TasksV6APIGroup.getTasksDoneCall.call(
        token: currentJwtToken,
      );

      _model.tasksDone = ((_model.dLoad?.jsonBody ?? '')
              .toList()
              .map<TaskRowV3Struct?>(TaskRowV3Struct.maybeFromMap)
              .toList() as Iterable<TaskRowV3Struct?>)
          .withoutNulls
          .toList()
          .cast<TaskRowV3Struct>();
      safeSetState(() {});
      _model.hLoad = await HolidaysV5APIGroup.getHolidaysV5Call.call();

      _model.holidays = ((_model.hLoad?.jsonBody ?? '')
              .toList()
              .map<HolidayStruct?>(HolidayStruct.maybeFromMap)
              .toList() as Iterable<HolidayStruct?>)
          .withoutNulls
          .toList()
          .cast<HolidayStruct>();
      safeSetState(() {});
    });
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
            'Tareas',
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
                    Text(
                      'Mis tareas',
                      style: FlutterFlowTheme.of(context).titleMedium.override(
                            font: GoogleFonts.interTight(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleMedium
                                .fontStyle,
                          ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(
                          color: FlutterFlowTheme.of(context).alternate,
                          width: 1.0,
                        ),
                      ),
                      child: Container(
                        child: custom_widgets.TaskComposer(),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Pendientes',
                          style:
                              FlutterFlowTheme.of(context).titleSmall.override(
                                    font: GoogleFonts.interTight(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                        ),
                        Builder(
                          builder: (context) {
                            final tasksPendingItem =
                                _model.tasksPending.toList();

                            return ListView.separated(
                              padding: EdgeInsets.zero,
                              primary: false,
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              itemCount: tasksPendingItem.length,
                              separatorBuilder: (_, __) =>
                                  SizedBox(height: 8.0),
                              itemBuilder: (context, tasksPendingItemIndex) {
                                final tasksPendingItemItem =
                                    tasksPendingItem[tasksPendingItemIndex];
                                return InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    context.pushNamed(
                                      TaskEditorWidget.routeName,
                                      queryParameters: {
                                        'taskId': serializeParam(
                                          tasksPendingItemItem.id,
                                          ParamType.String,
                                        ),
                                        'initTitle': serializeParam(
                                          tasksPendingItemItem.title,
                                          ParamType.String,
                                        ),
                                        'initDescription': serializeParam(
                                          tasksPendingItemItem.description,
                                          ParamType.String,
                                        ),
                                        'initImportance': serializeParam(
                                          tasksPendingItemItem.importance,
                                          ParamType.String,
                                        ),
                                        'initDone': serializeParam(
                                          tasksPendingItemItem.done,
                                          ParamType.bool,
                                        ),
                                      }.withoutNulls,
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .alternate,
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          12.0, 10.0, 12.0, 10.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          if (tasksPendingItemItem.done)
                                            Icon(
                                              Icons.check_circle,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .success,
                                              size: 24.0,
                                            ),
                                          if (!tasksPendingItemItem.done)
                                            Icon(
                                              Icons.radio_button_unchecked,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 24.0,
                                            ),
                                          Expanded(
                                            flex: 1,
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  tasksPendingItemItem.title,
                                                  maxLines: 1,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    if (tasksPendingItemItem
                                                            .importance ==
                                                        'Alta')
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              Color(0xFFD93025),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      8.0,
                                                                      2.0,
                                                                      8.0,
                                                                      2.0),
                                                          child: Text(
                                                            'Alta',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Colors
                                                                      .white,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                    if (tasksPendingItemItem
                                                            .importance ==
                                                        'Normal')
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              Color(0xFF1A73E8),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      8.0,
                                                                      2.0,
                                                                      8.0,
                                                                      2.0),
                                                          child: Text(
                                                            'Normal',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Colors
                                                                      .white,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                    if (tasksPendingItemItem
                                                            .importance ==
                                                        'Baja')
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              Color(0xFF80868B),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      8.0,
                                                                      2.0,
                                                                      8.0,
                                                                      2.0),
                                                          child: Text(
                                                            'Baja',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Colors
                                                                      .white,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ].divide(SizedBox(height: 4.0)),
                                            ),
                                          ),
                                          FlutterFlowIconButton(
                                            buttonSize: 40.0,
                                            icon: Icon(
                                              Icons.swap_horiz,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 20.0,
                                            ),
                                            onPressed: () async {
                                              await TasksTable().update(
                                                data: {
                                                  'done': !tasksPendingItemItem
                                                      .done,
                                                },
                                                matchingRows: (rows) =>
                                                    rows.eqOrNull(
                                                  'id',
                                                  tasksPendingItemItem.id,
                                                ),
                                              );
                                              _model.pTgP =
                                                  await TasksV6APIGroup
                                                      .getTasksPendingCall
                                                      .call(
                                                token: currentJwtToken,
                                              );

                                              _model.tasksPending = ((_model.pTgP
                                                                  ?.jsonBody ??
                                                              '')
                                                          .toList()
                                                          .map<TaskRowV3Struct?>(
                                                              TaskRowV3Struct
                                                                  .maybeFromMap)
                                                          .toList()
                                                      as Iterable<
                                                          TaskRowV3Struct?>)
                                                  .withoutNulls
                                                  .toList()
                                                  .cast<TaskRowV3Struct>();
                                              safeSetState(() {});
                                              _model.dTgP =
                                                  await TasksV6APIGroup
                                                      .getTasksDoneCall
                                                      .call(
                                                token: currentJwtToken,
                                              );

                                              _model.tasksDone = ((_model
                                                                  .dTgP?.jsonBody ??
                                                              '')
                                                          .toList()
                                                          .map<TaskRowV3Struct?>(
                                                              TaskRowV3Struct
                                                                  .maybeFromMap)
                                                          .toList()
                                                      as Iterable<
                                                          TaskRowV3Struct?>)
                                                  .withoutNulls
                                                  .toList()
                                                  .cast<TaskRowV3Struct>();
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          FlutterFlowIconButton(
                                            buttonSize: 40.0,
                                            icon: Icon(
                                              Icons.delete_outline,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              size: 20.0,
                                            ),
                                            onPressed: () async {
                                              var confirmDialogResponse =
                                                  await showDialog<bool>(
                                                        context: context,
                                                        builder:
                                                            (alertDialogContext) {
                                                          return AlertDialog(
                                                            title: Text(
                                                                'Eliminar tarea'),
                                                            content: Text(
                                                                '¿Seguro que quieres eliminar esta tarea?'),
                                                            actions: [
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        alertDialogContext,
                                                                        false),
                                                                child: Text(
                                                                    'Cancelar'),
                                                              ),
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        alertDialogContext,
                                                                        true),
                                                                child: Text(
                                                                    'Eliminar'),
                                                              ),
                                                            ],
                                                          );
                                                        },
                                                      ) ??
                                                      false;
                                              await TasksTable().delete(
                                                matchingRows: (rows) =>
                                                    rows.eqOrNull(
                                                  'id',
                                                  tasksPendingItemItem.id,
                                                ),
                                              );
                                              _model.pDlP =
                                                  await TasksV6APIGroup
                                                      .getTasksPendingCall
                                                      .call(
                                                token: currentJwtToken,
                                              );

                                              _model.tasksPending = ((_model.pDlP
                                                                  ?.jsonBody ??
                                                              '')
                                                          .toList()
                                                          .map<TaskRowV3Struct?>(
                                                              TaskRowV3Struct
                                                                  .maybeFromMap)
                                                          .toList()
                                                      as Iterable<
                                                          TaskRowV3Struct?>)
                                                  .withoutNulls
                                                  .toList()
                                                  .cast<TaskRowV3Struct>();
                                              safeSetState(() {});
                                              _model.dDlP =
                                                  await TasksV6APIGroup
                                                      .getTasksDoneCall
                                                      .call(
                                                token: currentJwtToken,
                                              );

                                              _model.tasksDone = ((_model
                                                                  .dDlP?.jsonBody ??
                                                              '')
                                                          .toList()
                                                          .map<TaskRowV3Struct?>(
                                                              TaskRowV3Struct
                                                                  .maybeFromMap)
                                                          .toList()
                                                      as Iterable<
                                                          TaskRowV3Struct?>)
                                                  .withoutNulls
                                                  .toList()
                                                  .cast<TaskRowV3Struct>();
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                        ].divide(SizedBox(width: 8.0)),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                        Text(
                          'Completadas',
                          style: FlutterFlowTheme.of(context)
                              .titleSmall
                              .override(
                                font: GoogleFonts.interTight(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontStyle,
                              ),
                        ),
                        Builder(
                          builder: (context) {
                            final tasksDoneItem = _model.tasksDone.toList();

                            return ListView.separated(
                              padding: EdgeInsets.zero,
                              primary: false,
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              itemCount: tasksDoneItem.length,
                              separatorBuilder: (_, __) =>
                                  SizedBox(height: 8.0),
                              itemBuilder: (context, tasksDoneItemIndex) {
                                final tasksDoneItemItem =
                                    tasksDoneItem[tasksDoneItemIndex];
                                return InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    context.pushNamed(
                                      TaskEditorWidget.routeName,
                                      queryParameters: {
                                        'taskId': serializeParam(
                                          tasksDoneItemItem.id,
                                          ParamType.String,
                                        ),
                                        'initTitle': serializeParam(
                                          tasksDoneItemItem.title,
                                          ParamType.String,
                                        ),
                                        'initDescription': serializeParam(
                                          tasksDoneItemItem.description,
                                          ParamType.String,
                                        ),
                                        'initImportance': serializeParam(
                                          tasksDoneItemItem.importance,
                                          ParamType.String,
                                        ),
                                        'initDone': serializeParam(
                                          tasksDoneItemItem.done,
                                          ParamType.bool,
                                        ),
                                      }.withoutNulls,
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .alternate,
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          12.0, 10.0, 12.0, 10.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          if (tasksDoneItemItem.done)
                                            Icon(
                                              Icons.check_circle,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .success,
                                              size: 24.0,
                                            ),
                                          if (!tasksDoneItemItem.done)
                                            Icon(
                                              Icons.radio_button_unchecked,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 24.0,
                                            ),
                                          Expanded(
                                            flex: 1,
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  tasksDoneItemItem.title,
                                                  maxLines: 1,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    if (tasksDoneItemItem
                                                            .importance ==
                                                        'Alta')
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              Color(0xFFD93025),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      8.0,
                                                                      2.0,
                                                                      8.0,
                                                                      2.0),
                                                          child: Text(
                                                            'Alta',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Colors
                                                                      .white,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                    if (tasksDoneItemItem
                                                            .importance ==
                                                        'Normal')
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              Color(0xFF1A73E8),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      8.0,
                                                                      2.0,
                                                                      8.0,
                                                                      2.0),
                                                          child: Text(
                                                            'Normal',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Colors
                                                                      .white,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                    if (tasksDoneItemItem
                                                            .importance ==
                                                        'Baja')
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              Color(0xFF80868B),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      8.0,
                                                                      2.0,
                                                                      8.0,
                                                                      2.0),
                                                          child: Text(
                                                            'Baja',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Colors
                                                                      .white,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                  ].divide(
                                                      SizedBox(width: 6.0)),
                                                ),
                                              ].divide(SizedBox(height: 4.0)),
                                            ),
                                          ),
                                          FlutterFlowIconButton(
                                            buttonSize: 40.0,
                                            icon: Icon(
                                              Icons.swap_horiz,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 20.0,
                                            ),
                                            onPressed: () async {
                                              await TasksTable().update(
                                                data: {
                                                  'done':
                                                      !tasksDoneItemItem.done,
                                                },
                                                matchingRows: (rows) =>
                                                    rows.eqOrNull(
                                                  'id',
                                                  tasksDoneItemItem.id,
                                                ),
                                              );
                                              _model.pTgD =
                                                  await TasksV6APIGroup
                                                      .getTasksPendingCall
                                                      .call(
                                                token: currentJwtToken,
                                              );

                                              _model.tasksPending = ((_model.pTgD
                                                                  ?.jsonBody ??
                                                              '')
                                                          .toList()
                                                          .map<TaskRowV3Struct?>(
                                                              TaskRowV3Struct
                                                                  .maybeFromMap)
                                                          .toList()
                                                      as Iterable<
                                                          TaskRowV3Struct?>)
                                                  .withoutNulls
                                                  .toList()
                                                  .cast<TaskRowV3Struct>();
                                              safeSetState(() {});
                                              _model.dTgD =
                                                  await TasksV6APIGroup
                                                      .getTasksDoneCall
                                                      .call(
                                                token: currentJwtToken,
                                              );

                                              _model.tasksDone = ((_model
                                                                  .dTgD?.jsonBody ??
                                                              '')
                                                          .toList()
                                                          .map<TaskRowV3Struct?>(
                                                              TaskRowV3Struct
                                                                  .maybeFromMap)
                                                          .toList()
                                                      as Iterable<
                                                          TaskRowV3Struct?>)
                                                  .withoutNulls
                                                  .toList()
                                                  .cast<TaskRowV3Struct>();
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                          FlutterFlowIconButton(
                                            buttonSize: 40.0,
                                            icon: Icon(
                                              Icons.delete_outline,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .error,
                                              size: 20.0,
                                            ),
                                            onPressed: () async {
                                              var confirmDialogResponse =
                                                  await showDialog<bool>(
                                                        context: context,
                                                        builder:
                                                            (alertDialogContext) {
                                                          return AlertDialog(
                                                            title: Text(
                                                                'Eliminar tarea'),
                                                            content: Text(
                                                                '¿Seguro que quieres eliminar esta tarea?'),
                                                            actions: [
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        alertDialogContext,
                                                                        false),
                                                                child: Text(
                                                                    'Cancelar'),
                                                              ),
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        alertDialogContext,
                                                                        true),
                                                                child: Text(
                                                                    'Eliminar'),
                                                              ),
                                                            ],
                                                          );
                                                        },
                                                      ) ??
                                                      false;
                                              await TasksTable().delete(
                                                matchingRows: (rows) =>
                                                    rows.eqOrNull(
                                                  'id',
                                                  tasksDoneItemItem.id,
                                                ),
                                              );
                                              _model.pDlD =
                                                  await TasksV6APIGroup
                                                      .getTasksPendingCall
                                                      .call(
                                                token: currentJwtToken,
                                              );

                                              _model.tasksPending = ((_model.pDlD
                                                                  ?.jsonBody ??
                                                              '')
                                                          .toList()
                                                          .map<TaskRowV3Struct?>(
                                                              TaskRowV3Struct
                                                                  .maybeFromMap)
                                                          .toList()
                                                      as Iterable<
                                                          TaskRowV3Struct?>)
                                                  .withoutNulls
                                                  .toList()
                                                  .cast<TaskRowV3Struct>();
                                              safeSetState(() {});
                                              _model.dDlD =
                                                  await TasksV6APIGroup
                                                      .getTasksDoneCall
                                                      .call(
                                                token: currentJwtToken,
                                              );

                                              _model.tasksDone = ((_model
                                                                  .dDlD?.jsonBody ??
                                                              '')
                                                          .toList()
                                                          .map<TaskRowV3Struct?>(
                                                              TaskRowV3Struct
                                                                  .maybeFromMap)
                                                          .toList()
                                                      as Iterable<
                                                          TaskRowV3Struct?>)
                                                  .withoutNulls
                                                  .toList()
                                                  .cast<TaskRowV3Struct>();
                                              safeSetState(() {});

                                              safeSetState(() {});
                                            },
                                          ),
                                        ].divide(SizedBox(width: 8.0)),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ].divide(SizedBox(height: 8.0)),
                    ),
                  ].divide(SizedBox(height: 14.0)),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
