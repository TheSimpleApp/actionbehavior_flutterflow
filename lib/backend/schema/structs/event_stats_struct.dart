// ignore_for_file: unnecessary_getters_setters
import '/backend/algolia/serialization_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class EventStatsStruct extends FFFirebaseStruct {
  EventStatsStruct({
    int? usersRegistered,
    int? usersEligible,
    int? mealChicken,
    int? mealFish,
    int? mealVegan,
    int? shirtSizeS,
    int? shirtSizeM,
    int? shirtSizeL,
    int? shirtSizeXL,
    int? shirtSizeXXL,
    int? shirtSize3XL,
    int? shirtSize4XL,
    int? hotelAccommodationsFridaySaturday,
    int? hotelAccommodationsSaturdayOnly,
    int? totalShirts,
    int? totalMeals,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _usersRegistered = usersRegistered,
        _usersEligible = usersEligible,
        _mealChicken = mealChicken,
        _mealFish = mealFish,
        _mealVegan = mealVegan,
        _shirtSizeS = shirtSizeS,
        _shirtSizeM = shirtSizeM,
        _shirtSizeL = shirtSizeL,
        _shirtSizeXL = shirtSizeXL,
        _shirtSizeXXL = shirtSizeXXL,
        _shirtSize3XL = shirtSize3XL,
        _shirtSize4XL = shirtSize4XL,
        _hotelAccommodationsFridaySaturday = hotelAccommodationsFridaySaturday,
        _hotelAccommodationsSaturdayOnly = hotelAccommodationsSaturdayOnly,
        _totalShirts = totalShirts,
        _totalMeals = totalMeals,
        super(firestoreUtilData);

  // "users_registered" field.
  int? _usersRegistered;
  int get usersRegistered => _usersRegistered ?? 0;
  set usersRegistered(int? val) => _usersRegistered = val;

  void incrementUsersRegistered(int amount) =>
      usersRegistered = usersRegistered + amount;

  bool hasUsersRegistered() => _usersRegistered != null;

  // "users_eligible" field.
  int? _usersEligible;
  int get usersEligible => _usersEligible ?? 0;
  set usersEligible(int? val) => _usersEligible = val;

  void incrementUsersEligible(int amount) =>
      usersEligible = usersEligible + amount;

  bool hasUsersEligible() => _usersEligible != null;

  // "meal_chicken" field.
  int? _mealChicken;
  int get mealChicken => _mealChicken ?? 0;
  set mealChicken(int? val) => _mealChicken = val;

  void incrementMealChicken(int amount) => mealChicken = mealChicken + amount;

  bool hasMealChicken() => _mealChicken != null;

  // "meal_fish" field.
  int? _mealFish;
  int get mealFish => _mealFish ?? 0;
  set mealFish(int? val) => _mealFish = val;

  void incrementMealFish(int amount) => mealFish = mealFish + amount;

  bool hasMealFish() => _mealFish != null;

  // "meal_vegan" field.
  int? _mealVegan;
  int get mealVegan => _mealVegan ?? 0;
  set mealVegan(int? val) => _mealVegan = val;

  void incrementMealVegan(int amount) => mealVegan = mealVegan + amount;

  bool hasMealVegan() => _mealVegan != null;

  // "shirtSize_S" field.
  int? _shirtSizeS;
  int get shirtSizeS => _shirtSizeS ?? 0;
  set shirtSizeS(int? val) => _shirtSizeS = val;

  void incrementShirtSizeS(int amount) => shirtSizeS = shirtSizeS + amount;

  bool hasShirtSizeS() => _shirtSizeS != null;

  // "shirtSize_M" field.
  int? _shirtSizeM;
  int get shirtSizeM => _shirtSizeM ?? 0;
  set shirtSizeM(int? val) => _shirtSizeM = val;

  void incrementShirtSizeM(int amount) => shirtSizeM = shirtSizeM + amount;

  bool hasShirtSizeM() => _shirtSizeM != null;

  // "shirtSize_L" field.
  int? _shirtSizeL;
  int get shirtSizeL => _shirtSizeL ?? 0;
  set shirtSizeL(int? val) => _shirtSizeL = val;

  void incrementShirtSizeL(int amount) => shirtSizeL = shirtSizeL + amount;

  bool hasShirtSizeL() => _shirtSizeL != null;

  // "shirtSize_XL" field.
  int? _shirtSizeXL;
  int get shirtSizeXL => _shirtSizeXL ?? 0;
  set shirtSizeXL(int? val) => _shirtSizeXL = val;

  void incrementShirtSizeXL(int amount) => shirtSizeXL = shirtSizeXL + amount;

  bool hasShirtSizeXL() => _shirtSizeXL != null;

  // "shirtSize_XXL" field.
  int? _shirtSizeXXL;
  int get shirtSizeXXL => _shirtSizeXXL ?? 0;
  set shirtSizeXXL(int? val) => _shirtSizeXXL = val;

  void incrementShirtSizeXXL(int amount) =>
      shirtSizeXXL = shirtSizeXXL + amount;

  bool hasShirtSizeXXL() => _shirtSizeXXL != null;

  // "shirtSize_3XL" field.
  int? _shirtSize3XL;
  int get shirtSize3XL => _shirtSize3XL ?? 0;
  set shirtSize3XL(int? val) => _shirtSize3XL = val;

  void incrementShirtSize3XL(int amount) =>
      shirtSize3XL = shirtSize3XL + amount;

  bool hasShirtSize3XL() => _shirtSize3XL != null;

  // "shirtSize_4XL" field.
  int? _shirtSize4XL;
  int get shirtSize4XL => _shirtSize4XL ?? 0;
  set shirtSize4XL(int? val) => _shirtSize4XL = val;

  void incrementShirtSize4XL(int amount) =>
      shirtSize4XL = shirtSize4XL + amount;

  bool hasShirtSize4XL() => _shirtSize4XL != null;

  // "hotel_accommodations_friday_saturday" field.
  int? _hotelAccommodationsFridaySaturday;
  int get hotelAccommodationsFridaySaturday =>
      _hotelAccommodationsFridaySaturday ?? 0;
  set hotelAccommodationsFridaySaturday(int? val) =>
      _hotelAccommodationsFridaySaturday = val;

  void incrementHotelAccommodationsFridaySaturday(int amount) =>
      hotelAccommodationsFridaySaturday =
          hotelAccommodationsFridaySaturday + amount;

  bool hasHotelAccommodationsFridaySaturday() =>
      _hotelAccommodationsFridaySaturday != null;

  // "hotel_accommodations_saturday_only" field.
  int? _hotelAccommodationsSaturdayOnly;
  int get hotelAccommodationsSaturdayOnly =>
      _hotelAccommodationsSaturdayOnly ?? 0;
  set hotelAccommodationsSaturdayOnly(int? val) =>
      _hotelAccommodationsSaturdayOnly = val;

  void incrementHotelAccommodationsSaturdayOnly(int amount) =>
      hotelAccommodationsSaturdayOnly =
          hotelAccommodationsSaturdayOnly + amount;

  bool hasHotelAccommodationsSaturdayOnly() =>
      _hotelAccommodationsSaturdayOnly != null;

  // "total_shirts" field.
  int? _totalShirts;
  int get totalShirts => _totalShirts ?? 0;
  set totalShirts(int? val) => _totalShirts = val;

  void incrementTotalShirts(int amount) => totalShirts = totalShirts + amount;

  bool hasTotalShirts() => _totalShirts != null;

  // "total_meals" field.
  int? _totalMeals;
  int get totalMeals => _totalMeals ?? 0;
  set totalMeals(int? val) => _totalMeals = val;

  void incrementTotalMeals(int amount) => totalMeals = totalMeals + amount;

  bool hasTotalMeals() => _totalMeals != null;

  static EventStatsStruct fromMap(Map<String, dynamic> data) =>
      EventStatsStruct(
        usersRegistered: castToType<int>(data['users_registered']),
        usersEligible: castToType<int>(data['users_eligible']),
        mealChicken: castToType<int>(data['meal_chicken']),
        mealFish: castToType<int>(data['meal_fish']),
        mealVegan: castToType<int>(data['meal_vegan']),
        shirtSizeS: castToType<int>(data['shirtSize_S']),
        shirtSizeM: castToType<int>(data['shirtSize_M']),
        shirtSizeL: castToType<int>(data['shirtSize_L']),
        shirtSizeXL: castToType<int>(data['shirtSize_XL']),
        shirtSizeXXL: castToType<int>(data['shirtSize_XXL']),
        shirtSize3XL: castToType<int>(data['shirtSize_3XL']),
        shirtSize4XL: castToType<int>(data['shirtSize_4XL']),
        hotelAccommodationsFridaySaturday:
            castToType<int>(data['hotel_accommodations_friday_saturday']),
        hotelAccommodationsSaturdayOnly:
            castToType<int>(data['hotel_accommodations_saturday_only']),
        totalShirts: castToType<int>(data['total_shirts']),
        totalMeals: castToType<int>(data['total_meals']),
      );

  static EventStatsStruct? maybeFromMap(dynamic data) => data is Map
      ? EventStatsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'users_registered': _usersRegistered,
        'users_eligible': _usersEligible,
        'meal_chicken': _mealChicken,
        'meal_fish': _mealFish,
        'meal_vegan': _mealVegan,
        'shirtSize_S': _shirtSizeS,
        'shirtSize_M': _shirtSizeM,
        'shirtSize_L': _shirtSizeL,
        'shirtSize_XL': _shirtSizeXL,
        'shirtSize_XXL': _shirtSizeXXL,
        'shirtSize_3XL': _shirtSize3XL,
        'shirtSize_4XL': _shirtSize4XL,
        'hotel_accommodations_friday_saturday':
            _hotelAccommodationsFridaySaturday,
        'hotel_accommodations_saturday_only': _hotelAccommodationsSaturdayOnly,
        'total_shirts': _totalShirts,
        'total_meals': _totalMeals,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'users_registered': serializeParam(
          _usersRegistered,
          ParamType.int,
        ),
        'users_eligible': serializeParam(
          _usersEligible,
          ParamType.int,
        ),
        'meal_chicken': serializeParam(
          _mealChicken,
          ParamType.int,
        ),
        'meal_fish': serializeParam(
          _mealFish,
          ParamType.int,
        ),
        'meal_vegan': serializeParam(
          _mealVegan,
          ParamType.int,
        ),
        'shirtSize_S': serializeParam(
          _shirtSizeS,
          ParamType.int,
        ),
        'shirtSize_M': serializeParam(
          _shirtSizeM,
          ParamType.int,
        ),
        'shirtSize_L': serializeParam(
          _shirtSizeL,
          ParamType.int,
        ),
        'shirtSize_XL': serializeParam(
          _shirtSizeXL,
          ParamType.int,
        ),
        'shirtSize_XXL': serializeParam(
          _shirtSizeXXL,
          ParamType.int,
        ),
        'shirtSize_3XL': serializeParam(
          _shirtSize3XL,
          ParamType.int,
        ),
        'shirtSize_4XL': serializeParam(
          _shirtSize4XL,
          ParamType.int,
        ),
        'hotel_accommodations_friday_saturday': serializeParam(
          _hotelAccommodationsFridaySaturday,
          ParamType.int,
        ),
        'hotel_accommodations_saturday_only': serializeParam(
          _hotelAccommodationsSaturdayOnly,
          ParamType.int,
        ),
        'total_shirts': serializeParam(
          _totalShirts,
          ParamType.int,
        ),
        'total_meals': serializeParam(
          _totalMeals,
          ParamType.int,
        ),
      }.withoutNulls;

  static EventStatsStruct fromSerializableMap(Map<String, dynamic> data) =>
      EventStatsStruct(
        usersRegistered: deserializeParam(
          data['users_registered'],
          ParamType.int,
          false,
        ),
        usersEligible: deserializeParam(
          data['users_eligible'],
          ParamType.int,
          false,
        ),
        mealChicken: deserializeParam(
          data['meal_chicken'],
          ParamType.int,
          false,
        ),
        mealFish: deserializeParam(
          data['meal_fish'],
          ParamType.int,
          false,
        ),
        mealVegan: deserializeParam(
          data['meal_vegan'],
          ParamType.int,
          false,
        ),
        shirtSizeS: deserializeParam(
          data['shirtSize_S'],
          ParamType.int,
          false,
        ),
        shirtSizeM: deserializeParam(
          data['shirtSize_M'],
          ParamType.int,
          false,
        ),
        shirtSizeL: deserializeParam(
          data['shirtSize_L'],
          ParamType.int,
          false,
        ),
        shirtSizeXL: deserializeParam(
          data['shirtSize_XL'],
          ParamType.int,
          false,
        ),
        shirtSizeXXL: deserializeParam(
          data['shirtSize_XXL'],
          ParamType.int,
          false,
        ),
        shirtSize3XL: deserializeParam(
          data['shirtSize_3XL'],
          ParamType.int,
          false,
        ),
        shirtSize4XL: deserializeParam(
          data['shirtSize_4XL'],
          ParamType.int,
          false,
        ),
        hotelAccommodationsFridaySaturday: deserializeParam(
          data['hotel_accommodations_friday_saturday'],
          ParamType.int,
          false,
        ),
        hotelAccommodationsSaturdayOnly: deserializeParam(
          data['hotel_accommodations_saturday_only'],
          ParamType.int,
          false,
        ),
        totalShirts: deserializeParam(
          data['total_shirts'],
          ParamType.int,
          false,
        ),
        totalMeals: deserializeParam(
          data['total_meals'],
          ParamType.int,
          false,
        ),
      );

  static EventStatsStruct fromAlgoliaData(Map<String, dynamic> data) =>
      EventStatsStruct(
        usersRegistered: convertAlgoliaParam(
          data['users_registered'],
          ParamType.int,
          false,
        ),
        usersEligible: convertAlgoliaParam(
          data['users_eligible'],
          ParamType.int,
          false,
        ),
        mealChicken: convertAlgoliaParam(
          data['meal_chicken'],
          ParamType.int,
          false,
        ),
        mealFish: convertAlgoliaParam(
          data['meal_fish'],
          ParamType.int,
          false,
        ),
        mealVegan: convertAlgoliaParam(
          data['meal_vegan'],
          ParamType.int,
          false,
        ),
        shirtSizeS: convertAlgoliaParam(
          data['shirtSize_S'],
          ParamType.int,
          false,
        ),
        shirtSizeM: convertAlgoliaParam(
          data['shirtSize_M'],
          ParamType.int,
          false,
        ),
        shirtSizeL: convertAlgoliaParam(
          data['shirtSize_L'],
          ParamType.int,
          false,
        ),
        shirtSizeXL: convertAlgoliaParam(
          data['shirtSize_XL'],
          ParamType.int,
          false,
        ),
        shirtSizeXXL: convertAlgoliaParam(
          data['shirtSize_XXL'],
          ParamType.int,
          false,
        ),
        shirtSize3XL: convertAlgoliaParam(
          data['shirtSize_3XL'],
          ParamType.int,
          false,
        ),
        shirtSize4XL: convertAlgoliaParam(
          data['shirtSize_4XL'],
          ParamType.int,
          false,
        ),
        hotelAccommodationsFridaySaturday: convertAlgoliaParam(
          data['hotel_accommodations_friday_saturday'],
          ParamType.int,
          false,
        ),
        hotelAccommodationsSaturdayOnly: convertAlgoliaParam(
          data['hotel_accommodations_saturday_only'],
          ParamType.int,
          false,
        ),
        totalShirts: convertAlgoliaParam(
          data['total_shirts'],
          ParamType.int,
          false,
        ),
        totalMeals: convertAlgoliaParam(
          data['total_meals'],
          ParamType.int,
          false,
        ),
        firestoreUtilData: FirestoreUtilData(
          clearUnsetFields: false,
          create: true,
        ),
      );

  @override
  String toString() => 'EventStatsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is EventStatsStruct &&
        usersRegistered == other.usersRegistered &&
        usersEligible == other.usersEligible &&
        mealChicken == other.mealChicken &&
        mealFish == other.mealFish &&
        mealVegan == other.mealVegan &&
        shirtSizeS == other.shirtSizeS &&
        shirtSizeM == other.shirtSizeM &&
        shirtSizeL == other.shirtSizeL &&
        shirtSizeXL == other.shirtSizeXL &&
        shirtSizeXXL == other.shirtSizeXXL &&
        shirtSize3XL == other.shirtSize3XL &&
        shirtSize4XL == other.shirtSize4XL &&
        hotelAccommodationsFridaySaturday ==
            other.hotelAccommodationsFridaySaturday &&
        hotelAccommodationsSaturdayOnly ==
            other.hotelAccommodationsSaturdayOnly &&
        totalShirts == other.totalShirts &&
        totalMeals == other.totalMeals;
  }

  @override
  int get hashCode => const ListEquality().hash([
        usersRegistered,
        usersEligible,
        mealChicken,
        mealFish,
        mealVegan,
        shirtSizeS,
        shirtSizeM,
        shirtSizeL,
        shirtSizeXL,
        shirtSizeXXL,
        shirtSize3XL,
        shirtSize4XL,
        hotelAccommodationsFridaySaturday,
        hotelAccommodationsSaturdayOnly,
        totalShirts,
        totalMeals
      ]);
}

