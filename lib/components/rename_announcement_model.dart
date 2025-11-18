import '/flutter_flow/flutter_flow_util.dart';
import 'rename_announcement_widget.dart' show RenameAnnouncementWidget;
import 'package:flutter/material.dart';

class RenameAnnouncementModel
    extends FlutterFlowModel<RenameAnnouncementWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for titleText widget.
  FocusNode? titleTextFocusNode;
  TextEditingController? titleTextTextController;
  String? Function(BuildContext, String?)? titleTextTextControllerValidator;
  // State field(s) for notificationText widget.
  FocusNode? notificationTextFocusNode;
  TextEditingController? notificationTextTextController;
  String? Function(BuildContext, String?)?
      notificationTextTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    titleTextFocusNode?.dispose();
    titleTextTextController?.dispose();

    notificationTextFocusNode?.dispose();
    notificationTextTextController?.dispose();
  }
}
