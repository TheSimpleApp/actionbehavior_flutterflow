import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PushNotificationsRecord extends FirestoreRecord {
  PushNotificationsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "notification_text" field.
  String? _notificationText;
  String get notificationText => _notificationText ?? '';
  bool hasNotificationText() => _notificationText != null;

  // "notification_title" field.
  String? _notificationTitle;
  String get notificationTitle => _notificationTitle ?? '';
  bool hasNotificationTitle() => _notificationTitle != null;

  // "scheduled_time" field.
  DateTime? _scheduledTime;
  DateTime? get scheduledTime => _scheduledTime;
  bool hasScheduledTime() => _scheduledTime != null;

  // "sender" field.
  DocumentReference? _sender;
  DocumentReference? get sender => _sender;
  bool hasSender() => _sender != null;

  // "timestamp" field.
  DateTime? _timestamp;
  DateTime? get timestamp => _timestamp;
  bool hasTimestamp() => _timestamp != null;

  void _initializeFields() {
    _notificationText = snapshotData['notification_text'] as String?;
    _notificationTitle = snapshotData['notification_title'] as String?;
    _scheduledTime = snapshotData['scheduled_time'] as DateTime?;
    _sender = snapshotData['sender'] as DocumentReference?;
    _timestamp = snapshotData['timestamp'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('push_notifications');

  static Stream<PushNotificationsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PushNotificationsRecord.fromSnapshot(s));

  static Future<PushNotificationsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => PushNotificationsRecord.fromSnapshot(s));

  static PushNotificationsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PushNotificationsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PushNotificationsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PushNotificationsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PushNotificationsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PushNotificationsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPushNotificationsRecordData({
  String? notificationText,
  String? notificationTitle,
  DateTime? scheduledTime,
  DocumentReference? sender,
  DateTime? timestamp,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'notification_text': notificationText,
      'notification_title': notificationTitle,
      'scheduled_time': scheduledTime,
      'sender': sender,
      'timestamp': timestamp,
    }.withoutNulls,
  );

  return firestoreData;
}

class PushNotificationsRecordDocumentEquality
    implements Equality<PushNotificationsRecord> {
  const PushNotificationsRecordDocumentEquality();

  @override
  bool equals(PushNotificationsRecord? e1, PushNotificationsRecord? e2) {
    return e1?.notificationText == e2?.notificationText &&
        e1?.notificationTitle == e2?.notificationTitle &&
        e1?.scheduledTime == e2?.scheduledTime &&
        e1?.sender == e2?.sender &&
        e1?.timestamp == e2?.timestamp;
  }

  @override
  int hash(PushNotificationsRecord? e) => const ListEquality().hash([
        e?.notificationText,
        e?.notificationTitle,
        e?.scheduledTime,
        e?.sender,
        e?.timestamp
      ]);

  @override
  bool isValidKey(Object? o) => o is PushNotificationsRecord;
}
