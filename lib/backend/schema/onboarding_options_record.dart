import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OnboardingOptionsRecord extends FirestoreRecord {
  OnboardingOptionsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "shirt_sizes" field.
  List<String>? _shirtSizes;
  List<String> get shirtSizes => _shirtSizes ?? const [];
  bool hasShirtSizes() => _shirtSizes != null;

  // "meal_preferences" field.
  List<String>? _mealPreferences;
  List<String> get mealPreferences => _mealPreferences ?? const [];
  bool hasMealPreferences() => _mealPreferences != null;

  // "hotel_accommodations" field.
  List<String>? _hotelAccommodations;
  List<String> get hotelAccommodations => _hotelAccommodations ?? const [];
  bool hasHotelAccommodations() => _hotelAccommodations != null;

  void _initializeFields() {
    _shirtSizes = getDataList(snapshotData['shirt_sizes']);
    _mealPreferences = getDataList(snapshotData['meal_preferences']);
    _hotelAccommodations = getDataList(snapshotData['hotel_accommodations']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('onboarding_options');

  static Stream<OnboardingOptionsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => OnboardingOptionsRecord.fromSnapshot(s));

  static Future<OnboardingOptionsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => OnboardingOptionsRecord.fromSnapshot(s));

  static OnboardingOptionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      OnboardingOptionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static OnboardingOptionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      OnboardingOptionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'OnboardingOptionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is OnboardingOptionsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createOnboardingOptionsRecordData() {
  final firestoreData = mapToFirestore(
    <String, dynamic>{}.withoutNulls,
  );

  return firestoreData;
}

class OnboardingOptionsRecordDocumentEquality
    implements Equality<OnboardingOptionsRecord> {
  const OnboardingOptionsRecordDocumentEquality();

  @override
  bool equals(OnboardingOptionsRecord? e1, OnboardingOptionsRecord? e2) {
    const listEquality = ListEquality();
    return listEquality.equals(e1?.shirtSizes, e2?.shirtSizes) &&
        listEquality.equals(e1?.mealPreferences, e2?.mealPreferences) &&
        listEquality.equals(e1?.hotelAccommodations, e2?.hotelAccommodations);
  }

  @override
  int hash(OnboardingOptionsRecord? e) => const ListEquality()
      .hash([e?.shirtSizes, e?.mealPreferences, e?.hotelAccommodations]);

  @override
  bool isValidKey(Object? o) => o is OnboardingOptionsRecord;
}
