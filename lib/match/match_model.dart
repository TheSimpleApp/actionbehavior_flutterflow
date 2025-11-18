import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'match_widget.dart' show MatchWidget;
import 'package:flutter/material.dart';

class MatchModel extends FlutterFlowModel<MatchWidget> {
  ///  Local state fields for this page.

  List<MatchesRecord> matchedUserList = [];
  void addToMatchedUserList(MatchesRecord item) => matchedUserList.add(item);
  void removeFromMatchedUserList(MatchesRecord item) =>
      matchedUserList.remove(item);
  void removeAtIndexFromMatchedUserList(int index) =>
      matchedUserList.removeAt(index);
  void insertAtIndexInMatchedUserList(int index, MatchesRecord item) =>
      matchedUserList.insert(index, item);
  void updateMatchedUserListAtIndex(
          int index, Function(MatchesRecord) updateFn) =>
      matchedUserList[index] = updateFn(matchedUserList[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
