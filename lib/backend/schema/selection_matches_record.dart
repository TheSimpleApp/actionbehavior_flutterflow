import 'dart:async';

import '/backend/algolia/serialization_util.dart';
import '/backend/algolia/algolia_manager.dart';
import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SelectionMatchesRecord extends FirestoreRecord {
  SelectionMatchesRecord._(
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

  // "user1_ranked2" field.
  int? _user1Ranked2;
  int get user1Ranked2 => _user1Ranked2 ?? 0;
  bool hasUser1Ranked2() => _user1Ranked2 != null;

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

  // "user2_ranked1" field.
  int? _user2Ranked1;
  int get user2Ranked1 => _user2Ranked1 ?? 0;
  bool hasUser2Ranked1() => _user2Ranked1 != null;

  // "match_score" field.
  int? _matchScore;
  int get matchScore => _matchScore ?? 0;
  bool hasMatchScore() => _matchScore != null;

  // "user1_photo" field.
  String? _user1Photo;
  String get user1Photo => _user1Photo ?? '';
  bool hasUser1Photo() => _user1Photo != null;

  // "user2_photo" field.
  String? _user2Photo;
  String get user2Photo => _user2Photo ?? '';
  bool hasUser2Photo() => _user2Photo != null;

  // "selections_related" field.
  List<DocumentReference>? _selectionsRelated;
  List<DocumentReference> get selectionsRelated =>
      _selectionsRelated ?? const [];
  bool hasSelectionsRelated() => _selectionsRelated != null;

  // "user1_total_choices" field.
  int? _user1TotalChoices;
  int get user1TotalChoices => _user1TotalChoices ?? 0;
  bool hasUser1TotalChoices() => _user1TotalChoices != null;

  // "user2_total_choices" field.
  int? _user2TotalChoices;
  int get user2TotalChoices => _user2TotalChoices ?? 0;
  bool hasUser2TotalChoices() => _user2TotalChoices != null;

  void _initializeFields() {
    _user1Ref = snapshotData['user1_ref'] as DocumentReference?;
    _user1Name = snapshotData['user1_name'] as String?;
    _user1Email = snapshotData['user1_email'] as String?;
    _user1Ranked2 = castToType<int>(snapshotData['user1_ranked2']);
    _user2Ref = snapshotData['user2_ref'] as DocumentReference?;
    _user2Name = snapshotData['user2_name'] as String?;
    _user2Email = snapshotData['user2_email'] as String?;
    _user2Ranked1 = castToType<int>(snapshotData['user2_ranked1']);
    _matchScore = castToType<int>(snapshotData['match_score']);
    _user1Photo = snapshotData['user1_photo'] as String?;
    _user2Photo = snapshotData['user2_photo'] as String?;
    _selectionsRelated = getDataList(snapshotData['selections_related']);
    _user1TotalChoices = castToType<int>(snapshotData['user1_total_choices']);
    _user2TotalChoices = castToType<int>(snapshotData['user2_total_choices']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('selection_matches');

  static Stream<SelectionMatchesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SelectionMatchesRecord.fromSnapshot(s));

  static Future<SelectionMatchesRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => SelectionMatchesRecord.fromSnapshot(s));

  static SelectionMatchesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SelectionMatchesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SelectionMatchesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SelectionMatchesRecord._(reference, mapFromFirestore(data));

  static SelectionMatchesRecord fromAlgolia(AlgoliaObjectSnapshot snapshot) =>
      SelectionMatchesRecord.getDocumentFromData(
        {
          'user1_ref': convertAlgoliaParam(
            snapshot.data['user1_ref'],
            ParamType.DocumentReference,
            false,
          ),
          'user1_name': snapshot.data['user1_name'],
          'user1_email': snapshot.data['user1_email'],
          'user1_ranked2': convertAlgoliaParam(
            snapshot.data['user1_ranked2'],
            ParamType.int,
            false,
          ),
          'user2_ref': convertAlgoliaParam(
            snapshot.data['user2_ref'],
            ParamType.DocumentReference,
            false,
          ),
          'user2_name': snapshot.data['user2_name'],
          'user2_email': snapshot.data['user2_email'],
          'user2_ranked1': convertAlgoliaParam(
            snapshot.data['user2_ranked1'],
            ParamType.int,
            false,
          ),
          'match_score': convertAlgoliaParam(
            snapshot.data['match_score'],
            ParamType.int,
            false,
          ),
          'user1_photo': snapshot.data['user1_photo'],
          'user2_photo': snapshot.data['user2_photo'],
          'selections_related': safeGet(
            () => convertAlgoliaParam<DocumentReference>(
              snapshot.data['selections_related'],
              ParamType.DocumentReference,
              true,
            ).toList(),
          ),
          'user1_total_choices': convertAlgoliaParam(
            snapshot.data['user1_total_choices'],
            ParamType.int,
            false,
          ),
          'user2_total_choices': convertAlgoliaParam(
            snapshot.data['user2_total_choices'],
            ParamType.int,
            false,
          ),
        },
        SelectionMatchesRecord.collection.doc(snapshot.objectID),
      );

  static Future<List<SelectionMatchesRecord>> search({
    String? term,
    FutureOr<LatLng>? location,
    int? maxResults,
    double? searchRadiusMeters,
    bool useCache = false,
  }) =>
      FFAlgoliaManager.instance
          .algoliaQuery(
            index: 'selection_matches',
            term: term,
            maxResults: maxResults,
            location: location,
            searchRadiusMeters: searchRadiusMeters,
            useCache: useCache,
          )
          .then((r) => r.map(fromAlgolia).toList());

  @override
  String toString() =>
      'SelectionMatchesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SelectionMatchesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSelectionMatchesRecordData({
  DocumentReference? user1Ref,
  String? user1Name,
  String? user1Email,
  int? user1Ranked2,
  DocumentReference? user2Ref,
  String? user2Name,
  String? user2Email,
  int? user2Ranked1,
  int? matchScore,
  String? user1Photo,
  String? user2Photo,
  int? user1TotalChoices,
  int? user2TotalChoices,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user1_ref': user1Ref,
      'user1_name': user1Name,
      'user1_email': user1Email,
      'user1_ranked2': user1Ranked2,
      'user2_ref': user2Ref,
      'user2_name': user2Name,
      'user2_email': user2Email,
      'user2_ranked1': user2Ranked1,
      'match_score': matchScore,
      'user1_photo': user1Photo,
      'user2_photo': user2Photo,
      'user1_total_choices': user1TotalChoices,
      'user2_total_choices': user2TotalChoices,
    }.withoutNulls,
  );

  return firestoreData;
}

