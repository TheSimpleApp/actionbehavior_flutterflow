import 'dart:async';

import '/backend/algolia/algolia_manager.dart';
import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CentersRecord extends FirestoreRecord {
  CentersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "street" field.
  String? _street;
  String get street => _street ?? '';
  bool hasStreet() => _street != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  bool hasCity() => _city != null;

  // "state" field.
  String? _state;
  String get state => _state ?? '';
  bool hasState() => _state != null;

  // "zip" field.
  String? _zip;
  String get zip => _zip ?? '';
  bool hasZip() => _zip != null;

  // "Title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "Phone" field.
  String? _phone;
  String get phone => _phone ?? '';
  bool hasPhone() => _phone != null;

  // "ImageURL" field.
  String? _imageURL;
  String get imageURL => _imageURL ?? '';
  bool hasImageURL() => _imageURL != null;

  void _initializeFields() {
    _street = snapshotData['street'] as String?;
    _city = snapshotData['city'] as String?;
    _state = snapshotData['state'] as String?;
    _zip = snapshotData['zip'] as String?;
    _title = snapshotData['Title'] as String?;
    _phone = snapshotData['Phone'] as String?;
    _imageURL = snapshotData['ImageURL'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('centers');

  static Stream<CentersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CentersRecord.fromSnapshot(s));

  static Future<CentersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CentersRecord.fromSnapshot(s));

  static CentersRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CentersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CentersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CentersRecord._(reference, mapFromFirestore(data));

  static CentersRecord fromAlgolia(AlgoliaObjectSnapshot snapshot) =>
      CentersRecord.getDocumentFromData(
        {
          'street': snapshot.data['street'],
          'city': snapshot.data['city'],
          'state': snapshot.data['state'],
          'zip': snapshot.data['zip'],
          'Title': snapshot.data['Title'],
          'Phone': snapshot.data['Phone'],
          'ImageURL': snapshot.data['ImageURL'],
        },
        CentersRecord.collection.doc(snapshot.objectID),
      );

  static Future<List<CentersRecord>> search({
    String? term,
    FutureOr<LatLng>? location,
    int? maxResults,
    double? searchRadiusMeters,
    bool useCache = false,
  }) =>
      FFAlgoliaManager.instance
          .algoliaQuery(
            index: 'centers',
            term: term,
            maxResults: maxResults,
            location: location,
            searchRadiusMeters: searchRadiusMeters,
            useCache: useCache,
          )
          .then((r) => r.map(fromAlgolia).toList());

  @override
  String toString() =>
      'CentersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CentersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCentersRecordData({
  String? street,
  String? city,
  String? state,
  String? zip,
  String? title,
  String? phone,
  String? imageURL,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'street': street,
      'city': city,
      'state': state,
      'zip': zip,
      'Title': title,
      'Phone': phone,
      'ImageURL': imageURL,
    }.withoutNulls,
  );

  return firestoreData;
}

class CentersRecordDocumentEquality implements Equality<CentersRecord> {
  const CentersRecordDocumentEquality();

  @override
  bool equals(CentersRecord? e1, CentersRecord? e2) {
    return e1?.street == e2?.street &&
        e1?.city == e2?.city &&
        e1?.state == e2?.state &&
        e1?.zip == e2?.zip &&
        e1?.title == e2?.title &&
        e1?.phone == e2?.phone &&
        e1?.imageURL == e2?.imageURL;
  }

  @override
  int hash(CentersRecord? e) => const ListEquality().hash(
      [e?.street, e?.city, e?.state, e?.zip, e?.title, e?.phone, e?.imageURL]);

  @override
  bool isValidKey(Object? o) => o is CentersRecord;
}
