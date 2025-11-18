// ignore_for_file: unnecessary_getters_setters
import '/backend/algolia/serialization_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OnboardFormStruct extends FFFirebaseStruct {
  OnboardFormStruct({
    String? localToTexas,
    String? shirtSize,
    String? mealPreference,
    String? hotelAccommodations,
    List<MedicalAccommodationsStruct>? medicalAccommodations,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _localToTexas = localToTexas,
        _shirtSize = shirtSize,
        _mealPreference = mealPreference,
        _hotelAccommodations = hotelAccommodations,
        _medicalAccommodations = medicalAccommodations,
        super(firestoreUtilData);

  // "LocalToTexas" field.
  String? _localToTexas;
  String get localToTexas => _localToTexas ?? '';
  set localToTexas(String? val) => _localToTexas = val;

  bool hasLocalToTexas() => _localToTexas != null;

  // "ShirtSize" field.
  String? _shirtSize;
  String get shirtSize => _shirtSize ?? '';
  set shirtSize(String? val) => _shirtSize = val;

  bool hasShirtSize() => _shirtSize != null;

  // "MealPreference" field.
  String? _mealPreference;
  String get mealPreference => _mealPreference ?? '';
  set mealPreference(String? val) => _mealPreference = val;

  bool hasMealPreference() => _mealPreference != null;

  // "HotelAccommodations" field.
  String? _hotelAccommodations;
  String get hotelAccommodations => _hotelAccommodations ?? '';
  set hotelAccommodations(String? val) => _hotelAccommodations = val;

  bool hasHotelAccommodations() => _hotelAccommodations != null;

  // "MedicalAccommodations" field.
  List<MedicalAccommodationsStruct>? _medicalAccommodations;
  List<MedicalAccommodationsStruct> get medicalAccommodations =>
      _medicalAccommodations ?? const [];
  set medicalAccommodations(List<MedicalAccommodationsStruct>? val) =>
      _medicalAccommodations = val;

  void updateMedicalAccommodations(
      Function(List<MedicalAccommodationsStruct>) updateFn) {
    updateFn(_medicalAccommodations ??= []);
  }

  bool hasMedicalAccommodations() => _medicalAccommodations != null;

  static OnboardFormStruct fromMap(Map<String, dynamic> data) =>
      OnboardFormStruct(
        localToTexas: data['LocalToTexas'] as String?,
        shirtSize: data['ShirtSize'] as String?,
        mealPreference: data['MealPreference'] as String?,
        hotelAccommodations: data['HotelAccommodations'] as String?,
        medicalAccommodations: getStructList(
          data['MedicalAccommodations'],
          MedicalAccommodationsStruct.fromMap,
        ),
      );

  static OnboardFormStruct? maybeFromMap(dynamic data) => data is Map
      ? OnboardFormStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'LocalToTexas': _localToTexas,
        'ShirtSize': _shirtSize,
        'MealPreference': _mealPreference,
        'HotelAccommodations': _hotelAccommodations,
        'MedicalAccommodations':
            _medicalAccommodations?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'LocalToTexas': serializeParam(
          _localToTexas,
          ParamType.String,
        ),
        'ShirtSize': serializeParam(
          _shirtSize,
          ParamType.String,
        ),
        'MealPreference': serializeParam(
          _mealPreference,
          ParamType.String,
        ),
        'HotelAccommodations': serializeParam(
          _hotelAccommodations,
          ParamType.String,
        ),
        'MedicalAccommodations': serializeParam(
          _medicalAccommodations,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static OnboardFormStruct fromSerializableMap(Map<String, dynamic> data) =>
      OnboardFormStruct(
        localToTexas: deserializeParam(
          data['LocalToTexas'],
          ParamType.String,
          false,
        ),
        shirtSize: deserializeParam(
          data['ShirtSize'],
          ParamType.String,
          false,
        ),
        mealPreference: deserializeParam(
          data['MealPreference'],
          ParamType.String,
          false,
        ),
        hotelAccommodations: deserializeParam(
          data['HotelAccommodations'],
          ParamType.String,
          false,
        ),
        medicalAccommodations:
            deserializeStructParam<MedicalAccommodationsStruct>(
          data['MedicalAccommodations'],
          ParamType.DataStruct,
          true,
          structBuilder: MedicalAccommodationsStruct.fromSerializableMap,
        ),
      );

  static OnboardFormStruct fromAlgoliaData(Map<String, dynamic> data) =>
      OnboardFormStruct(
        localToTexas: convertAlgoliaParam(
          data['LocalToTexas'],
          ParamType.String,
          false,
        ),
        shirtSize: convertAlgoliaParam(
          data['ShirtSize'],
          ParamType.String,
          false,
        ),
        mealPreference: convertAlgoliaParam(
          data['MealPreference'],
          ParamType.String,
          false,
        ),
        hotelAccommodations: convertAlgoliaParam(
          data['HotelAccommodations'],
          ParamType.String,
          false,
        ),
        medicalAccommodations: convertAlgoliaParam<MedicalAccommodationsStruct>(
          data['MedicalAccommodations'],
          ParamType.DataStruct,
          true,
          structBuilder: MedicalAccommodationsStruct.fromAlgoliaData,
        ),
        firestoreUtilData: FirestoreUtilData(
          clearUnsetFields: false,
          create: true,
        ),
      );

  @override
  String toString() => 'OnboardFormStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is OnboardFormStruct &&
        localToTexas == other.localToTexas &&
        shirtSize == other.shirtSize &&
        mealPreference == other.mealPreference &&
        hotelAccommodations == other.hotelAccommodations &&
        listEquality.equals(medicalAccommodations, other.medicalAccommodations);
  }

  @override
  int get hashCode => const ListEquality().hash([
        localToTexas,
        shirtSize,
        mealPreference,
        hotelAccommodations,
        medicalAccommodations
      ]);
}

OnboardFormStruct createOnboardFormStruct({
  String? localToTexas,
  String? shirtSize,
  String? mealPreference,
  String? hotelAccommodations,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    OnboardFormStruct(
      localToTexas: localToTexas,
      shirtSize: shirtSize,
      mealPreference: mealPreference,
      hotelAccommodations: hotelAccommodations,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

OnboardFormStruct? updateOnboardFormStruct(
  OnboardFormStruct? onboardForm, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    onboardForm
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addOnboardFormStructData(
  Map<String, dynamic> firestoreData,
  OnboardFormStruct? onboardForm,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (onboardForm == null) {
    return;
  }
  if (onboardForm.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && onboardForm.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final onboardFormData =
      getOnboardFormFirestoreData(onboardForm, forFieldValue);
  final nestedData =
      onboardFormData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = onboardForm.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getOnboardFormFirestoreData(
  OnboardFormStruct? onboardForm, [
  bool forFieldValue = false,
]) {
  if (onboardForm == null) {
    return {};
  }
  final firestoreData = mapToFirestore(onboardForm.toMap());

  // Add any Firestore field values
  onboardForm.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getOnboardFormListFirestoreData(
  List<OnboardFormStruct>? onboardForms,
) =>
    onboardForms?.map((e) => getOnboardFormFirestoreData(e, true)).toList() ??
    [];
