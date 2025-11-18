import 'dart:async';

import '/backend/algolia/serialization_util.dart';
import '/backend/algolia/algolia_manager.dart';
import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "form_localToTexas" field.
  String? _formLocalToTexas;
  String get formLocalToTexas => _formLocalToTexas ?? '';
  bool hasFormLocalToTexas() => _formLocalToTexas != null;

  // "form_mealPreference" field.
  String? _formMealPreference;
  String get formMealPreference => _formMealPreference ?? '';
  bool hasFormMealPreference() => _formMealPreference != null;

  // "form_hotelAccommodations" field.
  String? _formHotelAccommodations;
  String get formHotelAccommodations => _formHotelAccommodations ?? '';
  bool hasFormHotelAccommodations() => _formHotelAccommodations != null;

  // "form_medicalAccommodations" field.
  String? _formMedicalAccommodations;
  String get formMedicalAccommodations => _formMedicalAccommodations ?? '';
  bool hasFormMedicalAccommodations() => _formMedicalAccommodations != null;

  // "roommate" field.
  DocumentReference? _roommate;
  DocumentReference? get roommate => _roommate;
  bool hasRoommate() => _roommate != null;

  // "last_active_time" field.
  DateTime? _lastActiveTime;
  DateTime? get lastActiveTime => _lastActiveTime;
  bool hasLastActiveTime() => _lastActiveTime != null;

  // "role" field.
  String? _role;
  String get role => _role ?? '';
  bool hasRole() => _role != null;

  // "authorized" field.
  bool? _authorized;
  bool get authorized => _authorized ?? false;
  bool hasAuthorized() => _authorized != null;

  // "relatedRef" field.
  DocumentReference? _relatedRef;
  DocumentReference? get relatedRef => _relatedRef;
  bool hasRelatedRef() => _relatedRef != null;

  // "shirtSize" field.
  String? _shirtSize;
  String get shirtSize => _shirtSize ?? '';
  bool hasShirtSize() => _shirtSize != null;

  // "isAllowed" field.
  bool? _isAllowed;
  bool get isAllowed => _isAllowed ?? false;
  bool hasIsAllowed() => _isAllowed != null;

  // "employeeID" field.
  String? _employeeID;
  String get employeeID => _employeeID ?? '';
  bool hasEmployeeID() => _employeeID != null;

  // "EmpCenter" field.
  String? _empCenter;
  String get empCenter => _empCenter ?? '';
  bool hasEmpCenter() => _empCenter != null;

  // "EmpId" field.
  String? _empId;
  String get empId => _empId ?? '';
  bool hasEmpId() => _empId != null;

  // "EmpRegion" field.
  String? _empRegion;
  String get empRegion => _empRegion ?? '';
  bool hasEmpRegion() => _empRegion != null;

  // "EmpTitleGroup" field.
  String? _empTitleGroup;
  String get empTitleGroup => _empTitleGroup ?? '';
  bool hasEmpTitleGroup() => _empTitleGroup != null;

  // "EmpStatus" field.
  String? _empStatus;
  String get empStatus => _empStatus ?? '';
  bool hasEmpStatus() => _empStatus != null;

  // "EmpTitle" field.
  String? _empTitle;
  String get empTitle => _empTitle ?? '';
  bool hasEmpTitle() => _empTitle != null;

  // "EmpFirstName" field.
  String? _empFirstName;
  String get empFirstName => _empFirstName ?? '';
  bool hasEmpFirstName() => _empFirstName != null;

  // "EmpLastName" field.
  String? _empLastName;
  String get empLastName => _empLastName ?? '';
  bool hasEmpLastName() => _empLastName != null;

  // "OnboardConfirmation" field.
  bool? _onboardConfirmation;
  bool get onboardConfirmation => _onboardConfirmation ?? false;
  bool hasOnboardConfirmation() => _onboardConfirmation != null;

  // "OnboardComplete" field.
  bool? _onboardComplete;
  bool get onboardComplete => _onboardComplete ?? false;
  bool hasOnboardComplete() => _onboardComplete != null;

  // "selectedRoommates" field.
  List<DocumentReference>? _selectedRoommates;
  List<DocumentReference> get selectedRoommates =>
      _selectedRoommates ?? const [];
  bool hasSelectedRoommates() => _selectedRoommates != null;

  // "MilkStorkProgram" field.
  String? _milkStorkProgram;
  String get milkStorkProgram => _milkStorkProgram ?? '';
  bool hasMilkStorkProgram() => _milkStorkProgram != null;

  // "MusicalProject" field.
  String? _musicalProject;
  String get musicalProject => _musicalProject ?? '';
  bool hasMusicalProject() => _musicalProject != null;

  // "onboard_date" field.
  DateTime? _onboardDate;
  DateTime? get onboardDate => _onboardDate;
  bool hasOnboardDate() => _onboardDate != null;

  // "admin" field.
  bool? _admin;
  bool get admin => _admin ?? false;
  bool hasAdmin() => _admin != null;

  // "last_updated" field.
  DateTime? _lastUpdated;
  DateTime? get lastUpdated => _lastUpdated;
  bool hasLastUpdated() => _lastUpdated != null;

  // "generalRoommatePrefs" field.
  List<String>? _generalRoommatePrefs;
  List<String> get generalRoommatePrefs => _generalRoommatePrefs ?? const [];
  bool hasGeneralRoommatePrefs() => _generalRoommatePrefs != null;

  // "IsDeleted" field.
  int? _isDeleted;
  int get isDeleted => _isDeleted ?? 0;
  bool hasIsDeleted() => _isDeleted != null;

  // "selection_matches" field.
  List<DocumentReference>? _selectionMatches;
  List<DocumentReference> get selectionMatches => _selectionMatches ?? const [];
  bool hasSelectionMatches() => _selectionMatches != null;

  // "needsRoommate" field.
  bool? _needsRoommate;
  bool get needsRoommate => _needsRoommate ?? false;
  bool hasNeedsRoommate() => _needsRoommate != null;

  // "newUserSelectionList" field.
  List<DocumentReference>? _newUserSelectionList;
  List<DocumentReference> get newUserSelectionList =>
      _newUserSelectionList ?? const [];
  bool hasNewUserSelectionList() => _newUserSelectionList != null;

  // "push_notifications" field.
  bool? _pushNotifications;
  bool get pushNotifications => _pushNotifications ?? false;
  bool hasPushNotifications() => _pushNotifications != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _formLocalToTexas = snapshotData['form_localToTexas'] as String?;
    _formMealPreference = snapshotData['form_mealPreference'] as String?;
    _formHotelAccommodations =
        snapshotData['form_hotelAccommodations'] as String?;
    _formMedicalAccommodations =
        snapshotData['form_medicalAccommodations'] as String?;
    _roommate = snapshotData['roommate'] as DocumentReference?;
    _lastActiveTime = snapshotData['last_active_time'] as DateTime?;
    _role = snapshotData['role'] as String?;
    _authorized = snapshotData['authorized'] as bool?;
    _relatedRef = snapshotData['relatedRef'] as DocumentReference?;
    _shirtSize = snapshotData['shirtSize'] as String?;
    _isAllowed = snapshotData['isAllowed'] as bool?;
    _employeeID = snapshotData['employeeID'] as String?;
    _empCenter = snapshotData['EmpCenter'] as String?;
    _empId = snapshotData['EmpId'] as String?;
    _empRegion = snapshotData['EmpRegion'] as String?;
    _empTitleGroup = snapshotData['EmpTitleGroup'] as String?;
    _empStatus = snapshotData['EmpStatus'] as String?;
    _empTitle = snapshotData['EmpTitle'] as String?;
    _empFirstName = snapshotData['EmpFirstName'] as String?;
    _empLastName = snapshotData['EmpLastName'] as String?;
    _onboardConfirmation = snapshotData['OnboardConfirmation'] as bool?;
    _onboardComplete = snapshotData['OnboardComplete'] as bool?;
    _selectedRoommates = getDataList(snapshotData['selectedRoommates']);
    _milkStorkProgram = snapshotData['MilkStorkProgram'] as String?;
    _musicalProject = snapshotData['MusicalProject'] as String?;
    _onboardDate = snapshotData['onboard_date'] as DateTime?;
    _admin = snapshotData['admin'] as bool?;
    _lastUpdated = snapshotData['last_updated'] as DateTime?;
    _generalRoommatePrefs = getDataList(snapshotData['generalRoommatePrefs']);
    _isDeleted = castToType<int>(snapshotData['IsDeleted']);
    _selectionMatches = getDataList(snapshotData['selection_matches']);
    _needsRoommate = snapshotData['needsRoommate'] as bool?;
    _newUserSelectionList = getDataList(snapshotData['newUserSelectionList']);
    _pushNotifications = snapshotData['push_notifications'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  static UsersRecord fromAlgolia(AlgoliaObjectSnapshot snapshot) =>
      UsersRecord.getDocumentFromData(
        {
          'email': snapshot.data['email'],
          'display_name': snapshot.data['display_name'],
          'photo_url': snapshot.data['photo_url'],
          'uid': snapshot.data['uid'],
          'created_time': convertAlgoliaParam(
            snapshot.data['created_time'],
            ParamType.DateTime,
            false,
          ),
          'phone_number': snapshot.data['phone_number'],
          'form_localToTexas': snapshot.data['form_localToTexas'],
          'form_mealPreference': snapshot.data['form_mealPreference'],
          'form_hotelAccommodations': snapshot.data['form_hotelAccommodations'],
          'form_medicalAccommodations':
              snapshot.data['form_medicalAccommodations'],
          'roommate': convertAlgoliaParam(
            snapshot.data['roommate'],
            ParamType.DocumentReference,
            false,
          ),
          'last_active_time': convertAlgoliaParam(
            snapshot.data['last_active_time'],
            ParamType.DateTime,
            false,
          ),
          'role': snapshot.data['role'],
          'authorized': snapshot.data['authorized'],
          'relatedRef': convertAlgoliaParam(
            snapshot.data['relatedRef'],
            ParamType.DocumentReference,
            false,
          ),
          'shirtSize': snapshot.data['shirtSize'],
          'isAllowed': snapshot.data['isAllowed'],
          'employeeID': snapshot.data['employeeID'],
          'EmpCenter': snapshot.data['EmpCenter'],
          'EmpId': snapshot.data['EmpId'],
          'EmpRegion': snapshot.data['EmpRegion'],
          'EmpTitleGroup': snapshot.data['EmpTitleGroup'],
          'EmpStatus': snapshot.data['EmpStatus'],
          'EmpTitle': snapshot.data['EmpTitle'],
          'EmpFirstName': snapshot.data['EmpFirstName'],
          'EmpLastName': snapshot.data['EmpLastName'],
          'OnboardConfirmation': snapshot.data['OnboardConfirmation'],
          'OnboardComplete': snapshot.data['OnboardComplete'],
          'selectedRoommates': safeGet(
            () => convertAlgoliaParam<DocumentReference>(
              snapshot.data['selectedRoommates'],
              ParamType.DocumentReference,
              true,
            ).toList(),
          ),
          'MilkStorkProgram': snapshot.data['MilkStorkProgram'],
          'MusicalProject': snapshot.data['MusicalProject'],
          'onboard_date': convertAlgoliaParam(
            snapshot.data['onboard_date'],
            ParamType.DateTime,
            false,
          ),
          'admin': snapshot.data['admin'],
          'last_updated': convertAlgoliaParam(
            snapshot.data['last_updated'],
            ParamType.DateTime,
            false,
          ),
          'generalRoommatePrefs': safeGet(
            () => snapshot.data['generalRoommatePrefs'].toList(),
          ),
          'IsDeleted': convertAlgoliaParam(
            snapshot.data['IsDeleted'],
            ParamType.int,
            false,
          ),
          'selection_matches': safeGet(
            () => convertAlgoliaParam<DocumentReference>(
              snapshot.data['selection_matches'],
              ParamType.DocumentReference,
              true,
            ).toList(),
          ),
          'needsRoommate': snapshot.data['needsRoommate'],
          'newUserSelectionList': safeGet(
            () => convertAlgoliaParam<DocumentReference>(
              snapshot.data['newUserSelectionList'],
              ParamType.DocumentReference,
              true,
            ).toList(),
          ),
          'push_notifications': snapshot.data['push_notifications'],
        },
        UsersRecord.collection.doc(snapshot.objectID),
      );

  static Future<List<UsersRecord>> search({
    String? term,
    FutureOr<LatLng>? location,
    int? maxResults,
    double? searchRadiusMeters,
    bool useCache = false,
  }) =>
      FFAlgoliaManager.instance
          .algoliaQuery(
            index: 'users',
            term: term,
            maxResults: maxResults,
            location: location,
            searchRadiusMeters: searchRadiusMeters,
            useCache: useCache,
          )
          .then((r) => r.map(fromAlgolia).toList());

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? formLocalToTexas,
  String? formMealPreference,
  String? formHotelAccommodations,
  String? formMedicalAccommodations,
  DocumentReference? roommate,
  DateTime? lastActiveTime,
  String? role,
  bool? authorized,
  DocumentReference? relatedRef,
  String? shirtSize,
  bool? isAllowed,
  String? employeeID,
  String? empCenter,
  String? empId,
  String? empRegion,
  String? empTitleGroup,
  String? empStatus,
  String? empTitle,
  String? empFirstName,
  String? empLastName,
  bool? onboardConfirmation,
  bool? onboardComplete,
  String? milkStorkProgram,
  String? musicalProject,
  DateTime? onboardDate,
  bool? admin,
  DateTime? lastUpdated,
  int? isDeleted,
  bool? needsRoommate,
  bool? pushNotifications,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'form_localToTexas': formLocalToTexas,
      'form_mealPreference': formMealPreference,
      'form_hotelAccommodations': formHotelAccommodations,
      'form_medicalAccommodations': formMedicalAccommodations,
      'roommate': roommate,
      'last_active_time': lastActiveTime,
      'role': role,
      'authorized': authorized,
      'relatedRef': relatedRef,
      'shirtSize': shirtSize,
      'isAllowed': isAllowed,
      'employeeID': employeeID,
      'EmpCenter': empCenter,
      'EmpId': empId,
      'EmpRegion': empRegion,
      'EmpTitleGroup': empTitleGroup,
      'EmpStatus': empStatus,
      'EmpTitle': empTitle,
      'EmpFirstName': empFirstName,
      'EmpLastName': empLastName,
      'OnboardConfirmation': onboardConfirmation,
      'OnboardComplete': onboardComplete,
      'MilkStorkProgram': milkStorkProgram,
      'MusicalProject': musicalProject,
      'onboard_date': onboardDate,
      'admin': admin,
      'last_updated': lastUpdated,
      'IsDeleted': isDeleted,
      'needsRoommate': needsRoommate,
      'push_notifications': pushNotifications,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.formLocalToTexas == e2?.formLocalToTexas &&
        e1?.formMealPreference == e2?.formMealPreference &&
        e1?.formHotelAccommodations == e2?.formHotelAccommodations &&
        e1?.formMedicalAccommodations == e2?.formMedicalAccommodations &&
        e1?.roommate == e2?.roommate &&
        e1?.lastActiveTime == e2?.lastActiveTime &&
        e1?.role == e2?.role &&
        e1?.authorized == e2?.authorized &&
        e1?.relatedRef == e2?.relatedRef &&
        e1?.shirtSize == e2?.shirtSize &&
        e1?.isAllowed == e2?.isAllowed &&
        e1?.employeeID == e2?.employeeID &&
        e1?.empCenter == e2?.empCenter &&
        e1?.empId == e2?.empId &&
        e1?.empRegion == e2?.empRegion &&
        e1?.empTitleGroup == e2?.empTitleGroup &&
        e1?.empStatus == e2?.empStatus &&
        e1?.empTitle == e2?.empTitle &&
        e1?.empFirstName == e2?.empFirstName &&
        e1?.empLastName == e2?.empLastName &&
        e1?.onboardConfirmation == e2?.onboardConfirmation &&
        e1?.onboardComplete == e2?.onboardComplete &&
        listEquality.equals(e1?.selectedRoommates, e2?.selectedRoommates) &&
        e1?.milkStorkProgram == e2?.milkStorkProgram &&
        e1?.musicalProject == e2?.musicalProject &&
        e1?.onboardDate == e2?.onboardDate &&
        e1?.admin == e2?.admin &&
        e1?.lastUpdated == e2?.lastUpdated &&
        listEquality.equals(
            e1?.generalRoommatePrefs, e2?.generalRoommatePrefs) &&
        e1?.isDeleted == e2?.isDeleted &&
        listEquality.equals(e1?.selectionMatches, e2?.selectionMatches) &&
        e1?.needsRoommate == e2?.needsRoommate &&
        listEquality.equals(
            e1?.newUserSelectionList, e2?.newUserSelectionList) &&
        e1?.pushNotifications == e2?.pushNotifications;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.formLocalToTexas,
        e?.formMealPreference,
        e?.formHotelAccommodations,
        e?.formMedicalAccommodations,
        e?.roommate,
        e?.lastActiveTime,
        e?.role,
        e?.authorized,
        e?.relatedRef,
        e?.shirtSize,
        e?.isAllowed,
        e?.employeeID,
        e?.empCenter,
        e?.empId,
        e?.empRegion,
        e?.empTitleGroup,
        e?.empStatus,
        e?.empTitle,
        e?.empFirstName,
        e?.empLastName,
        e?.onboardConfirmation,
        e?.onboardComplete,
        e?.selectedRoommates,
        e?.milkStorkProgram,
        e?.musicalProject,
        e?.onboardDate,
        e?.admin,
        e?.lastUpdated,
        e?.generalRoommatePrefs,
        e?.isDeleted,
        e?.selectionMatches,
        e?.needsRoommate,
        e?.newUserSelectionList,
        e?.pushNotifications
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
