import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EventSpeakersRecord extends FirestoreRecord {
  EventSpeakersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  // "order" field.
  int? _order;
  int get order => _order ?? 0;
  bool hasOrder() => _order != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _title = snapshotData['title'] as String?;
    _image = snapshotData['image'] as String?;
    _order = castToType<int>(snapshotData['order']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('event_speakers');

  static Stream<EventSpeakersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EventSpeakersRecord.fromSnapshot(s));

  static Future<EventSpeakersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EventSpeakersRecord.fromSnapshot(s));

  static EventSpeakersRecord fromSnapshot(DocumentSnapshot snapshot) =>
      EventSpeakersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EventSpeakersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EventSpeakersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EventSpeakersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EventSpeakersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEventSpeakersRecordData({
  String? name,
  String? title,
  String? image,
  int? order,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'title': title,
      'image': image,
      'order': order,
    }.withoutNulls,
  );

  return firestoreData;
}

class EventSpeakersRecordDocumentEquality
    implements Equality<EventSpeakersRecord> {
  const EventSpeakersRecordDocumentEquality();

  @override
  bool equals(EventSpeakersRecord? e1, EventSpeakersRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.title == e2?.title &&
        e1?.image == e2?.image &&
        e1?.order == e2?.order;
  }

  @override
  int hash(EventSpeakersRecord? e) =>
      const ListEquality().hash([e?.name, e?.title, e?.image, e?.order]);

  @override
  bool isValidKey(Object? o) => o is EventSpeakersRecord;
}
