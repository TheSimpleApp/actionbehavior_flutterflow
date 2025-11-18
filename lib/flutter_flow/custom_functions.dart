import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/auth/firebase_auth/auth_util.dart';

String? toLowerCase(String? email) {
  // convert parameter 'email' to all lowercase with no spaces and return a string lowerEmail
  String? lowerEmail = email?.toLowerCase().replaceAll(' ', '');
  return lowerEmail;
}

int converStringToInteger(String str) {
  int number = int.parse(str);
  return number;
}

int? currentIndexPlus1(int currentIndex) {
  // add 1 to currentIndex and return integer
  return currentIndex + 1;
}

List<int> sortAndReplace(List<int> rankList) {
  rankList.sort();
  // Replace each element with numbers starting from 1 to n
  for (int i = 0; i < rankList.length; i++) {
    rankList[i] = i + 1;
  }

  return rankList;
}

String autoCapitalization(String name) {
  if (name.isEmpty) {
    return '';
  } else {
    return name[0].toUpperCase() + name.substring(1).toLowerCase();
  }
}
