import 'dart:async';

import '/backend/algolia/serialization_util.dart';
import '/backend/algolia/algolia_manager.dart';
import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TravelPoliciesRecord extends FirestoreRecord {
  TravelPoliciesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "distance" field.
  String? _distance;
  String get distance => _distance ?? '';
  bool hasDistance() => _distance != null;

  // "flight" field.
  String? _flight;
  String get flight => _flight ?? '';
  bool hasFlight() => _flight != null;

  // "hotel" field.
  String? _hotel;
  String get hotel => _hotel ?? '';
  bool hasHotel() => _hotel != null;

  // "mileage" field.
  String? _mileage;
  String get mileage => _mileage ?? '';
  bool hasMileage() => _mileage != null;

  // "parking" field.
  String? _parking;
  String get parking => _parking ?? '';
  bool hasParking() => _parking != null;

  // "rideshare" field.
  String? _rideshare;
  String get rideshare => _rideshare ?? '';
  bool hasRideshare() => _rideshare != null;

  // "unique_cases" field.
  String? _uniqueCases;
  String get uniqueCases => _uniqueCases ?? '';
  bool hasUniqueCases() => _uniqueCases != null;

  // "background_color" field.
  Color? _backgroundColor;
  Color? get backgroundColor => _backgroundColor;
  bool hasBackgroundColor() => _backgroundColor != null;

  void _initializeFields() {
    _distance = snapshotData['distance'] as String?;
    _flight = snapshotData['flight'] as String?;
    _hotel = snapshotData['hotel'] as String?;
    _mileage = snapshotData['mileage'] as String?;
    _parking = snapshotData['parking'] as String?;
    _rideshare = snapshotData['rideshare'] as String?;
    _uniqueCases = snapshotData['unique_cases'] as String?;
    _backgroundColor = getSchemaColor(snapshotData['background_color']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('TravelPolicies');

  static Stream<TravelPoliciesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TravelPoliciesRecord.fromSnapshot(s));

  static Future<TravelPoliciesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TravelPoliciesRecord.fromSnapshot(s));

  static TravelPoliciesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TravelPoliciesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TravelPoliciesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TravelPoliciesRecord._(reference, mapFromFirestore(data));

  static TravelPoliciesRecord fromAlgolia(AlgoliaObjectSnapshot snapshot) =>
      TravelPoliciesRecord.getDocumentFromData(
        {
          'distance': snapshot.data['distance'],
          'flight': snapshot.data['flight'],
          'hotel': snapshot.data['hotel'],
          'mileage': snapshot.data['mileage'],
          'parking': snapshot.data['parking'],
          'rideshare': snapshot.data['rideshare'],
          'unique_cases': snapshot.data['unique_cases'],
          'background_color': convertAlgoliaParam(
            snapshot.data['background_color'],
            ParamType.Color,
            false,
          ),
        },
        TravelPoliciesRecord.collection.doc(snapshot.objectID),
      );

  static Future<List<TravelPoliciesRecord>> search({
    String? term,
    FutureOr<LatLng>? location,
    int? maxResults,
    double? searchRadiusMeters,
    bool useCache = false,
  }) =>
      FFAlgoliaManager.instance
          .algoliaQuery(
            index: 'TravelPolicies',
            term: term,
            maxResults: maxResults,
            location: location,
            searchRadiusMeters: searchRadiusMeters,
            useCache: useCache,
          )
          .then((r) => r.map(fromAlgolia).toList());

  @override
  String toString() =>
      'TravelPoliciesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TravelPoliciesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTravelPoliciesRecordData({
  String? distance,
  String? flight,
  String? hotel,
  String? mileage,
  String? parking,
  String? rideshare,
  String? uniqueCases,
  Color? backgroundColor,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'distance': distance,
      'flight': flight,
      'hotel': hotel,
      'mileage': mileage,
      'parking': parking,
      'rideshare': rideshare,
      'unique_cases': uniqueCases,
      'background_color': backgroundColor,
    }.withoutNulls,
  );

  return firestoreData;
}

class TravelPoliciesRecordDocumentEquality
    implements Equality<TravelPoliciesRecord> {
  const TravelPoliciesRecordDocumentEquality();

  @override
  bool equals(TravelPoliciesRecord? e1, TravelPoliciesRecord? e2) {
    return e1?.distance == e2?.distance &&
        e1?.flight == e2?.flight &&
        e1?.hotel == e2?.hotel &&
        e1?.mileage == e2?.mileage &&
        e1?.parking == e2?.parking &&
        e1?.rideshare == e2?.rideshare &&
        e1?.uniqueCases == e2?.uniqueCases &&
        e1?.backgroundColor == e2?.backgroundColor;
  }

  @override
  int hash(TravelPoliciesRecord? e) => const ListEquality().hash([
        e?.distance,
        e?.flight,
        e?.hotel,
        e?.mileage,
        e?.parking,
        e?.rideshare,
        e?.uniqueCases,
        e?.backgroundColor
      ]);

  @override
  bool isValidKey(Object? o) => o is TravelPoliciesRecord;
}
