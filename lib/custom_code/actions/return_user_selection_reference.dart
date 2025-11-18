// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<List<UserSelectionsRecord>> returnUserSelectionReference(
    List<DocumentReference> userSelectionRefs) async {
  // Create an empty list to store the fetched documents
  List<UserSelectionsRecord> userSelectionDocs = [];

  // Iterate over each document reference and fetch the corresponding document
  for (DocumentReference ref in userSelectionRefs) {
    // Fetch the document and cast it to UserSelectionsRecord
    DocumentSnapshot snapshot = await ref.get();
    UserSelectionsRecord userSelection =
        UserSelectionsRecord.fromSnapshot(snapshot);
    userSelectionDocs.add(userSelection);
  }

  // Return the list of UserSelectionsRecord documents
  return userSelectionDocs;
}
