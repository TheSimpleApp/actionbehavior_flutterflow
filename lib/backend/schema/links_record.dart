import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LinksRecord extends FirestoreRecord {
  LinksRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "uploaded_by" field.
  DocumentReference? _uploadedBy;
  DocumentReference? get uploadedBy => _uploadedBy;
  bool hasUploadedBy() => _uploadedBy != null;

  // "url" field.
  String? _url;
  String get url => _url ?? '';
  bool hasUrl() => _url != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _createdAt = snapshotData['created_at'] as DateTime?;
    _uploadedBy = snapshotData['uploaded_by'] as DocumentReference?;
    _url = snapshotData['url'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('links');

  static Stream<LinksRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => LinksRecord.fromSnapshot(s));

  static Future<LinksRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => LinksRecord.fromSnapshot(s));

  static LinksRecord fromSnapshot(DocumentSnapshot snapshot) => LinksRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static LinksRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      LinksRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'LinksRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is LinksRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createLinksRecordData({
  String? title,
  DateTime? createdAt,
  DocumentReference? uploadedBy,
  String? url,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'created_at': createdAt,
      'uploaded_by': uploadedBy,
      'url': url,
    }.withoutNulls,
  );

  return firestoreData;
}

class LinksRecordDocumentEquality implements Equality<LinksRecord> {
  const LinksRecordDocumentEquality();

  @override
  bool equals(LinksRecord? e1, LinksRecord? e2) {
    return e1?.title == e2?.title &&
        e1?.createdAt == e2?.createdAt &&
        e1?.uploadedBy == e2?.uploadedBy &&
        e1?.url == e2?.url;
  }

  @override
  int hash(LinksRecord? e) => const ListEquality()
      .hash([e?.title, e?.createdAt, e?.uploadedBy, e?.url]);

  @override
  bool isValidKey(Object? o) => o is LinksRecord;
}
