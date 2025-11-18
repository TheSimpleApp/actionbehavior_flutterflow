import 'dart:async';

import '/backend/algolia/serialization_util.dart';
import '/backend/algolia/algolia_manager.dart';
import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EventRecord extends FirestoreRecord {
  EventRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "itinerary" field.
  List<ItinerariesStruct>? _itinerary;
  List<ItinerariesStruct> get itinerary => _itinerary ?? const [];
  bool hasItinerary() => _itinerary != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "location" field.
  String? _location;
  String get location => _location ?? '';
  bool hasLocation() => _location != null;

  void _initializeFields() {
    _date = snapshotData['date'] as DateTime?;
    _itinerary = getStructList(
      snapshotData['itinerary'],
      ItinerariesStruct.fromMap,
    );
    _name = snapshotData['name'] as String?;
    _location = snapshotData['location'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('event');

  static Stream<EventRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EventRecord.fromSnapshot(s));

  static Future<EventRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EventRecord.fromSnapshot(s));

  static EventRecord fromSnapshot(DocumentSnapshot snapshot) => EventRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EventRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EventRecord._(reference, mapFromFirestore(data));

  static EventRecord fromAlgolia(AlgoliaObjectSnapshot snapshot) =>
      EventRecord.getDocumentFromData(
        {
          'date': convertAlgoliaParam(
            snapshot.data['date'],
            ParamType.DateTime,
            false,
          ),
          'itinerary': safeGet(
            () => (snapshot.data['itinerary'] as Iterable)
                .map((d) => ItinerariesStruct.fromAlgoliaData(d).toMap())
                .toList(),
          ),
          'name': snapshot.data['name'],
          'location': snapshot.data['location'],
        },
        EventRecord.collection.doc(snapshot.objectID),
      );

  static Future<List<EventRecord>> search({
    String? term,
    FutureOr<LatLng>? location,
    int? maxResults,
    double? searchRadiusMeters,
    bool useCache = false,
  }) =>
      FFAlgoliaManager.instance
          .algoliaQuery(
            index: 'event',
            term: term,
            maxResults: maxResults,
            location: location,
            searchRadiusMeters: searchRadiusMeters,
            useCache: useCache,
          )
          .then((r) => r.map(fromAlgolia).toList());

  @override
  String toString() =>
      'EventRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EventRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEventRecordData({
  DateTime? date,
  String? name,
  String? location,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'date': date,
      'name': name,
      'location': location,
    }.withoutNulls,
  );

  return firestoreData;
}

class EventRecordDocumentEquality implements Equality<EventRecord> {
  const EventRecordDocumentEquality();

  @override
  bool equals(EventRecord? e1, EventRecord? e2) {
    const listEquality = ListEquality();
    return e1?.date == e2?.date &&
        listEquality.equals(e1?.itinerary, e2?.itinerary) &&
        e1?.name == e2?.name &&
        e1?.location == e2?.location;
  }

  @override
  int hash(EventRecord? e) =>
      const ListEquality().hash([e?.date, e?.itinerary, e?.name, e?.location]);

  @override
  bool isValidKey(Object? o) => o is EventRecord;
}
