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

Future<void> updateNeedsRoommateForUsers() async {
  // Reference to the users collection
  final userCollection = FirebaseFirestore.instance.collection('users');

  // Fetch all documents from the users collection
  final usersSnapshot = await userCollection.get();

  // Iterate through each user document
  for (var userDoc in usersSnapshot.docs) {
    final data = userDoc.data();

    // Check if 'form_hotelAccommodations' field exists, otherwise skip
    if (!data.containsKey('form_hotelAccommodations')) continue;

    // Check if 'isDeleted' field exists, if not, treat as 0 (not deleted)
    final int isDeleted = data.containsKey('isDeleted') ? data['isDeleted'] : 0;

    // Check if 'roommate' field exists and is not null, otherwise skip
    final bool roommateExists =
        data.containsKey('roommate') && data['roommate'] != null;

    // Check if the hotel accommodation field meets the criteria
    final String? hotelAccommodations = data['form_hotelAccommodations'];

    // Now check the main conditions
    if ((hotelAccommodations == 'Friday & Saturday' ||
            hotelAccommodations == 'Saturday Only') &&
        isDeleted != 1 &&
        !roommateExists) {
      // Set needsRoommate to true if all conditions are met
      await userDoc.reference.update({
        'needsRoommate': true,
      });
    }
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
