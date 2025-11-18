import 'dart:async';

import '/backend/algolia/algolia_manager.dart';
import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EligibleEmployeesRecord extends FirestoreRecord {
  EligibleEmployeesRecord._(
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
      FirebaseFirestore.instance.collection('eligibleEmployees');

  static Stream<EligibleEmployeesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EligibleEmployeesRecord.fromSnapshot(s));

  static Future<EligibleEmployeesRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => EligibleEmployeesRecord.fromSnapshot(s));

  static EligibleEmployeesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      EligibleEmployeesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EligibleEmployeesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EligibleEmployeesRecord._(reference, mapFromFirestore(data));

  static EligibleEmployeesRecord fromAlgolia(AlgoliaObjectSnapshot snapshot) =>
      EligibleEmployeesRecord.getDocumentFromData(
        {
          'EmpCenter': snapshot.data['EmpCenter'],
          'EmpEmail': snapshot.data['EmpEmail'],
          'EmpFirstName': snapshot.data['EmpFirstName'],
          'EmpId': snapshot.data['EmpId'],
          'EmpLastName': snapshot.data['EmpLastName'],
          'EmpRegion': snapshot.data['EmpRegion'],
          'EmpStatus': snapshot.data['EmpStatus'],
          'EmpTitle': snapshot.data['EmpTitle'],
          'EmpTitleGroup': snapshot.data['EmpTitleGroup'],
          'EmpName': snapshot.data['EmpName'],
        },
        EligibleEmployeesRecord.collection.doc(snapshot.objectID),
      );

  static Future<List<EligibleEmployeesRecord>> search({
    String? term,
    FutureOr<LatLng>? location,
    int? maxResults,
    double? searchRadiusMeters,
    bool useCache = false,
  }) =>
      FFAlgoliaManager.instance
          .algoliaQuery(
            index: 'eligibleEmployees',
            term: term,
            maxResults: maxResults,
            location: location,
            searchRadiusMeters: searchRadiusMeters,
            useCache: useCache,
          )
          .then((r) => r.map(fromAlgolia).toList());

  @override
  String toString() =>
      'EligibleEmployeesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EligibleEmployeesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEligibleEmployeesRecordData({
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

class EligibleEmployeesRecordDocumentEquality
    implements Equality<EligibleEmployeesRecord> {
  const EligibleEmployeesRecordDocumentEquality();

  @override
  bool equals(EligibleEmployeesRecord? e1, EligibleEmployeesRecord? e2) {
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
  int hash(EligibleEmployeesRecord? e) => const ListEquality().hash([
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
  bool isValidKey(Object? o) => o is EligibleEmployeesRecord;
}
