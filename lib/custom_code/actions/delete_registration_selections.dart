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

Future<void> deleteRegistrationSelections(
  DocumentReference
      userDocRef, // The user document reference to identify the user
) async {
  final batch = FirebaseFirestore.instance.batch();

  // Step 1: Find all 'newUserSelections' documents where 'user' == userDocRef and update 'user_deleted' to true
  QuerySnapshot userSelectionsSnapshot = await FirebaseFirestore.instance
      .collection('newUserSelections')
      .where('user', isEqualTo: userDocRef)
      .get();

  // Update each document to set 'user_deleted' to true
  for (var doc in userSelectionsSnapshot.docs) {
    batch.update(doc.reference, {
      'user_deleted': true,
    });
  }

  // Step 2: Find all 'user_roommateGeneralPreferences' documents where 'userId' == userDocRef and update 'user_deleted' to true
  QuerySnapshot roommatePreferencesSnapshot = await FirebaseFirestore.instance
      .collection('user_roommateGeneralPreferences')
      .where('userId', isEqualTo: userDocRef)
      .get();

  // Update each document to set 'user_deleted' to true
  for (var doc in roommatePreferencesSnapshot.docs) {
    batch.update(doc.reference, {
      'user_deleted': true,
    });
  }

  // Step 3: Commit the batch operation to Firestore
  await batch.commit();
}
