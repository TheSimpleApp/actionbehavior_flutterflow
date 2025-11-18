// ignore_for_file: unnecessary_getters_setters
import '/backend/algolia/serialization_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class DaysDataTypeStruct extends FFFirebaseStruct {
  DaysDataTypeStruct({
    String? day,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _day = day,
        super(firestoreUtilData);

  // "Day" field.
  String? _day;
  String get day => _day ?? '';
  set day(String? val) => _day = val;

  bool hasDay() => _day != null;

  static DaysDataTypeStruct fromMap(Map<String, dynamic> data) =>
      DaysDataTypeStruct(
        day: data['Day'] as String?,
      );

  static DaysDataTypeStruct? maybeFromMap(dynamic data) => data is Map
      ? DaysDataTypeStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Day': _day,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Day': serializeParam(
          _day,
          ParamType.String,
        ),
      }.withoutNulls;

  static DaysDataTypeStruct fromSerializableMap(Map<String, dynamic> data) =>
      DaysDataTypeStruct(
        day: deserializeParam(
          data['Day'],
          ParamType.String,
          false,
        ),
      );

  static DaysDataTypeStruct fromAlgoliaData(Map<String, dynamic> data) =>
      DaysDataTypeStruct(
        day: convertAlgoliaParam(
          data['Day'],
          ParamType.String,
          false,
        ),
        firestoreUtilData: FirestoreUtilData(
          clearUnsetFields: false,
          create: true,
        ),
      );

  @override
  String toString() => 'DaysDataTypeStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DaysDataTypeStruct && day == other.day;
  }

  @override
  int get hashCode => const ListEquality().hash([day]);
}

DaysDataTypeStruct createDaysDataTypeStruct({
  String? day,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DaysDataTypeStruct(
      day: day,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DaysDataTypeStruct? updateDaysDataTypeStruct(
  DaysDataTypeStruct? daysDataType, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    daysDataType
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDaysDataTypeStructData(
  Map<String, dynamic> firestoreData,
  DaysDataTypeStruct? daysDataType,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (daysDataType == null) {
    return;
  }
  if (daysDataType.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && daysDataType.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final daysDataTypeData =
      getDaysDataTypeFirestoreData(daysDataType, forFieldValue);
  final nestedData =
      daysDataTypeData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = daysDataType.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDaysDataTypeFirestoreData(
  DaysDataTypeStruct? daysDataType, [
  bool forFieldValue = false,
]) {
  if (daysDataType == null) {
    return {};
  }
  final firestoreData = mapToFirestore(daysDataType.toMap());

  // Add any Firestore field values
  daysDataType.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDaysDataTypeListFirestoreData(
  List<DaysDataTypeStruct>? daysDataTypes,
) =>
    daysDataTypes?.map((e) => getDaysDataTypeFirestoreData(e, true)).toList() ??
    [];
