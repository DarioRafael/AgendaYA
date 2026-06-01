import '/auth/supabase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'auth_signup_sheet_widget.dart' show AuthSignupSheetWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AuthSignupSheetModel extends FlutterFlowModel<AuthSignupSheetWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for SignupEmailField widget.
  FocusNode? signupEmailFieldFocusNode;
  TextEditingController? signupEmailFieldTextController;
  String? Function(BuildContext, String?)?
      signupEmailFieldTextControllerValidator;
  // State field(s) for SignupPasswordField widget.
  FocusNode? signupPasswordFieldFocusNode;
  TextEditingController? signupPasswordFieldTextController;
  late bool signupPasswordFieldVisibility;
  String? Function(BuildContext, String?)?
      signupPasswordFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {
    signupPasswordFieldVisibility = false;
  }

  @override
  void dispose() {
    signupEmailFieldFocusNode?.dispose();
    signupEmailFieldTextController?.dispose();

    signupPasswordFieldFocusNode?.dispose();
    signupPasswordFieldTextController?.dispose();
  }
}
