import '/auth/supabase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'auth_login_sheet_model.dart';
export 'auth_login_sheet_model.dart';

/// Modal bottom sheet to sign in with email and password.
class AuthLoginSheetWidget extends StatefulWidget {
  const AuthLoginSheetWidget({super.key});

  @override
  State<AuthLoginSheetWidget> createState() => _AuthLoginSheetWidgetState();
}

class _AuthLoginSheetWidgetState extends State<AuthLoginSheetWidget> {
  late AuthLoginSheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AuthLoginSheetModel());

    _model.loginEmailFieldTextController ??= TextEditingController();
    _model.loginEmailFieldFocusNode ??= FocusNode();

    _model.loginPasswordFieldTextController ??= TextEditingController();
    _model.loginPasswordFieldFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              alignment: AlignmentDirectional(0.0, 0.0),
              child: Container(
                width: 40.0,
                height: 4.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).alternate,
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
            ),
            Text(
              'Iniciar sesión',
              style: FlutterFlowTheme.of(context).titleLarge.override(
                    font: GoogleFonts.interTight(
                      fontWeight:
                          FlutterFlowTheme.of(context).titleLarge.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleLarge.fontStyle,
                    ),
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).titleLarge.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleLarge.fontStyle,
                  ),
            ),
            TextFormField(
              controller: _model.loginEmailFieldTextController,
              focusNode: _model.loginEmailFieldFocusNode,
              obscureText: false,
              decoration: InputDecoration(
                labelText: 'Correo electrónico',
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
              keyboardType: TextInputType.emailAddress,
              validator: _model.loginEmailFieldTextControllerValidator
                  .asValidator(context),
            ),
            TextFormField(
              controller: _model.loginPasswordFieldTextController,
              focusNode: _model.loginPasswordFieldFocusNode,
              obscureText: !_model.loginPasswordFieldVisibility,
              decoration: InputDecoration(
                labelText: 'Contraseña',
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
                suffixIcon: InkWell(
                  onTap: () async {
                    safeSetState(() => _model.loginPasswordFieldVisibility =
                        !_model.loginPasswordFieldVisibility);
                  },
                  focusNode: FocusNode(skipTraversal: true),
                  child: Icon(
                    _model.loginPasswordFieldVisibility
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    size: 22,
                  ),
                ),
              ),
              style: TextStyle(),
              validator: _model.loginPasswordFieldTextControllerValidator
                  .asValidator(context),
            ),
            if (FFAppState().authBad)
              Text(
                FFAppState().authMsg,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: FlutterFlowTheme.of(context).error,
                ),
              ),
            Padding(
              padding: EdgeInsets.all(14.0),
              child: FFButtonWidget(
                onPressed: () async {
                  Function() _navigate = () {};
                  if (_model.loginEmailFieldTextController.text == null ||
                      _model.loginEmailFieldTextController.text == '') {
                    FFAppState().authMsg = 'Escribe tu correo electrónico';
                    safeSetState(() {});
                    FFAppState().authBad = true;
                    safeSetState(() {});
                  } else {
                    if (_model.loginPasswordFieldTextController.text == null ||
                        _model.loginPasswordFieldTextController.text == '') {
                      FFAppState().authMsg = 'Escribe tu contraseña';
                      safeSetState(() {});
                      FFAppState().authBad = true;
                      safeSetState(() {});
                    } else {
                      FFAppState().authBad = false;
                      safeSetState(() {});
                      GoRouter.of(context).prepareAuthEvent();

                      final user = await authManager.signInWithEmail(
                        context,
                        _model.loginEmailFieldTextController.text,
                        _model.loginPasswordFieldTextController.text,
                      );
                      if (user == null) {
                        return;
                      }

                      _navigate = () => context.goNamedAuth(
                          NotesHomeWidget.routeName, context.mounted);
                    }
                  }

                  _navigate();
                },
                text: 'Entrar',
                icon: Icon(
                  Icons.login,
                  size: 20.0,
                ),
                options: FFButtonOptions(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  iconPadding:
                      EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  iconColor: Colors.white,
                  color: FlutterFlowTheme.of(context).primary,
                  textStyle: TextStyle(
                    color: Colors.white,
                  ),
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
            ),
          ].divide(SizedBox(height: 14.0)),
        ),
      ),
    );
  }
}
