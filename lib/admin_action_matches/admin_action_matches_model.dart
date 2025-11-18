import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'admin_action_matches_widget.dart' show AdminActionMatchesWidget;
import 'package:flutter/material.dart';

class AdminActionMatchesModel
    extends FlutterFlowModel<AdminActionMatchesWidget> {
  ///  Local state fields for this page.

  bool isShowFullList = true;

  int loopCount = 0;

  List<UsersRecord> users = [];
  void addToUsers(UsersRecord item) => users.add(item);
  void removeFromUsers(UsersRecord item) => users.remove(item);
  void removeAtIndexFromUsers(int index) => users.removeAt(index);
  void insertAtIndexInUsers(int index, UsersRecord item) =>
      users.insert(index, item);
  void updateUsersAtIndex(int index, Function(UsersRecord) updateFn) =>
      users[index] = updateFn(users[index]);

  List<UserSelectionsRecord> userSelections = [];
  void addToUserSelections(UserSelectionsRecord item) =>
      userSelections.add(item);
  void removeFromUserSelections(UserSelectionsRecord item) =>
      userSelections.remove(item);
  void removeAtIndexFromUserSelections(int index) =>
      userSelections.removeAt(index);
  void insertAtIndexInUserSelections(int index, UserSelectionsRecord item) =>
      userSelections.insert(index, item);
  void updateUserSelectionsAtIndex(
          int index, Function(UserSelectionsRecord) updateFn) =>
      userSelections[index] = updateFn(userSelections[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<UserSelectionsRecord>? userselectionsMatchfind;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  UserSelectionsRecord? matchFound3;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UsersRecord? userone;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UsersRecord? usertwo;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  SelectionMatchesRecord? createdMatchDoc;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<UserSelectionsRecord>? userSelections2;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<UsersRecord>? users2;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  UsersRecord? foundUser;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<UsersRecord>? rankUsers;
  // Stores action output result for [Firestore Query - Query a collection] action in DeleteOld widget.
  List<UserSelectionsRecord>? oldRegistrations;
  // Stores action output result for [Firestore Query - Query a collection] action in DeleteOld widget.
  List<SelectionMatchesRecord>? selectionList;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
