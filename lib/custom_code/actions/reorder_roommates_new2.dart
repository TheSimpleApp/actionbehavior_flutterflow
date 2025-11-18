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

Future reorderRoommatesNew2(UsersRecord user) async {
  // Get the 'selectedRoommates' field (a list of DocumentReferences)
  List<DocumentReference>? selectedRoommates =
      List<DocumentReference>.from(user.selectedRoommates ?? []);

  // Return if selectedRoommates is null or empty
  if (selectedRoommates.isEmpty) return;

  // Create an empty list to store the valid UserSelectionsRecords
  List<UserSelectionsRecord> validUserSelections = [];

  // Check each reference to see if it exists in the 'userSelections' collection
  for (DocumentReference ref in selectedRoommates) {
    DocumentSnapshot snapshot = await ref.get();
    if (snapshot.exists) {
      UserSelectionsRecord userSelection =
          UserSelectionsRecord.fromSnapshot(snapshot);
      validUserSelections.add(userSelection);
    }
  }

  // Return if no valid user selections were found
  if (validUserSelections.isEmpty) return;

  // Sort the list based on the 'rank' field
  validUserSelections.sort((a, b) => a.rank.compareTo(b.rank));

  // Update the 'rank2' field based on the new order
  final batch = FirebaseFirestore.instance.batch();
  for (int i = 0; i < validUserSelections.length; i++) {
    final UserSelectionsRecord doc = validUserSelections[i];
    batch.update(doc.reference, {'rank2': i + 1});
  }

  // Commit the batch update
  await batch.commit();
}
