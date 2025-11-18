import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'user_selection_widget.dart' show UserSelectionWidget;
import 'package:flutter/material.dart';

class UserSelectionModel extends FlutterFlowModel<UserSelectionWidget> {
  ///  Local state fields for this component.

  List<NewUserSelectionsRecord> currentSelections = [];
  void addToCurrentSelections(NewUserSelectionsRecord item) =>
      currentSelections.add(item);
  void removeFromCurrentSelections(NewUserSelectionsRecord item) =>
      currentSelections.remove(item);
  void removeAtIndexFromCurrentSelections(int index) =>
      currentSelections.removeAt(index);
  void insertAtIndexInCurrentSelections(
          int index, NewUserSelectionsRecord item) =>
      currentSelections.insert(index, item);
  void updateCurrentSelectionsAtIndex(
          int index, Function(NewUserSelectionsRecord) updateFn) =>
      currentSelections[index] = updateFn(currentSelections[index]);

  List<String> userPermissions = [];
  void addToUserPermissions(String item) => userPermissions.add(item);
  void removeFromUserPermissions(String item) => userPermissions.remove(item);
  void removeAtIndexFromUserPermissions(int index) =>
      userPermissions.removeAt(index);
  void insertAtIndexInUserPermissions(int index, String item) =>
      userPermissions.insert(index, item);
  void updateUserPermissionsAtIndex(int index, Function(String) updateFn) =>
      userPermissions[index] = updateFn(userPermissions[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Firestore Query - Query a collection] action in UserSelection widget.
  List<UsersRecord>? eligibleSearches;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  List<UsersRecord> simpleSearchResults = [];
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  NewUserSelectionsRecord? existingDoc;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  NewUserSelectionsRecord? selectedUser;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
