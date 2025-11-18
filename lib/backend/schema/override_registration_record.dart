import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OverrideRegistrationRecord extends FirestoreRecord {
  OverrideRegistrationRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "EmpCenter" field.
  String? _empCenter;
  String get empCenter => _empCenter ?? '';
  bool hasEmpCenter() => _empCenter != null;

  // "EmpEmail" field.
  String? _empEmail;
  String get empEmail => _empEmail ?? '';
  bool hasEmpEmail() => _empEmail != null;

  // "EmpFirstName" field.
  String? _empFirstName;
  String get empFirstName => _empFirstName ?? '';
  bool hasEmpFirstName() => _empFirstName != null;

  // "EmpId" field.
  String? _empId;
  String get empId => _empId ?? '';
  bool hasEmpId() => _empId != null;

  // "EmpLastName" field.
  String? _empLastName;
  String get empLastName => _empLastName ?? '';
  bool hasEmpLastName() => _empLastName != null;

  // "EmpRegion" field.
  String? _empRegion;
  String get empRegion => _empRegion ?? '';
  bool hasEmpRegion() => _empRegion != null;

  // "EmpStatus" field.
  String? _empStatus;
  String get empStatus => _empStatus ?? '';
  bool hasEmpStatus() => _empStatus != null;

  // "EmpTitle" field.
  String? _empTitle;
  String get empTitle => _empTitle ?? '';
  bool hasEmpTitle() => _empTitle != null;

  // "EmpTitleGroup" field.
  String? _empTitleGroup;
  String get empTitleGroup => _empTitleGroup ?? '';
  bool hasEmpTitleGroup() => _empTitleGroup != null;

  // "EmpName" field.
  String? _empName;
  String get empName => _empName ?? '';
  bool hasEmpName() => _empName != null;

  void _initializeFields() {
    _empCenter = snapshotData['EmpCenter'] as String?;
    _empEmail = snapshotData['EmpEmail'] as String?;
    _empFirstName = snapshotData['EmpFirstName'] as String?;
    _empId = snapshotData['EmpId'] as String?;
    _empLastName = snapshotData['EmpLastName'] as String?;
    _empRegion = snapshotData['EmpRegion'] as String?;
    _empStatus = snapshotData['EmpStatus'] as String?;
    _empTitle = snapshotData['EmpTitle'] as String?;
    _empTitleGroup = snapshotData['EmpTitleGroup'] as String?;
    _empName = snapshotData['EmpName'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('override_registration');

  static Stream<OverrideRegistrationRecord> getDocument(
          DocumentReference ref) =>
      ref.snapshots().map((s) => OverrideRegistrationRecord.fromSnapshot(s));

  static Future<OverrideRegistrationRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => OverrideRegistrationRecord.fromSnapshot(s));

  static OverrideRegistrationRecord fromSnapshot(DocumentSnapshot snapshot) =>
      OverrideRegistrationRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static OverrideRegistrationRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      OverrideRegistrationRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'OverrideRegistrationRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is OverrideRegistrationRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createOverrideRegistrationRecordData({
  String? empCenter,
  String? empEmail,
  String? empFirstName,
  String? empId,
  String? empLastName,
  String? empRegion,
  String? empStatus,
  String? empTitle,
  String? empTitleGroup,
  String? empName,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'EmpCenter': empCenter,
      'EmpEmail': empEmail,
      'EmpFirstName': empFirstName,
      'EmpId': empId,
      'EmpLastName': empLastName,
      'EmpRegion': empRegion,
      'EmpStatus': empStatus,
      'EmpTitle': empTitle,
      'EmpTitleGroup': empTitleGroup,
      'EmpName': empName,
    }.withoutNulls,
  );

  return firestoreData;
}

class OverrideRegistrationRecordDocumentEquality
    implements Equality<OverrideRegistrationRecord> {
  const OverrideRegistrationRecordDocumentEquality();

  @override
  bool equals(OverrideRegistrationRecord? e1, OverrideRegistrationRecord? e2) {
    return e1?.empCenter == e2?.empCenter &&
        e1?.empEmail == e2?.empEmail &&
        e1?.empFirstName == e2?.empFirstName &&
        e1?.empId == e2?.empId &&
        e1?.empLastName == e2?.empLastName &&
        e1?.empRegion == e2?.empRegion &&
        e1?.empStatus == e2?.empStatus &&
        e1?.empTitle == e2?.empTitle &&
        e1?.empTitleGroup == e2?.empTitleGroup &&
        e1?.empName == e2?.empName;
  }

  @override
  int hash(OverrideRegistrationRecord? e) => const ListEquality().hash([
        e?.empCenter,
        e?.empEmail,
        e?.empFirstName,
        e?.empId,
        e?.empLastName,
        e?.empRegion,
        e?.empStatus,
        e?.empTitle,
        e?.empTitleGroup,
        e?.empName
      ]);

  @override
  bool isValidKey(Object? o) => o is OverrideRegistrationRecord;
}
