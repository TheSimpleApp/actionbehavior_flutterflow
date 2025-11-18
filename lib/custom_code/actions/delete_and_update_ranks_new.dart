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

Future<void> deleteAndUpdateRanksNew(
  DocumentReference userDocRef, // The user's document reference
  NewUserSelectionsRecord docToDeleteRef, // The document to delete
) async {
  final batch = FirebaseFirestore.instance.batch();

  // Step 1: Delete the document from 'newUserSelections'
  batch.delete(docToDeleteRef.reference);

  // Step 2: Remove the document reference from 'newUserSelectionList' in the user's document
  final userDocSnapshot = await userDocRef.get();
  List<DocumentReference> selectionList = List<DocumentReference>.from(
      userDocSnapshot.get('newUserSelectionList') ?? []);

  // Remove the reference from the user's selection list
  selectionList.remove(docToDeleteRef.reference);

  // Update the user's document with the new list
  batch.update(userDocRef, {
    'newUserSelectionList': selectionList,
  });

  // Step 3: Re-rank the remaining documents in 'newUserSelectionList'
  // Fetch the remaining documents using the updated list
  final remainingDocsSnapshots = await Future.wait(
    selectionList.map((docRef) => docRef.get()),
  );

  // Iterate through the remaining documents and re-rank them
  for (int i = 0; i < remainingDocsSnapshots.length; i++) {
    final docRef = remainingDocsSnapshots[i].reference;
    batch.update(docRef, {
      'user_ranked_selected': i + 1, // Re-rank the documents (index + 1)
    });
  }

  // Step 4: Commit the batch operation to Firestore
  await batch.commit();
}
