import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserRoommateGeneralPreferencesRecord extends FirestoreRecord {
  UserRoommateGeneralPreferencesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "userId" field.
  DocumentReference? _userId;
  DocumentReference? get userId => _userId;
  bool hasUserId() => _userId != null;

  // "selection" field.
  String? _selection;
  String get selection => _selection ?? '';
  bool hasSelection() => _selection != null;

  // "created" field.
  DateTime? _created;
  DateTime? get created => _created;
  bool hasCreated() => _created != null;

  void _initializeFields() {
    _userId = snapshotData['userId'] as DocumentReference?;
    _selection = snapshotData['selection'] as String?;
    _created = snapshotData['created'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('user_roommateGeneralPreferences');

  static Stream<UserRoommateGeneralPreferencesRecord> getDocument(
          DocumentReference ref) =>
      ref
          .snapshots()
          .map((s) => UserRoommateGeneralPreferencesRecord.fromSnapshot(s));

  static Future<UserRoommateGeneralPreferencesRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref
          .get()
          .then((s) => UserRoommateGeneralPreferencesRecord.fromSnapshot(s));

  static UserRoommateGeneralPreferencesRecord fromSnapshot(
          DocumentSnapshot snapshot) =>
      UserRoommateGeneralPreferencesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UserRoommateGeneralPreferencesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UserRoommateGeneralPreferencesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UserRoommateGeneralPreferencesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UserRoommateGeneralPreferencesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUserRoommateGeneralPreferencesRecordData({
  DocumentReference? userId,
  String? selection,
  DateTime? created,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'userId': userId,
      'selection': selection,
      'created': created,
    }.withoutNulls,
  );

  return firestoreData;
}

class UserRoommateGeneralPreferencesRecordDocumentEquality
    implements Equality<UserRoommateGeneralPreferencesRecord> {
  const UserRoommateGeneralPreferencesRecordDocumentEquality();

  @override
  bool equals(UserRoommateGeneralPreferencesRecord? e1,
      UserRoommateGeneralPreferencesRecord? e2) {
    return e1?.userId == e2?.userId &&
        e1?.selection == e2?.selection &&
        e1?.created == e2?.created;
  }

  @override
  int hash(UserRoommateGeneralPreferencesRecord? e) =>
      const ListEquality().hash([e?.userId, e?.selection, e?.created]);

  @override
  bool isValidKey(Object? o) => o is UserRoommateGeneralPreferencesRecord;
}
