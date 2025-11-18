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

Future<List<UserSelectionsRecord>> reorderRoommates(
  List<UserSelectionsRecord> roommateList,
  int oldIndex,
  int newIndex,
) async {
  if (oldIndex < newIndex) {
    newIndex -= 1;
  }

  final UserSelectionsRecord item = roommateList.removeAt(oldIndex);
  roommateList.insert(newIndex, item);

  final batch = FirebaseFirestore.instance.batch();

  for (int i = 0; i < roommateList.length; i++) {
    final UserSelectionsRecord doc = roommateList[i];
    batch.update(doc.reference, {'rank': i + 1});
  }

  await batch.commit();

  return roommateList;
}
