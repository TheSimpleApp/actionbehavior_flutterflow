import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'profile2_widget.dart' show Profile2Widget;
import 'package:flutter/material.dart';

class Profile2Model extends FlutterFlowModel<Profile2Widget> {
  ///  Local state fields for this page.

  bool? pushNotificationsAllowed = false;

  ///  State fields for stateful widgets in this page.

  final shortcutsFocusNode = FocusNode();
  bool isDataUploading_updatedProfilePhoto = false;
  FFUploadedFile uploadedLocalFile_updatedProfilePhoto =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_updatedProfilePhoto = '';

  @override
  void initState(BuildContext context) {
    shortcutsFocusNode.requestFocus();
  }

  @override
  void dispose() {}
}
