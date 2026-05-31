import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'add_food_page_widget.dart' show AddFoodPageWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class AddFoodPageModel extends FlutterFlowModel<AddFoodPageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for nombreplat widget.
  FocusNode? nombreplatFocusNode;
  TextEditingController? nombreplatTextController;
  String? Function(BuildContext, String?)? nombreplatTextControllerValidator;
  String? _nombreplatTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Nombre del Platillo is required';
    }

    return null;
  }

  // State field(s) for radio_tipo widget.
  FormFieldController<String>? radioTipoValueController;
  // State field(s) for chk_favorito widget.
  bool? chkFavoritoValue;
  DateTime? datePicked;

  @override
  void initState(BuildContext context) {
    nombreplatTextControllerValidator = _nombreplatTextControllerValidator;
  }

  @override
  void dispose() {
    nombreplatFocusNode?.dispose();
    nombreplatTextController?.dispose();
  }

  /// Additional helper methods.
  String? get radioTipoValue => radioTipoValueController?.value;
}
