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

Future<void> calculateAndUpdateMatchScore(
    SelectionMatchesRecord matchData) async {
  // Extract the necessary fields from the match data
  int user1Ranked2 = matchData.user1Ranked2;
  int user1TotalChoices = matchData.user1TotalChoices;
  int user2Ranked1 = matchData.user2Ranked1;
  int user2TotalChoices = matchData.user2TotalChoices;

  // Calculate the match score using multiplication
  int matchScore =
      (user1Ranked2 * user1TotalChoices) * (user2Ranked1 * user2TotalChoices);

  // Update the Firestore document with the new match score as an integer
  await matchData.reference.update({'match_score': matchScore});
}
