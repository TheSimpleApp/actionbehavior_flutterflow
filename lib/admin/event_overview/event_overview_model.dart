import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'event_overview_widget.dart' show EventOverviewWidget;
import 'package:flutter/material.dart';

class EventOverviewModel extends FlutterFlowModel<EventOverviewWidget> {
  ///  Local state fields for this page.

  List<String> labelsList = ['Friday Only', 'Friday & Saturday', 'None'];
  void addToLabelsList(String item) => labelsList.add(item);
  void removeFromLabelsList(String item) => labelsList.remove(item);
  void removeAtIndexFromLabelsList(int index) => labelsList.removeAt(index);
  void insertAtIndexInLabelsList(int index, String item) =>
      labelsList.insert(index, item);
  void updateLabelsListAtIndex(int index, Function(String) updateFn) =>
      labelsList[index] = updateFn(labelsList[index]);

  /// Query cache managers for this widget.

  final _usersDataManager = FutureRequestManager<List<UsersRecord>>();
  Future<List<UsersRecord>> usersData({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<List<UsersRecord>> Function() requestFn,
  }) =>
      _usersDataManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearUsersDataCache() => _usersDataManager.clear();
  void clearUsersDataCacheKey(String? uniqueKey) =>
      _usersDataManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearUsersDataCache();
  }
}
