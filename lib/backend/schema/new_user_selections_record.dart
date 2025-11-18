import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NewUserSelectionsRecord extends FirestoreRecord {
  NewUserSelectionsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "created" field.
  DateTime? _created;
  DateTime? get created => _created;
  bool hasCreated() => _created != null;

  // "selected" field.
  DocumentReference? _selected;
  DocumentReference? get selected => _selected;
  bool hasSelected() => _selected != null;

  // "user_name" field.
  String? _userName;
  String get userName => _userName ?? '';
  bool hasUserName() => _userName != null;

  // "user_email" field.
  String? _userEmail;
  String get userEmail => _userEmail ?? '';
  bool hasUserEmail() => _userEmail != null;

  // "user_group" field.
  String? _userGroup;
  String get userGroup => _userGroup ?? '';
  bool hasUserGroup() => _userGroup != null;

  // "user_empId" field.
  String? _userEmpId;
  String get userEmpId => _userEmpId ?? '';
  bool hasUserEmpId() => _userEmpId != null;

  // "selected_name" field.
  String? _selectedName;
  String get selectedName => _selectedName ?? '';
  bool hasSelectedName() => _selectedName != null;

  // "selected_email" field.
  String? _selectedEmail;
  String get selectedEmail => _selectedEmail ?? '';
  bool hasSelectedEmail() => _selectedEmail != null;

  // "selected_empId" field.
  String? _selectedEmpId;
  String get selectedEmpId => _selectedEmpId ?? '';
  bool hasSelectedEmpId() => _selectedEmpId != null;

  // "selected_group" field.
  String? _selectedGroup;
  String get selectedGroup => _selectedGroup ?? '';
  bool hasSelectedGroup() => _selectedGroup != null;

  // "user_ranked_selected" field.
  int? _userRankedSelected;
  int get userRankedSelected => _userRankedSelected ?? 0;
  bool hasUserRankedSelected() => _userRankedSelected != null;

  void _initializeFields() {
    _user = snapshotData['user'] as DocumentReference?;
    _created = snapshotData['created'] as DateTime?;
    _selected = snapshotData['selected'] as DocumentReference?;
    _userName = snapshotData['user_name'] as String?;
    _userEmail = snapshotData['user_email'] as String?;
    _userGroup = snapshotData['user_group'] as String?;
    _userEmpId = snapshotData['user_empId'] as String?;
    _selectedName = snapshotData['selected_name'] as String?;
    _selectedEmail = snapshotData['selected_email'] as String?;
    _selectedEmpId = snapshotData['selected_empId'] as String?;
    _selectedGroup = snapshotData['selected_group'] as String?;
    _userRankedSelected = castToType<int>(snapshotData['user_ranked_selected']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('newUserSelections');

  static Stream<NewUserSelectionsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => NewUserSelectionsRecord.fromSnapshot(s));

  static Future<NewUserSelectionsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => NewUserSelectionsRecord.fromSnapshot(s));

  static NewUserSelectionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      NewUserSelectionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static NewUserSelectionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      NewUserSelectionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'NewUserSelectionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is NewUserSelectionsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createNewUserSelectionsRecordData({
  DocumentReference? user,
  DateTime? created,
  DocumentReference? selected,
  String? userName,
  String? userEmail,
  String? userGroup,
  String? userEmpId,
  String? selectedName,
  String? selectedEmail,
  String? selectedEmpId,
  String? selectedGroup,
  int? userRankedSelected,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user': user,
      'created': created,
      'selected': selected,
      'user_name': userName,
      'user_email': userEmail,
      'user_group': userGroup,
      'user_empId': userEmpId,
      'selected_name': selectedName,
      'selected_email': selectedEmail,
      'selected_empId': selectedEmpId,
      'selected_group': selectedGroup,
      'user_ranked_selected': userRankedSelected,
    }.withoutNulls,
  );

  return firestoreData;
}

class NewUserSelectionsRecordDocumentEquality
    implements Equality<NewUserSelectionsRecord> {
  const NewUserSelectionsRecordDocumentEquality();

  @override
  bool equals(NewUserSelectionsRecord? e1, NewUserSelectionsRecord? e2) {
    return e1?.user == e2?.user &&
        e1?.created == e2?.created &&
        e1?.selected == e2?.selected &&
        e1?.userName == e2?.userName &&
        e1?.userEmail == e2?.userEmail &&
        e1?.userGroup == e2?.userGroup &&
        e1?.userEmpId == e2?.userEmpId &&
        e1?.selectedName == e2?.selectedName &&
        e1?.selectedEmail == e2?.selectedEmail &&
        e1?.selectedEmpId == e2?.selectedEmpId &&
        e1?.selectedGroup == e2?.selectedGroup &&
        e1?.userRankedSelected == e2?.userRankedSelected;
  }

  @override
  int hash(NewUserSelectionsRecord? e) => const ListEquality().hash([
        e?.user,
        e?.created,
        e?.selected,
        e?.userName,
        e?.userEmail,
        e?.userGroup,
        e?.userEmpId,
        e?.selectedName,
        e?.selectedEmail,
        e?.selectedEmpId,
        e?.selectedGroup,
        e?.userRankedSelected
      ]);

  @override
  bool isValidKey(Object? o) => o is NewUserSelectionsRecord;
}
