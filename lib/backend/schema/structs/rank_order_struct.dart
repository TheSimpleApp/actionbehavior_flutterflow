// ignore_for_file: unnecessary_getters_setters
import '/backend/algolia/serialization_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class RankOrderStruct extends FFFirebaseStruct {
  RankOrderStruct({
    DocumentReference? selectionRef,
    int? rank,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _selectionRef = selectionRef,
        _rank = rank,
        super(firestoreUtilData);

  // "selectionRef" field.
  DocumentReference? _selectionRef;
  DocumentReference? get selectionRef => _selectionRef;
  set selectionRef(DocumentReference? val) => _selectionRef = val;

  bool hasSelectionRef() => _selectionRef != null;

  // "rank" field.
  int? _rank;
  int get rank => _rank ?? 0;
  set rank(int? val) => _rank = val;

  void incrementRank(int amount) => rank = rank + amount;

  bool hasRank() => _rank != null;

  static RankOrderStruct fromMap(Map<String, dynamic> data) => RankOrderStruct(
        selectionRef: data['selectionRef'] as DocumentReference?,
        rank: castToType<int>(data['rank']),
      );

  static RankOrderStruct? maybeFromMap(dynamic data) => data is Map
      ? RankOrderStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'selectionRef': _selectionRef,
        'rank': _rank,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'selectionRef': serializeParam(
          _selectionRef,
          ParamType.DocumentReference,
        ),
        'rank': serializeParam(
          _rank,
          ParamType.int,
        ),
      }.withoutNulls;

  static RankOrderStruct fromSerializableMap(Map<String, dynamic> data) =>
      RankOrderStruct(
        selectionRef: deserializeParam(
          data['selectionRef'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['userSelections'],
        ),
        rank: deserializeParam(
          data['rank'],
          ParamType.int,
          false,
        ),
      );

  static RankOrderStruct fromAlgoliaData(Map<String, dynamic> data) =>
      RankOrderStruct(
        selectionRef: convertAlgoliaParam(
          data['selectionRef'],
          ParamType.DocumentReference,
          false,
        ),
        rank: convertAlgoliaParam(
          data['rank'],
          ParamType.int,
          false,
        ),
        firestoreUtilData: FirestoreUtilData(
          clearUnsetFields: false,
          create: true,
        ),
      );

  @override
  String toString() => 'RankOrderStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is RankOrderStruct &&
        selectionRef == other.selectionRef &&
        rank == other.rank;
  }

  @override
  int get hashCode => const ListEquality().hash([selectionRef, rank]);
}

RankOrderStruct createRankOrderStruct({
  DocumentReference? selectionRef,
  int? rank,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    RankOrderStruct(
      selectionRef: selectionRef,
      rank: rank,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

RankOrderStruct? updateRankOrderStruct(
  RankOrderStruct? rankOrder, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    rankOrder
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addRankOrderStructData(
  Map<String, dynamic> firestoreData,
  RankOrderStruct? rankOrder,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (rankOrder == null) {
    return;
  }
  if (rankOrder.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && rankOrder.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final rankOrderData = getRankOrderFirestoreData(rankOrder, forFieldValue);
  final nestedData = rankOrderData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = rankOrder.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getRankOrderFirestoreData(
  RankOrderStruct? rankOrder, [
  bool forFieldValue = false,
]) {
  if (rankOrder == null) {
    return {};
  }
  final firestoreData = mapToFirestore(rankOrder.toMap());

  // Add any Firestore field values
  rankOrder.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getRankOrderListFirestoreData(
  List<RankOrderStruct>? rankOrders,
) =>
    rankOrders?.map((e) => getRankOrderFirestoreData(e, true)).toList() ?? [];
