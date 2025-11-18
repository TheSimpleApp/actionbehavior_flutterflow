// ignore_for_file: unnecessary_getters_setters
import '/backend/algolia/serialization_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MedicalAccommodationsStruct extends FFFirebaseStruct {
  MedicalAccommodationsStruct({
    String? details,
    List<String>? documentation,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _details = details,
        _documentation = documentation,
        super(firestoreUtilData);

  // "details" field.
  String? _details;
  String get details => _details ?? '';
  set details(String? val) => _details = val;

  bool hasDetails() => _details != null;

  // "documentation" field.
  List<String>? _documentation;
  List<String> get documentation => _documentation ?? const [];
  set documentation(List<String>? val) => _documentation = val;

  void updateDocumentation(Function(List<String>) updateFn) {
    updateFn(_documentation ??= []);
  }

  bool hasDocumentation() => _documentation != null;

  static MedicalAccommodationsStruct fromMap(Map<String, dynamic> data) =>
      MedicalAccommodationsStruct(
        details: data['details'] as String?,
        documentation: getDataList(data['documentation']),
      );

  static MedicalAccommodationsStruct? maybeFromMap(dynamic data) => data is Map
      ? MedicalAccommodationsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'details': _details,
        'documentation': _documentation,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'details': serializeParam(
          _details,
          ParamType.String,
        ),
        'documentation': serializeParam(
          _documentation,
          ParamType.String,
          isList: true,
        ),
      }.withoutNulls;

  static MedicalAccommodationsStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      MedicalAccommodationsStruct(
        details: deserializeParam(
          data['details'],
          ParamType.String,
          false,
        ),
        documentation: deserializeParam<String>(
          data['documentation'],
          ParamType.String,
          true,
        ),
      );

  static MedicalAccommodationsStruct fromAlgoliaData(
          Map<String, dynamic> data) =>
      MedicalAccommodationsStruct(
        details: convertAlgoliaParam(
          data['details'],
          ParamType.String,
          false,
        ),
        documentation: convertAlgoliaParam<String>(
          data['documentation'],
          ParamType.String,
          true,
        ),
        firestoreUtilData: FirestoreUtilData(
          clearUnsetFields: false,
          create: true,
        ),
      );

  @override
  String toString() => 'MedicalAccommodationsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is MedicalAccommodationsStruct &&
        details == other.details &&
        listEquality.equals(documentation, other.documentation);
  }

  @override
  int get hashCode => const ListEquality().hash([details, documentation]);
}

MedicalAccommodationsStruct createMedicalAccommodationsStruct({
  String? details,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    MedicalAccommodationsStruct(
      details: details,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

MedicalAccommodationsStruct? updateMedicalAccommodationsStruct(
  MedicalAccommodationsStruct? medicalAccommodations, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    medicalAccommodations
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addMedicalAccommodationsStructData(
  Map<String, dynamic> firestoreData,
  MedicalAccommodationsStruct? medicalAccommodations,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (medicalAccommodations == null) {
    return;
  }
  if (medicalAccommodations.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue &&
      medicalAccommodations.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final medicalAccommodationsData = getMedicalAccommodationsFirestoreData(
      medicalAccommodations, forFieldValue);
  final nestedData =
      medicalAccommodationsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      medicalAccommodations.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getMedicalAccommodationsFirestoreData(
  MedicalAccommodationsStruct? medicalAccommodations, [
  bool forFieldValue = false,
]) {
  if (medicalAccommodations == null) {
    return {};
  }
  final firestoreData = mapToFirestore(medicalAccommodations.toMap());

  // Add any Firestore field values
  medicalAccommodations.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getMedicalAccommodationsListFirestoreData(
  List<MedicalAccommodationsStruct>? medicalAccommodationss,
) =>
    medicalAccommodationss
        ?.map((e) => getMedicalAccommodationsFirestoreData(e, true))
        .toList() ??
    [];
