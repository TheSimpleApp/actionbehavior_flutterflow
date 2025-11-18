import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'get_started_widget.dart' show GetStartedWidget;
import 'package:flutter/material.dart';

class GetStartedModel extends FlutterFlowModel<GetStartedWidget> {
  ///  Local state fields for this page.

  List<String> userEmails = [];
  void addToUserEmails(String item) => userEmails.add(item);
  void removeFromUserEmails(String item) => userEmails.remove(item);
  void removeAtIndexFromUserEmails(int index) => userEmails.removeAt(index);
  void insertAtIndexInUserEmails(int index, String item) =>
      userEmails.insert(index, item);
  void updateUserEmailsAtIndex(int index, Function(String) updateFn) =>
      userEmails[index] = updateFn(userEmails[index]);

  int loopCounter = 0;

  bool? showGoogle = false;

  bool? showSignIn = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? passwordTextController;
  late bool passwordVisibility;
  String? Function(BuildContext, String?)? passwordTextControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  EligibleEmployeesRecord? foundUser;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  OverrideRegistrationRecord? employeeOverride;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  int? currentRegistrations;

  @override
  void initState(BuildContext context) {
    passwordVisibility = false;
  }

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    emailTextController?.dispose();

    textFieldFocusNode2?.dispose();
    passwordTextController?.dispose();
  }

  /// Action blocks.
  Future loginAuth(BuildContext context) async {}
}
