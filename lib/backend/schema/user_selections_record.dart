import 'dart:async';

import '/backend/algolia/serialization_util.dart';
import '/backend/algolia/algolia_manager.dart';
import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserSelectionsRecord extends FirestoreRecord {
  UserSelectionsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "selected" field.
  DocumentReference? _selected;
  DocumentReference? get selected => _selected;
  bool hasSelected() => _selected != null;

  // "rank" field.
  int? _rank;
  int get rank => _rank ?? 0;
  bool hasRank() => _rank != null;

  // "selectedId" field.
  String? _selectedId;
  String get selectedId => _selectedId ?? '';
  bool hasSelectedId() => _selectedId != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "region" field.
  String? _region;
  String get region => _region ?? '';
  bool hasRegion() => _region != null;

  // "match" field.
  String? _match;
  String get match => _match ?? '';
  bool hasMatch() => _match != null;

  // "selectedUserRef" field.
  DocumentReference? _selectedUserRef;
  DocumentReference? get selectedUserRef => _selectedUserRef;
  bool hasSelectedUserRef() => _selectedUserRef != null;

  // "tag" field.
  String? _tag;
  String get tag => _tag ?? '';
  bool hasTag() => _tag != null;

  // "rank2" field.
  int? _rank2;
  int get rank2 => _rank2 ?? 0;
  bool hasRank2() => _rank2 != null;

  // "created" field.
  DateTime? _created;
  DateTime? get created => _created;
  bool hasCreated() => _created != null;

  void _initializeFields() {
    _user = snapshotData['user'] as DocumentReference?;
    _selected = snapshotData['selected'] as DocumentReference?;
    _rank = castToType<int>(snapshotData['rank']);
    _selectedId = snapshotData['selectedId'] as String?;
    _name = snapshotData['name'] as String?;
    _region = snapshotData['region'] as String?;
    _match = snapshotData['match'] as String?;
    _selectedUserRef = snapshotData['selectedUserRef'] as DocumentReference?;
    _tag = snapshotData['tag'] as String?;
    _rank2 = castToType<int>(snapshotData['rank2']);
    _created = snapshotData['created'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('userSelections');

  static Stream<UserSelectionsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UserSelectionsRecord.fromSnapshot(s));

  static Future<UserSelectionsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UserSelectionsRecord.fromSnapshot(s));

  static UserSelectionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      UserSelectionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UserSelectionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UserSelectionsRecord._(reference, mapFromFirestore(data));

  static UserSelectionsRecord fromAlgolia(AlgoliaObjectSnapshot snapshot) =>
      UserSelectionsRecord.getDocumentFromData(
        {
          'user': convertAlgoliaParam(
            snapshot.data['user'],
            ParamType.DocumentReference,
            false,
          ),
          'selected': convertAlgoliaParam(
            snapshot.data['selected'],
            ParamType.DocumentReference,
            false,
          ),
          'rank': convertAlgoliaParam(
            snapshot.data['rank'],
            ParamType.int,
            false,
          ),
          'selectedId': snapshot.data['selectedId'],
          'name': snapshot.data['name'],
          'region': snapshot.data['region'],
          'match': snapshot.data['match'],
          'selectedUserRef': convertAlgoliaParam(
            snapshot.data['selectedUserRef'],
            ParamType.DocumentReference,
            false,
          ),
          'tag': snapshot.data['tag'],
          'rank2': convertAlgoliaParam(
            snapshot.data['rank2'],
            ParamType.int,
            false,
          ),
          'created': convertAlgoliaParam(
            snapshot.data['created'],
            ParamType.DateTime,
            false,
          ),
        },
        UserSelectionsRecord.collection.doc(snapshot.objectID),
      );

  static Future<List<UserSelectionsRecord>> search({
    String? term,
    FutureOr<LatLng>? location,
    int? maxResults,
    double? searchRadiusMeters,
    bool useCache = false,
  }) =>
      FFAlgoliaManager.instance
          .algoliaQuery(
            index: 'userSelections',
            term: term,
            maxResults: maxResults,
            location: location,
            searchRadiusMeters: searchRadiusMeters,
            useCache: useCache,
          )
          .then((r) => r.map(fromAlgolia).toList());

  @override
  String toString() =>
      'UserSelectionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UserSelectionsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUserSelectionsRecordData({
  DocumentReference? user,
  DocumentReference? selected,
  int? rank,
  String? selectedId,
  String? name,
  String? region,
  String? match,
  DocumentReference? selectedUserRef,
  String? tag,
  int? rank2,
  DateTime? created,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user': user,
      'selected': selected,
      'rank': rank,
      'selectedId': selectedId,
      'name': name,
      'region': region,
      'match': match,
      'selectedUserRef': selectedUserRef,
      'tag': tag,
      'rank2': rank2,
      'created': created,
    }.withoutNulls,
  );

  return firestoreData;
}

class UserSelectionsRecordDocumentEquality
    implements Equality<UserSelectionsRecord> {
  const UserSelectionsRecordDocumentEquality();

  @override
  bool equals(UserSelectionsRecord? e1, UserSelectionsRecord? e2) {
    return e1?.user == e2?.user &&
        e1?.selected == e2?.selected &&
        e1?.rank == e2?.rank &&
        e1?.selectedId == e2?.selectedId &&
        e1?.name == e2?.name &&
        e1?.region == e2?.region &&
        e1?.match == e2?.match &&
        e1?.selectedUserRef == e2?.selectedUserRef &&
        e1?.tag == e2?.tag &&
        e1?.rank2 == e2?.rank2 &&
        e1?.created == e2?.created;
  }

  @override
  int hash(UserSelectionsRecord? e) => const ListEquality().hash([
        e?.user,
        e?.selected,
        e?.rank,
        e?.selectedId,
        e?.name,
        e?.region,
        e?.match,
        e?.selectedUserRef,
        e?.tag,
        e?.rank2,
        e?.created
      ]);

  @override
  bool isValidKey(Object? o) => o is UserSelectionsRecord;
}
