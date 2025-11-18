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

import 'package:cloud_firestore/cloud_firestore.dart'; // Required for Firestore access

Future<void> reorderRoommatesNew(
  List<NewUserSelectionsRecord> selections,
  int oldIndex,
  int newIndex,
) async {
  // If the item is being moved down the list, adjust the newIndex.
  if (oldIndex < newIndex) {
    newIndex -= 1;
  }

  // Remove the item from its current position in the list.
  final NewUserSelectionsRecord item = selections.removeAt(oldIndex);

  // Insert the item into its new position.
  selections.insert(newIndex, item);

  // Create a batch to combine multiple Firestore operations into one.
  final batch = FirebaseFirestore.instance.batch();

  // Add logging to verify the order before updates.
  print("Order before batch update:");
  for (int i = 0; i < selections.length; i++) {
    print("Document ID: ${selections[i].reference.id}, New Rank: ${i + 1}");
  }

  // Iterate through the list and update the 'user_ranked_selected' field for each document.
  for (int i = 0; i < selections.length; i++) {
    final NewUserSelectionsRecord doc = selections[i];
    batch.update(doc.reference, {
      'user_ranked_selected':
          i + 1, // Update 'user_ranked_selected' to be index + 1
    });
  }

  // Commit all the batched operations to Firestore.
  await batch.commit();

  // Add logging to confirm after the batch update.
  print("Batch update committed.");
}
