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

Future<void> updateRoommatesForMatches() async {
  // Reference to the matches collection
  final matchCollection = FirebaseFirestore.instance.collection('matches');

  // Fetch all documents from the matches collection
  final matchesSnapshot = await matchCollection.get();

  // Iterate through each match document
  for (var matchDoc in matchesSnapshot.docs) {
    // Extract the user1_ref and user2_ref from the match document
    final DocumentReference user1Ref = matchDoc.data()['user1_ref'];
    final DocumentReference user2Ref = matchDoc.data()['user2_ref'];

    // Check if both references are valid
    if (user1Ref != null && user2Ref != null) {
      // Update user1's roommate field with user2 reference and set needsRoommate to false
      await user1Ref.update({
        'roommate':
            user2Ref, // Update the 'roommate' field with user2 reference
        'needsRoommate': false, // Set needsRoommate to false
      });

      // Update user2's roommate field with user1 reference and set needsRoommate to false
      await user2Ref.update({
        'roommate':
            user1Ref, // Update the 'roommate' field with user1 reference
        'needsRoommate': false, // Set needsRoommate to false
      });
    }
  }
}
