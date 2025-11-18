// ignore_for_file: unnecessary_getters_setters
import '/backend/algolia/serialization_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class EventDataTypeStruct extends FFFirebaseStruct {
  EventDataTypeStruct({
    String? eventName,
    DateTime? eventDate,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _eventName = eventName,
        _eventDate = eventDate,
        super(firestoreUtilData);

  // "eventName" field.
  String? _eventName;
  String get eventName => _eventName ?? '';
  set eventName(String? val) => _eventName = val;

  bool hasEventName() => _eventName != null;

  // "eventDate" field.
  DateTime? _eventDate;
  DateTime? get eventDate => _eventDate;
  set eventDate(DateTime? val) => _eventDate = val;

  bool hasEventDate() => _eventDate != null;

  static EventDataTypeStruct fromMap(Map<String, dynamic> data) =>
      EventDataTypeStruct(
        eventName: data['eventName'] as String?,
        eventDate: data['eventDate'] as DateTime?,
      );

  static EventDataTypeStruct? maybeFromMap(dynamic data) => data is Map
      ? EventDataTypeStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'eventName': _eventName,
        'eventDate': _eventDate,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'eventName': serializeParam(
          _eventName,
          ParamType.String,
        ),
        'eventDate': serializeParam(
          _eventDate,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static EventDataTypeStruct fromSerializableMap(Map<String, dynamic> data) =>
      EventDataTypeStruct(
        eventName: deserializeParam(
          data['eventName'],
          ParamType.String,
          false,
        ),
        eventDate: deserializeParam(
          data['eventDate'],
          ParamType.DateTime,
          false,
        ),
      );

  static EventDataTypeStruct fromAlgoliaData(Map<String, dynamic> data) =>
      EventDataTypeStruct(
        eventName: convertAlgoliaParam(
          data['eventName'],
          ParamType.String,
          false,
        ),
        eventDate: convertAlgoliaParam(
          data['eventDate'],
          ParamType.DateTime,
          false,
        ),
        firestoreUtilData: FirestoreUtilData(
          clearUnsetFields: false,
          create: true,
        ),
      );

  @override
  String toString() => 'EventDataTypeStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is EventDataTypeStruct &&
        eventName == other.eventName &&
        eventDate == other.eventDate;
  }

  @override
  int get hashCode => const ListEquality().hash([eventName, eventDate]);
}

EventDataTypeStruct createEventDataTypeStruct({
  String? eventName,
  DateTime? eventDate,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    EventDataTypeStruct(
      eventName: eventName,
      eventDate: eventDate,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

EventDataTypeStruct? updateEventDataTypeStruct(
  EventDataTypeStruct? eventDataType, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    eventDataType
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addEventDataTypeStructData(
  Map<String, dynamic> firestoreData,
  EventDataTypeStruct? eventDataType,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (eventDataType == null) {
    return;
  }
  if (eventDataType.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && eventDataType.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final eventDataTypeData =
      getEventDataTypeFirestoreData(eventDataType, forFieldValue);
  final nestedData =
      eventDataTypeData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = eventDataType.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getEventDataTypeFirestoreData(
  EventDataTypeStruct? eventDataType, [
  bool forFieldValue = false,
]) {
  if (eventDataType == null) {
    return {};
  }
  final firestoreData = mapToFirestore(eventDataType.toMap());

  // Add any Firestore field values
  eventDataType.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getEventDataTypeListFirestoreData(
  List<EventDataTypeStruct>? eventDataTypes,
) =>
    eventDataTypes
        ?.map((e) => getEventDataTypeFirestoreData(e, true))
        .toList() ??
    [];
