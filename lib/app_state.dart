import 'package:flutter/material.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _FAQ = prefs
              .getStringList('ff_FAQ')
              ?.map((x) {
                try {
                  return FaqStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _FAQ;
    });
    _safeInit(() {
      _RegistrantCount = prefs.getInt('ff_RegistrantCount') ?? _RegistrantCount;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  List<String> _BCBA = ['BCBA', 'HQ'];
  List<String> get BCBA => _BCBA;
  set BCBA(List<String> value) {
    _BCBA = value;
  }

  void addToBCBA(String value) {
    BCBA.add(value);
  }

  void removeFromBCBA(String value) {
    BCBA.remove(value);
  }

  void removeAtIndexFromBCBA(int index) {
    BCBA.removeAt(index);
  }

  void updateBCBAAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    BCBA[index] = updateFn(_BCBA[index]);
  }

  void insertAtIndexInBCBA(int index, String value) {
    BCBA.insert(index, value);
  }

  List<String> _HQ = [
    'BCBA',
    'OM',
    'OM',
    'CD',
    'Rising Star',
    'RDO',
    'RCD',
    'HQ'
  ];
  List<String> get HQ => _HQ;
  set HQ(List<String> value) {
    _HQ = value;
  }

  void addToHQ(String value) {
    HQ.add(value);
  }

  void removeFromHQ(String value) {
    HQ.remove(value);
  }

  void removeAtIndexFromHQ(int index) {
    HQ.removeAt(index);
  }

  void updateHQAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    HQ[index] = updateFn(_HQ[index]);
  }

  void insertAtIndexInHQ(int index, String value) {
    HQ.insert(index, value);
  }

  List<String> _OM = ['OM', 'HQ', 'CD'];
  List<String> get OM => _OM;
  set OM(List<String> value) {
    _OM = value;
  }

  void addToOM(String value) {
    OM.add(value);
  }

  void removeFromOM(String value) {
    OM.remove(value);
  }

  void removeAtIndexFromOM(int index) {
    OM.removeAt(index);
  }

  void updateOMAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    OM[index] = updateFn(_OM[index]);
  }

  void insertAtIndexInOM(int index, String value) {
    OM.insert(index, value);
  }

  List<int> _dropdownNumbers = [1, 2, 3, 4, 5, 6, 7];
  List<int> get dropdownNumbers => _dropdownNumbers;
  set dropdownNumbers(List<int> value) {
    _dropdownNumbers = value;
  }

  void addToDropdownNumbers(int value) {
    dropdownNumbers.add(value);
  }

  void removeFromDropdownNumbers(int value) {
    dropdownNumbers.remove(value);
  }

  void removeAtIndexFromDropdownNumbers(int index) {
    dropdownNumbers.removeAt(index);
  }

  void updateDropdownNumbersAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    dropdownNumbers[index] = updateFn(_dropdownNumbers[index]);
  }

  void insertAtIndexInDropdownNumbers(int index, int value) {
    dropdownNumbers.insert(index, value);
  }

  List<String> _CD = ['CD', 'OM', 'HQ'];
  List<String> get CD => _CD;
  set CD(List<String> value) {
    _CD = value;
  }

  void addToCD(String value) {
    CD.add(value);
  }

  void removeFromCD(String value) {
    CD.remove(value);
  }

  void removeAtIndexFromCD(int index) {
    CD.removeAt(index);
  }

  void updateCDAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    CD[index] = updateFn(_CD[index]);
  }

  void insertAtIndexInCD(int index, String value) {
    CD.insert(index, value);
  }

  String _RisingStar = 'Rising Star';
  String get RisingStar => _RisingStar;
  set RisingStar(String value) {
    _RisingStar = value;
  }

  List<String> _RDO = ['RDO', 'RCD', 'HQ'];
  List<String> get RDO => _RDO;
  set RDO(List<String> value) {
    _RDO = value;
  }

  void addToRDO(String value) {
    RDO.add(value);
  }

  void removeFromRDO(String value) {
    RDO.remove(value);
  }

  void removeAtIndexFromRDO(int index) {
    RDO.removeAt(index);
  }

  void updateRDOAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    RDO[index] = updateFn(_RDO[index]);
  }

  void insertAtIndexInRDO(int index, String value) {
    RDO.insert(index, value);
  }

  List<String> _RCD = ['RDO', 'RCD', 'HQ'];
  List<String> get RCD => _RCD;
  set RCD(List<String> value) {
    _RCD = value;
  }

  void addToRCD(String value) {
    RCD.add(value);
  }

  void removeFromRCD(String value) {
    RCD.remove(value);
  }

  void removeAtIndexFromRCD(int index) {
    RCD.removeAt(index);
  }

  void updateRCDAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    RCD[index] = updateFn(_RCD[index]);
  }

  void insertAtIndexInRCD(int index, String value) {
    RCD.insert(index, value);
  }

  EventStatsStruct _eventStats =
      EventStatsStruct.fromSerializableMap(jsonDecode('{}'));
  EventStatsStruct get eventStats => _eventStats;
  set eventStats(EventStatsStruct value) {
    _eventStats = value;
  }

  void updateEventStatsStruct(Function(EventStatsStruct) updateFn) {
    updateFn(_eventStats);
  }

  List<StatStruct> _stats = [
    StatStruct.fromSerializableMap(
        jsonDecode('{\"name\":\"Users Registered\",\"value\":\"5\"}')),
    StatStruct.fromSerializableMap(
        jsonDecode('{\"name\":\"Fish\",\"value\":\"7\"}')),
    StatStruct.fromSerializableMap(
        jsonDecode('{\"name\":\"Chicken\",\"value\":\"6\"}'))
  ];
  List<StatStruct> get stats => _stats;
  set stats(List<StatStruct> value) {
    _stats = value;
  }

  void addToStats(StatStruct value) {
    stats.add(value);
  }

  void removeFromStats(StatStruct value) {
    stats.remove(value);
  }

  void removeAtIndexFromStats(int index) {
    stats.removeAt(index);
  }

  void updateStatsAtIndex(
    int index,
    StatStruct Function(StatStruct) updateFn,
  ) {
    stats[index] = updateFn(_stats[index]);
  }

  void insertAtIndexInStats(int index, StatStruct value) {
    stats.insert(index, value);
  }

  List<String> _TitleGroups = [
    'BCBA',
    'HQ',
    'OM',
    'CD',
    'Rising Star',
    'RDO',
    'RCD',
    'EXEC'
  ];
  List<String> get TitleGroups => _TitleGroups;
  set TitleGroups(List<String> value) {
    _TitleGroups = value;
  }

  void addToTitleGroups(String value) {
    TitleGroups.add(value);
  }

  void removeFromTitleGroups(String value) {
    TitleGroups.remove(value);
  }

  void removeAtIndexFromTitleGroups(int index) {
    TitleGroups.removeAt(index);
  }

  void updateTitleGroupsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    TitleGroups[index] = updateFn(_TitleGroups[index]);
  }

  void insertAtIndexInTitleGroups(int index, String value) {
    TitleGroups.insert(index, value);
  }

  List<String> _GeneralRoommatePreferences = [
    'Any Male BCBA',
    'Any Male CD',
    'Any Female BCBA',
    'Any Female CD'
  ];
  List<String> get GeneralRoommatePreferences => _GeneralRoommatePreferences;
  set GeneralRoommatePreferences(List<String> value) {
    _GeneralRoommatePreferences = value;
  }

  void addToGeneralRoommatePreferences(String value) {
    GeneralRoommatePreferences.add(value);
  }

  void removeFromGeneralRoommatePreferences(String value) {
    GeneralRoommatePreferences.remove(value);
  }

  void removeAtIndexFromGeneralRoommatePreferences(int index) {
    GeneralRoommatePreferences.removeAt(index);
  }

  void updateGeneralRoommatePreferencesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    GeneralRoommatePreferences[index] =
        updateFn(_GeneralRoommatePreferences[index]);
  }

  void insertAtIndexInGeneralRoommatePreferences(int index, String value) {
    GeneralRoommatePreferences.insert(index, value);
  }

  List<SpeakersStruct> _eventSpeakers = [
    SpeakersStruct.fromSerializableMap(jsonDecode(
        '{\"profile_picture\":\"https://picsum.photos/seed/571/600\",\"name\":\"Hello World\",\"title\":\"Hello World\"}'))
  ];
  List<SpeakersStruct> get eventSpeakers => _eventSpeakers;
  set eventSpeakers(List<SpeakersStruct> value) {
    _eventSpeakers = value;
  }

  void addToEventSpeakers(SpeakersStruct value) {
    eventSpeakers.add(value);
  }

  void removeFromEventSpeakers(SpeakersStruct value) {
    eventSpeakers.remove(value);
  }

  void removeAtIndexFromEventSpeakers(int index) {
    eventSpeakers.removeAt(index);
  }

  void updateEventSpeakersAtIndex(
    int index,
    SpeakersStruct Function(SpeakersStruct) updateFn,
  ) {
    eventSpeakers[index] = updateFn(_eventSpeakers[index]);
  }

  void insertAtIndexInEventSpeakers(int index, SpeakersStruct value) {
    eventSpeakers.insert(index, value);
  }

  List<FaqStruct> _FAQ = [];
  List<FaqStruct> get FAQ => _FAQ;
  set FAQ(List<FaqStruct> value) {
    _FAQ = value;
    prefs.setStringList('ff_FAQ', value.map((x) => x.serialize()).toList());
  }

  void addToFAQ(FaqStruct value) {
    FAQ.add(value);
    prefs.setStringList('ff_FAQ', _FAQ.map((x) => x.serialize()).toList());
  }

  void removeFromFAQ(FaqStruct value) {
    FAQ.remove(value);
    prefs.setStringList('ff_FAQ', _FAQ.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromFAQ(int index) {
    FAQ.removeAt(index);
    prefs.setStringList('ff_FAQ', _FAQ.map((x) => x.serialize()).toList());
  }

  void updateFAQAtIndex(
    int index,
    FaqStruct Function(FaqStruct) updateFn,
  ) {
    FAQ[index] = updateFn(_FAQ[index]);
    prefs.setStringList('ff_FAQ', _FAQ.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInFAQ(int index, FaqStruct value) {
    FAQ.insert(index, value);
    prefs.setStringList('ff_FAQ', _FAQ.map((x) => x.serialize()).toList());
  }

  int _RegistrantCount = 1468;
  int get RegistrantCount => _RegistrantCount;
  set RegistrantCount(int value) {
    _RegistrantCount = value;
    prefs.setInt('ff_RegistrantCount', value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
