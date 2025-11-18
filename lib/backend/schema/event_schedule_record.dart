import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EventScheduleRecord extends FirestoreRecord {
  EventScheduleRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "location" field.
  String? _location;
  String get location => _location ?? '';
  bool hasLocation() => _location != null;

  // "isCheckIn" field.
  bool? _isCheckIn;
  bool get isCheckIn => _isCheckIn ?? false;
  bool hasIsCheckIn() => _isCheckIn != null;

  // "showTeamActionCheer" field.
  bool? _showTeamActionCheer;
  bool get showTeamActionCheer => _showTeamActionCheer ?? false;
  bool hasShowTeamActionCheer() => _showTeamActionCheer != null;

  // "showNightOfHonor" field.
  bool? _showNightOfHonor;
  bool get showNightOfHonor => _showNightOfHonor ?? false;
  bool hasShowNightOfHonor() => _showNightOfHonor != null;

  // "start" field.
  DateTime? _start;
  DateTime? get start => _start;
  bool hasStart() => _start != null;

  // "end" field.
  DateTime? _end;
  DateTime? get end => _end;
  bool hasEnd() => _end != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _location = snapshotData['location'] as String?;
    _isCheckIn = snapshotData['isCheckIn'] as bool?;
    _showTeamActionCheer = snapshotData['showTeamActionCheer'] as bool?;
    _showNightOfHonor = snapshotData['showNightOfHonor'] as bool?;
    _start = snapshotData['start'] as DateTime?;
    _end = snapshotData['end'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('event_schedule');

  static Stream<EventScheduleRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EventScheduleRecord.fromSnapshot(s));

  static Future<EventScheduleRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EventScheduleRecord.fromSnapshot(s));

  static EventScheduleRecord fromSnapshot(DocumentSnapshot snapshot) =>
      EventScheduleRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EventScheduleRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EventScheduleRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EventScheduleRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EventScheduleRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEventScheduleRecordData({
  String? title,
  String? location,
  bool? isCheckIn,
  bool? showTeamActionCheer,
  bool? showNightOfHonor,
  DateTime? start,
  DateTime? end,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'location': location,
      'isCheckIn': isCheckIn,
      'showTeamActionCheer': showTeamActionCheer,
      'showNightOfHonor': showNightOfHonor,
      'start': start,
      'end': end,
    }.withoutNulls,
  );

  return firestoreData;
}

class EventScheduleRecordDocumentEquality
    implements Equality<EventScheduleRecord> {
  const EventScheduleRecordDocumentEquality();

  @override
  bool equals(EventScheduleRecord? e1, EventScheduleRecord? e2) {
    return e1?.title == e2?.title &&
        e1?.location == e2?.location &&
        e1?.isCheckIn == e2?.isCheckIn &&
        e1?.showTeamActionCheer == e2?.showTeamActionCheer &&
        e1?.showNightOfHonor == e2?.showNightOfHonor &&
        e1?.start == e2?.start &&
        e1?.end == e2?.end;
  }

  @override
  int hash(EventScheduleRecord? e) => const ListEquality().hash([
        e?.title,
        e?.location,
        e?.isCheckIn,
        e?.showTeamActionCheer,
        e?.showNightOfHonor,
        e?.start,
        e?.end
      ]);

  @override
  bool isValidKey(Object? o) => o is EventScheduleRecord;
}
