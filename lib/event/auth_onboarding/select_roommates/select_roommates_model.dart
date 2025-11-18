import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/switch_tile_roommate_pref_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import '/index.dart';
import 'select_roommates_widget.dart' show SelectRoommatesWidget;
import 'package:flutter/material.dart';

class SelectRoommatesModel extends FlutterFlowModel<SelectRoommatesWidget> {
  ///  Local state fields for this page.

  OnboardingOptionsRecord? onboardOptions;

  List<DocumentReference> roommateList = [];
  void addToRoommateList(DocumentReference item) => roommateList.add(item);
  void removeFromRoommateList(DocumentReference item) =>
      roommateList.remove(item);
  void removeAtIndexFromRoommateList(int index) => roommateList.removeAt(index);
  void insertAtIndexInRoommateList(int index, DocumentReference item) =>
      roommateList.insert(index, item);
  void updateRoommateListAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      roommateList[index] = updateFn(roommateList[index]);

  int roommateCount = 0;

  List<DocumentReference> userSelections = [];
  void addToUserSelections(DocumentReference item) => userSelections.add(item);
  void removeFromUserSelections(DocumentReference item) =>
      userSelections.remove(item);
  void removeAtIndexFromUserSelections(int index) =>
      userSelections.removeAt(index);
  void insertAtIndexInUserSelections(int index, DocumentReference item) =>
      userSelections.insert(index, item);
  void updateUserSelectionsAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      userSelections[index] = updateFn(userSelections[index]);

  List<String> generalRoommatePreferences = [];
  void addToGeneralRoommatePreferences(String item) =>
      generalRoommatePreferences.add(item);
  void removeFromGeneralRoommatePreferences(String item) =>
      generalRoommatePreferences.remove(item);
  void removeAtIndexFromGeneralRoommatePreferences(int index) =>
      generalRoommatePreferences.removeAt(index);
  void insertAtIndexInGeneralRoommatePreferences(int index, String item) =>
      generalRoommatePreferences.insert(index, item);
  void updateGeneralRoommatePreferencesAtIndex(
          int index, Function(String) updateFn) =>
      generalRoommatePreferences[index] =
          updateFn(generalRoommatePreferences[index]);

  List<DocumentReference> newUserSelections = [];
  void addToNewUserSelections(DocumentReference item) =>
      newUserSelections.add(item);
  void removeFromNewUserSelections(DocumentReference item) =>
      newUserSelections.remove(item);
  void removeAtIndexFromNewUserSelections(int index) =>
      newUserSelections.removeAt(index);
  void insertAtIndexInNewUserSelections(int index, DocumentReference item) =>
      newUserSelections.insert(index, item);
  void updateNewUserSelectionsAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      newUserSelections[index] = updateFn(newUserSelections[index]);

  ///  State fields for stateful widgets in this page.

  // Model for MaleBCBA.
  late SwitchTileRoommatePrefModel maleBCBAModel;
  // Model for MaleCD.
  late SwitchTileRoommatePrefModel maleCDModel;
  // Model for FemaleBCBA.
  late SwitchTileRoommatePrefModel femaleBCBAModel;
  // Model for FemaleCD.
  late SwitchTileRoommatePrefModel femaleCDModel1;
  // Model for FemaleCD.
  late SwitchTileRoommatePrefModel femaleCDModel2;
  // Model for FemaleCD.
  late SwitchTileRoommatePrefModel femaleCDModel3;

  @override
  void initState(BuildContext context) {
    maleBCBAModel = createModel(context, () => SwitchTileRoommatePrefModel());
    maleCDModel = createModel(context, () => SwitchTileRoommatePrefModel());
    femaleBCBAModel = createModel(context, () => SwitchTileRoommatePrefModel());
    femaleCDModel1 = createModel(context, () => SwitchTileRoommatePrefModel());
    femaleCDModel2 = createModel(context, () => SwitchTileRoommatePrefModel());
    femaleCDModel3 = createModel(context, () => SwitchTileRoommatePrefModel());
  }

  @override
  void dispose() {
    maleBCBAModel.dispose();
    maleCDModel.dispose();
    femaleBCBAModel.dispose();
    femaleCDModel1.dispose();
    femaleCDModel2.dispose();
    femaleCDModel3.dispose();
  }

  /// Action blocks.
  Future fetchAndUpdateSelectedRoommates(BuildContext context) async {
    List<UserSelectionsRecord>? fetchedRoommateListCopy;

    logFirebaseEvent('fetchAndUpdateSelectedRoommates_firestor');
    fetchedRoommateListCopy = await queryUserSelectionsRecordOnce(
      queryBuilder: (userSelectionsRecord) => userSelectionsRecord
          .where(
            'user',
            isEqualTo: currentUserReference,
          )
          .orderBy('rank'),
    );
    logFirebaseEvent('fetchAndUpdateSelectedRoommates_update_p');
    roommateList = roommateList.toList().cast<DocumentReference>();
    roommateCount = fetchedRoommateListCopy.length;
  }
}
