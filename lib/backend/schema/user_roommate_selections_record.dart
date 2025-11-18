import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserRoommateSelectionsRecord extends FirestoreRecord {
  UserRoommateSelectionsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "userId" field.
  DocumentReference? _userId;
  DocumentReference? get userId => _userId;
  bool hasUserId() => _userId != null;

  // "userName" field.
  String? _userName;
  String get userName => _userName ?? '';
  bool hasUserName() => _userName != null;

  // "userEmail" field.
  String? _userEmail;
  String get userEmail => _userEmail ?? '';
  bool hasUserEmail() => _userEmail != null;

  // "userGroup" field.
  String? _userGroup;
  String get userGroup => _userGroup ?? '';
  bool hasUserGroup() => _userGroup != null;

  // "selectedId" field.
  DocumentReference? _selectedId;
  DocumentReference? get selectedId => _selectedId;
  bool hasSelectedId() => _selectedId != null;

  void _initializeFields() {
    _userId = snapshotData['userId'] as DocumentReference?;
    _userName = snapshotData['userName'] as String?;
    _userEmail = snapshotData['userEmail'] as String?;
    _userGroup = snapshotData['userGroup'] as String?;
    _selectedId = snapshotData['selectedId'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('user_roommateSelections');

  static Stream<UserRoommateSelectionsRecord> getDocument(
          DocumentReference ref) =>
      ref.snapshots().map((s) => UserRoommateSelectionsRecord.fromSnapshot(s));

  static Future<UserRoommateSelectionsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => UserRoommateSelectionsRecord.fromSnapshot(s));

  static UserRoommateSelectionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      UserRoommateSelectionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UserRoommateSelectionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UserRoommateSelectionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UserRoommateSelectionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UserRoommateSelectionsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUserRoommateSelectionsRecordData({
  DocumentReference? userId,
  String? userName,
  String? userEmail,
  String? userGroup,
  DocumentReference? selectedId,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'userId': userId,
      'userName': userName,
      'userEmail': userEmail,
      'userGroup': userGroup,
      'selectedId': selectedId,
    }.withoutNulls,
  );

  return firestoreData;
}

class UserRoommateSelectionsRecordDocumentEquality
    implements Equality<UserRoommateSelectionsRecord> {
  const UserRoommateSelectionsRecordDocumentEquality();

  @override
  bool equals(
      UserRoommateSelectionsRecord? e1, UserRoommateSelectionsRecord? e2) {
    return e1?.userId == e2?.userId &&
        e1?.userName == e2?.userName &&
        e1?.userEmail == e2?.userEmail &&
        e1?.userGroup == e2?.userGroup &&
        e1?.selectedId == e2?.selectedId;
  }

  @override
  int hash(UserRoommateSelectionsRecord? e) => const ListEquality().hash(
      [e?.userId, e?.userName, e?.userEmail, e?.userGroup, e?.selectedId]);

  @override
  bool isValidKey(Object? o) => o is UserRoommateSelectionsRecord;
}
