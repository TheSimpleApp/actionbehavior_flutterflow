import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:async';
import '/index.dart';
import 'profile_creation_widget.dart' show ProfileCreationWidget;
import 'package:flutter/material.dart';

class ProfileCreationModel extends FlutterFlowModel<ProfileCreationWidget> {
  ///  Local state fields for this page.

  OnboardingOptionsRecord? onboardOptions;

  List<UserSelectionsRecord> roommateList = [];
  void addToRoommateList(UserSelectionsRecord item) => roommateList.add(item);
  void removeFromRoommateList(UserSelectionsRecord item) =>
      roommateList.remove(item);
  void removeAtIndexFromRoommateList(int index) => roommateList.removeAt(index);
  void insertAtIndexInRoommateList(int index, UserSelectionsRecord item) =>
      roommateList.insert(index, item);
  void updateRoommateListAtIndex(
          int index, Function(UserSelectionsRecord) updateFn) =>
      roommateList[index] = updateFn(roommateList[index]);

  int roommateCount = 0;

  UserSelectionsRecord? userSelections;

  String? profilePicture;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_uploadProfilePhoto = false;
  FFUploadedFile uploadedLocalFile_uploadProfilePhoto =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadProfilePhoto = '';

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // State field(s) for MealPreference widget.
  String? mealPreferenceValue;
  FormFieldController<String>? mealPreferenceValueController;
  // State field(s) for ShirtSize widget.
  String? shirtSizeValue;
  FormFieldController<String>? shirtSizeValueController;
  // State field(s) for HotelAccommodations widget.
  String? hotelAccommodationsValue;
  FormFieldController<String>? hotelAccommodationsValueController;
  // State field(s) for MedicalAccommodations widget.
  String? medicalAccommodationsValue;
  FormFieldController<String>? medicalAccommodationsValueController;
  // State field(s) for LocalToTexasRadio widget.
  FormFieldController<String>? localToTexasRadioValueController;
  // State field(s) for MilkStorkRadio widget.
  FormFieldController<String>? milkStorkRadioValueController;
  // State field(s) for MusicalProjectRadio widget.
  FormFieldController<String>? musicalProjectRadioValueController;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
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
    roommateList = roommateList.toList().cast<UserSelectionsRecord>();
    roommateCount = fetchedRoommateListCopy.length;
  }

  /// Additional helper methods.
  String? get localToTexasRadioValue => localToTexasRadioValueController?.value;
  String? get milkStorkRadioValue => milkStorkRadioValueController?.value;
  String? get musicalProjectRadioValue =>
      musicalProjectRadioValueController?.value;
}
