import '/flutter_flow/flutter_flow_util.dart';
import 'rename_link_widget.dart' show RenameLinkWidget;
import 'package:flutter/material.dart';

class RenameLinkModel extends FlutterFlowModel<RenameLinkWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
