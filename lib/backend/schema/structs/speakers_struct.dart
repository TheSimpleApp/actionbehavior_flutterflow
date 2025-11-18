// ignore_for_file: unnecessary_getters_setters
import '/backend/algolia/serialization_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class SpeakersStruct extends FFFirebaseStruct {
  SpeakersStruct({
    String? profilePicture,
    String? name,
    String? title,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _profilePicture = profilePicture,
        _name = name,
        _title = title,
        super(firestoreUtilData);

  // "profile_picture" field.
  String? _profilePicture;
  String get profilePicture => _profilePicture ?? '';
  set profilePicture(String? val) => _profilePicture = val;

  bool hasProfilePicture() => _profilePicture != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  static SpeakersStruct fromMap(Map<String, dynamic> data) => SpeakersStruct(
        profilePicture: data['profile_picture'] as String?,
        name: data['name'] as String?,
        title: data['title'] as String?,
      );

  static SpeakersStruct? maybeFromMap(dynamic data) =>
      data is Map ? SpeakersStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'profile_picture': _profilePicture,
        'name': _name,
        'title': _title,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'profile_picture': serializeParam(
          _profilePicture,
          ParamType.String,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
      }.withoutNulls;

  static SpeakersStruct fromSerializableMap(Map<String, dynamic> data) =>
      SpeakersStruct(
        profilePicture: deserializeParam(
          data['profile_picture'],
          ParamType.String,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
      );

  static SpeakersStruct fromAlgoliaData(Map<String, dynamic> data) =>
      SpeakersStruct(
        profilePicture: convertAlgoliaParam(
          data['profile_picture'],
          ParamType.String,
          false,
        ),
        name: convertAlgoliaParam(
          data['name'],
          ParamType.String,
          false,
        ),
        title: convertAlgoliaParam(
          data['title'],
          ParamType.String,
          false,
        ),
        firestoreUtilData: FirestoreUtilData(
          clearUnsetFields: false,
          create: true,
        ),
      );

  @override
  String toString() => 'SpeakersStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SpeakersStruct &&
        profilePicture == other.profilePicture &&
        name == other.name &&
        title == other.title;
  }

  @override
  int get hashCode => const ListEquality().hash([profilePicture, name, title]);
}

SpeakersStruct createSpeakersStruct({
  String? profilePicture,
  String? name,
  String? title,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    SpeakersStruct(
      profilePicture: profilePicture,
      name: name,
      title: title,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

SpeakersStruct? updateSpeakersStruct(
  SpeakersStruct? speakers, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    speakers
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addSpeakersStructData(
  Map<String, dynamic> firestoreData,
  SpeakersStruct? speakers,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (speakers == null) {
    return;
  }
  if (speakers.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && speakers.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final speakersData = getSpeakersFirestoreData(speakers, forFieldValue);
  final nestedData = speakersData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = speakers.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getSpeakersFirestoreData(
  SpeakersStruct? speakers, [
  bool forFieldValue = false,
]) {
  if (speakers == null) {
    return {};
  }
  final firestoreData = mapToFirestore(speakers.toMap());

  // Add any Firestore field values
  speakers.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getSpeakersListFirestoreData(
  List<SpeakersStruct>? speakerss,
) =>
    speakerss?.map((e) => getSpeakersFirestoreData(e, true)).toList() ?? [];
