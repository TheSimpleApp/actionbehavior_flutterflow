import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'add_resource_widget.dart' show AddResourceWidget;
import 'package:flutter/material.dart';

class AddResourceModel extends FlutterFlowModel<AddResourceWidget> {
  ///  Local state fields for this page.

  String? uploadedDocument;

  String? link;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for titleInput widget.
  FocusNode? titleInputFocusNode;
  TextEditingController? titleInputTextController;
  String? Function(BuildContext, String?)? titleInputTextControllerValidator;
  String? _titleInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for linkUrl widget.
  FocusNode? linkUrlFocusNode;
  TextEditingController? linkUrlTextController;
  String? Function(BuildContext, String?)? linkUrlTextControllerValidator;
  bool isDataUploading_pdfFileUploadLink = false;
  FFUploadedFile uploadedLocalFile_pdfFileUploadLink =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_pdfFileUploadLink = '';

  @override
  void initState(BuildContext context) {
    titleInputTextControllerValidator = _titleInputTextControllerValidator;
  }

  @override
  void dispose() {
    titleInputFocusNode?.dispose();
    titleInputTextController?.dispose();

    linkUrlFocusNode?.dispose();
    linkUrlTextController?.dispose();
  }
}