class SelectionMatchesRecordDocumentEquality
    implements Equality<SelectionMatchesRecord> {
  const SelectionMatchesRecordDocumentEquality();

  @override
  bool equals(SelectionMatchesRecord? e1, SelectionMatchesRecord? e2) {
    const listEquality = ListEquality();
    return e1?.user1Ref == e2?.user1Ref &&
        e1?.user1Name == e2?.user1Name &&
        e1?.user1Email == e2?.user1Email &&
        e1?.user1Ranked2 == e2?.user1Ranked2 &&
        e1?.user2Ref == e2?.user2Ref &&
        e1?.user2Name == e2?.user2Name &&
        e1?.user2Email == e2?.user2Email &&
        e1?.user2Ranked1 == e2?.user2Ranked1 &&
        e1?.matchScore == e2?.matchScore &&
        e1?.user1Photo == e2?.user1Photo &&
        e1?.user2Photo == e2?.user2Photo &&
        listEquality.equals(e1?.selectionsRelated, e2?.selectionsRelated) &&
        e1?.user1TotalChoices == e2?.user1TotalChoices &&
        e1?.user2TotalChoices == e2?.user2TotalChoices;
  }

  @override
  int hash(SelectionMatchesRecord? e) => const ListEquality().hash([
        e?.user1Ref,
        e?.user1Name,
        e?.user1Email,
        e?.user1Ranked2,
        e?.user2Ref,
        e?.user2Name,
        e?.user2Email,
        e?.user2Ranked1,
        e?.matchScore,
        e?.user1Photo,
        e?.user2Photo,
        e?.selectionsRelated,
        e?.user1TotalChoices,
        e?.user2TotalChoices
      ]);

  @override
  bool isValidKey(Object? o) => o is SelectionMatchesRecord;
}
