// ignore_for_file: unnecessary_getters_setters
import '/backend/algolia/serialization_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ItinerariesStruct extends FFFirebaseStruct {
  ItinerariesStruct({
    String? title,
    DateTime? startTime,
    DateTime? endTime,
    String? coverImage,
    List<SpeakersStruct>? speakers,
    String? location,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _title = title,
        _startTime = startTime,
        _endTime = endTime,
        _coverImage = coverImage,
        _speakers = speakers,
        _location = location,
        super(firestoreUtilData);

  // "Title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "StartTime" field.
  DateTime? _startTime;
  DateTime? get startTime => _startTime;
  set startTime(DateTime? val) => _startTime = val;

  bool hasStartTime() => _startTime != null;

  // "EndTime" field.
  DateTime? _endTime;
  DateTime? get endTime => _endTime;
  set endTime(DateTime? val) => _endTime = val;

  bool hasEndTime() => _endTime != null;

  // "cover_image" field.
  String? _coverImage;
  String get coverImage => _coverImage ?? '';
  set coverImage(String? val) => _coverImage = val;

  bool hasCoverImage() => _coverImage != null;

  // "speakers" field.
  List<SpeakersStruct>? _speakers;
  List<SpeakersStruct> get speakers => _speakers ?? const [];
  set speakers(List<SpeakersStruct>? val) => _speakers = val;

  void updateSpeakers(Function(List<SpeakersStruct>) updateFn) {
    updateFn(_speakers ??= []);
  }

  bool hasSpeakers() => _speakers != null;

  // "location" field.
  String? _location;
  String get location => _location ?? '';
  set location(String? val) => _location = val;

  bool hasLocation() => _location != null;

  static ItinerariesStruct fromMap(Map<String, dynamic> data) =>
      ItinerariesStruct(
        title: data['Title'] as String?,
        startTime: data['StartTime'] as DateTime?,
        endTime: data['EndTime'] as DateTime?,
        coverImage: data['cover_image'] as String?,
        speakers: getStructList(
          data['speakers'],
          SpeakersStruct.fromMap,
        ),
        location: data['location'] as String?,
      );

  static ItinerariesStruct? maybeFromMap(dynamic data) => data is Map
      ? ItinerariesStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Title': _title,
        'StartTime': _startTime,
        'EndTime': _endTime,
        'cover_image': _coverImage,
        'speakers': _speakers?.map((e) => e.toMap()).toList(),
        'location': _location,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Title': serializeParam(
          _title,
          ParamType.String,
        ),
        'StartTime': serializeParam(
          _startTime,
          ParamType.DateTime,
        ),
        'EndTime': serializeParam(
          _endTime,
          ParamType.DateTime,
        ),
        'cover_image': serializeParam(
          _coverImage,
          ParamType.String,
        ),
        'speakers': serializeParam(
          _speakers,
          ParamType.DataStruct,
          isList: true,
        ),
        'location': serializeParam(
          _location,
          ParamType.String,
        ),
      }.withoutNulls;

  static ItinerariesStruct fromSerializableMap(Map<String, dynamic> data) =>
      ItinerariesStruct(
        title: deserializeParam(
          data['Title'],
          ParamType.String,
          false,
        ),
        startTime: deserializeParam(
          data['StartTime'],
          ParamType.DateTime,
          false,
        ),
        endTime: deserializeParam(
          data['EndTime'],
          ParamType.DateTime,
          false,
        ),
        coverImage: deserializeParam(
          data['cover_image'],
          ParamType.String,
          false,
        ),
        speakers: deserializeStructParam<SpeakersStruct>(
          data['speakers'],
          ParamType.DataStruct,
          true,
          structBuilder: SpeakersStruct.fromSerializableMap,
        ),
        location: deserializeParam(
          data['location'],
          ParamType.String,
          false,
        ),
      );

  static ItinerariesStruct fromAlgoliaData(Map<String, dynamic> data) =>
      ItinerariesStruct(
        title: convertAlgoliaParam(
          data['Title'],
          ParamType.String,
          false,
        ),
        startTime: convertAlgoliaParam(
          data['StartTime'],
          ParamType.DateTime,
          false,
        ),
        endTime: convertAlgoliaParam(
          data['EndTime'],
          ParamType.DateTime,
          false,
        ),
        coverImage: convertAlgoliaParam(
          data['cover_image'],
          ParamType.String,
          false,
        ),
        speakers: convertAlgoliaParam<SpeakersStruct>(
          data['speakers'],
          ParamType.DataStruct,
          true,
          structBuilder: SpeakersStruct.fromAlgoliaData,
        ),
        location: convertAlgoliaParam(
          data['location'],
          ParamType.String,
          false,
        ),
        firestoreUtilData: FirestoreUtilData(
          clearUnsetFields: false,
          create: true,
        ),
      );

  @override
  String toString() => 'ItinerariesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is ItinerariesStruct &&
        title == other.title &&
        startTime == other.startTime &&
        endTime == other.endTime &&
        coverImage == other.coverImage &&
        listEquality.equals(speakers, other.speakers) &&
        location == other.location;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([title, startTime, endTime, coverImage, speakers, location]);
}

ItinerariesStruct createItinerariesStruct({
  String? title,
  DateTime? startTime,
  DateTime? endTime,
  String? coverImage,
  String? location,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ItinerariesStruct(
      title: title,
      startTime: startTime,
      endTime: endTime,
      coverImage: coverImage,
      location: location,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ItinerariesStruct? updateItinerariesStruct(
  ItinerariesStruct? itineraries, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    itineraries
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addItinerariesStructData(
  Map<String, dynamic> firestoreData,
  ItinerariesStruct? itineraries,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (itineraries == null) {
    return;
  }
  if (itineraries.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && itineraries.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final itinerariesData =
      getItinerariesFirestoreData(itineraries, forFieldValue);
  final nestedData =
      itinerariesData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = itineraries.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getItinerariesFirestoreData(
  ItinerariesStruct? itineraries, [
  bool forFieldValue = false,
]) {
  if (itineraries == null) {
    return {};
  }
  final firestoreData = mapToFirestore(itineraries.toMap());

  // Add any Firestore field values
  itineraries.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getItinerariesListFirestoreData(
  List<ItinerariesStruct>? itinerariess,
) =>
    itinerariess?.map((e) => getItinerariesFirestoreData(e, true)).toList() ??
    [];