EventStatsStruct createEventStatsStruct({
  int? usersRegistered,
  int? usersEligible,
  int? mealChicken,
  int? mealFish,
  int? mealVegan,
  int? shirtSizeS,
  int? shirtSizeM,
  int? shirtSizeL,
  int? shirtSizeXL,
  int? shirtSizeXXL,
  int? shirtSize3XL,
  int? shirtSize4XL,
  int? hotelAccommodationsFridaySaturday,
  int? hotelAccommodationsSaturdayOnly,
  int? totalShirts,
  int? totalMeals,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    EventStatsStruct(
      usersRegistered: usersRegistered,
      usersEligible: usersEligible,
      mealChicken: mealChicken,
      mealFish: mealFish,
      mealVegan: mealVegan,
      shirtSizeS: shirtSizeS,
      shirtSizeM: shirtSizeM,
      shirtSizeL: shirtSizeL,
      shirtSizeXL: shirtSizeXL,
      shirtSizeXXL: shirtSizeXXL,
      shirtSize3XL: shirtSize3XL,
      shirtSize4XL: shirtSize4XL,
      hotelAccommodationsFridaySaturday: hotelAccommodationsFridaySaturday,
      hotelAccommodationsSaturdayOnly: hotelAccommodationsSaturdayOnly,
      totalShirts: totalShirts,
      totalMeals: totalMeals,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

EventStatsStruct? updateEventStatsStruct(
  EventStatsStruct? eventStats, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    eventStats
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addEventStatsStructData(
  Map<String, dynamic> firestoreData,
  EventStatsStruct? eventStats,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (eventStats == null) {
    return;
  }
  if (eventStats.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && eventStats.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final eventStatsData = getEventStatsFirestoreData(eventStats, forFieldValue);
  final nestedData = eventStatsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = eventStats.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getEventStatsFirestoreData(
  EventStatsStruct? eventStats, [
  bool forFieldValue = false,
]) {
  if (eventStats == null) {
    return {};
  }
  final firestoreData = mapToFirestore(eventStats.toMap());

  // Add any Firestore field values
  eventStats.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getEventStatsListFirestoreData(
  List<EventStatsStruct>? eventStatss,
) =>
    eventStatss?.map((e) => getEventStatsFirestoreData(e, true)).toList() ?? [];
