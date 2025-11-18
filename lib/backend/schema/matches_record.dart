import 'dart:async';

import '/backend/algolia/serialization_util.dart';
import '/backend/algolia/algolia_manager.dart';
import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MatchesRecord extends FirestoreRecord {
  MatchesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "user1_ref" field.
  DocumentReference? _user1Ref;
  DocumentReference? get user1Ref => _user1Ref;
  bool hasUser1Ref() => _user1Ref != null;

  // "user1_name" field.
  String? _user1Name;
  String get user1Name => _user1Name ?? '';
  bool hasUser1Name() => _user1Name != null;

  // "user1_email" field.
  String? _user1Email;
  String get user1Email => _user1Email ?? '';
  bool hasUser1Email() => _user1Email != null;

  // "user1_empId" field.
  String? _user1EmpId;
  String get user1EmpId => _user1EmpId ?? '';
  bool hasUser1EmpId() => _user1EmpId != null;

  // "user1_group" field.
  String? _user1Group;
  String get user1Group => _user1Group ?? '';
  bool hasUser1Group() => _user1Group != null;

  // "user2_ref" field.
  DocumentReference? _user2Ref;
  DocumentReference? get user2Ref => _user2Ref;
  bool hasUser2Ref() => _user2Ref != null;

  // "user2_name" field.
  String? _user2Name;
  String get user2Name => _user2Name ?? '';
  bool hasUser2Name() => _user2Name != null;

  // "user2_email" field.
  String? _user2Email;
  String get user2Email => _user2Email ?? '';
  bool hasUser2Email() => _user2Email != null;

  // "user2_empId" field.
  String? _user2EmpId;
  String get user2EmpId => _user2EmpId ?? '';
  bool hasUser2EmpId() => _user2EmpId != null;

  // "user2_group" field.
  String? _user2Group;
  String get user2Group => _user2Group ?? '';
  bool hasUser2Group() => _user2Group != null;

  // "created" field.
  DateTime? _created;
  DateTime? get created => _created;
  bool hasCreated() => _created != null;

  void _initializeFields() {
    _user1Ref = snapshotData['user1_ref'] as DocumentReference?;
    _user1Name = snapshotData['user1_name'] as String?;
    _user1Email = snapshotData['user1_email'] as String?;
    _user1EmpId = snapshotData['user1_empId'] as String?;
    _user1Group = snapshotData['user1_group'] as String?;
    _user2Ref = snapshotData['user2_ref'] as DocumentReference?;
    _user2Name = snapshotData['user2_name'] as String?;
    _user2Email = snapshotData['user2_email'] as String?;
    _user2EmpId = snapshotData['user2_empId'] as String?;
    _user2Group = snapshotData['user2_group'] as String?;
    _created = snapshotData['created'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('matches');

  static Stream<MatchesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MatchesRecord.fromSnapshot(s));

  static Future<MatchesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MatchesRecord.fromSnapshot(s));

  static MatchesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MatchesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MatchesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MatchesRecord._(reference, mapFromFirestore(data));

  static MatchesRecord fromAlgolia(AlgoliaObjectSnapshot snapshot) =>
      MatchesRecord.getDocumentFromData(
        {
          'user1_ref': convertAlgoliaParam(
            snapshot.data['user1_ref'],
            ParamType.DocumentReference,
            false,
          ),
          'user1_name': snapshot.data['user1_name'],
          'user1_email': snapshot.data['user1_email'],
          'user1_empId': snapshot.data['user1_empId'],
          'user1_group': snapshot.data['user1_group'],
          'user2_ref': convertAlgoliaParam(
            snapshot.data['user2_ref'],
            ParamType.DocumentReference,
            false,
          ),
          'user2_name': snapshot.data['user2_name'],
          'user2_email': snapshot.data['user2_email'],
          'user2_empId': snapshot.data['user2_empId'],
          'user2_group': snapshot.data['user2_group'],
          'created': convertAlgoliaParam(
            snapshot.data['created'],
            ParamType.DateTime,
            false,
          ),
        },
        MatchesRecord.collection.doc(snapshot.objectID),
      );

  static Future<List<MatchesRecord>> search({
    String? term,
    FutureOr<LatLng>? location,
    int? maxResults,
    double? searchRadiusMeters,
    bool useCache = false,
  }) =>
      FFAlgoliaManager.instance
          .algoliaQuery(
            index: 'matches',
            term: term,
            maxResults: maxResults,
            location: location,
            searchRadiusMeters: searchRadiusMeters,
            useCache: useCache,
          )
          .then((r) => r.map(fromAlgolia).toList());

  @override
  String toString() =>
      'MatchesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MatchesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMatchesRecordData({
  DocumentReference? user1Ref,
  String? user1Name,
  String? user1Email,
  String? user1EmpId,
  String? user1Group,
  DocumentReference? user2Ref,
  String? user2Name,
  String? user2Email,
  String? user2EmpId,
  String? user2Group,
  DateTime? created,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user1_ref': user1Ref,
      'user1_name': user1Name,
      'user1_email': user1Email,
      'user1_empId': user1EmpId,
      'user1_group': user1Group,
      'user2_ref': user2Ref,
      'user2_name': user2Name,
      'user2_email': user2Email,
      'user2_empId': user2EmpId,
      'user2_group': user2Group,
      'created': created,
    }.withoutNulls,
  );

  return firestoreData;
}

class MatchesRecordDocumentEquality implements Equality<MatchesRecord> {
  const MatchesRecordDocumentEquality();

  @override
  bool equals(MatchesRecord? e1, MatchesRecord? e2) {
    return e1?.user1Ref == e2?.user1Ref &&
        e1?.user1Name == e2?.user1Name &&
        e1?.user1Email == e2?.user1Email &&
        e1?.user1EmpId == e2?.user1EmpId &&
        e1?.user1Group == e2?.user1Group &&
        e1?.user2Ref == e2?.user2Ref &&
        e1?.user2Name == e2?.user2Name &&
        e1?.user2Email == e2?.user2Email &&
        e1?.user2EmpId == e2?.user2EmpId &&
        e1?.user2Group == e2?.user2Group &&
        e1?.created == e2?.created;
  }

  @override
  int hash(MatchesRecord? e) => const ListEquality().hash([
        e?.user1Ref,
        e?.user1Name,
        e?.user1Email,
        e?.user1EmpId,
        e?.user1Group,
        e?.user2Ref,
        e?.user2Name,
        e?.user2Email,
        e?.user2EmpId,
        e?.user2Group,
        e?.created
      ]);

  @override
  bool isValidKey(Object? o) => o is MatchesRecord;
}
