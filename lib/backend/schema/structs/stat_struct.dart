// ignore_for_file: unnecessary_getters_setters
import '/backend/algolia/serialization_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class StatStruct extends FFFirebaseStruct {
  StatStruct({
    String? name,
    int? value,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        _value = value,
        super(firestoreUtilData);

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "value" field.
  int? _value;
  int get value => _value ?? 0;
  set value(int? val) => _value = val;

  void incrementValue(int amount) => value = value + amount;

  bool hasValue() => _value != null;

  static StatStruct fromMap(Map<String, dynamic> data) => StatStruct(
        name: data['name'] as String?,
        value: castToType<int>(data['value']),
      );

  static StatStruct? maybeFromMap(dynamic data) =>
      data is Map ? StatStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'value': _value,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'value': serializeParam(
          _value,
          ParamType.int,
        ),
      }.withoutNulls;

  static StatStruct fromSerializableMap(Map<String, dynamic> data) =>
      StatStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        value: deserializeParam(
          data['value'],
          ParamType.int,
          false,
        ),
      );

  static StatStruct fromAlgoliaData(Map<String, dynamic> data) => StatStruct(
        name: convertAlgoliaParam(
          data['name'],
          ParamType.String,
          false,
        ),
        value: convertAlgoliaParam(
          data['value'],
          ParamType.int,
          false,
        ),
        firestoreUtilData: FirestoreUtilData(
          clearUnsetFields: false,
          create: true,
        ),
      );

  @override
  String toString() => 'StatStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is StatStruct && name == other.name && value == other.value;
  }

  @override
  int get hashCode => const ListEquality().hash([name, value]);
}

StatStruct createStatStruct({
  String? name,
  int? value,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    StatStruct(
      name: name,
      value: value,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

StatStruct? updateStatStruct(
  StatStruct? stat, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    stat
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addStatStructData(
  Map<String, dynamic> firestoreData,
  StatStruct? stat,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (stat == null) {
    return;
  }
  if (stat.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue && stat.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final statData = getStatFirestoreData(stat, forFieldValue);
  final nestedData = statData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = stat.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getStatFirestoreData(
  StatStruct? stat, [
  bool forFieldValue = false,
]) {
  if (stat == null) {
    return {};
  }
  final firestoreData = mapToFirestore(stat.toMap());

  // Add any Firestore field values
  stat.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getStatListFirestoreData(
  List<StatStruct>? stats,
) =>
    stats?.map((e) => getStatFirestoreData(e, true)).toList() ?? [];
