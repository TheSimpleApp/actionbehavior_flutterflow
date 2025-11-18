import '/backend/backend.dart';
import '/components/users_list_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'users_overview_widget.dart' show UsersOverviewWidget;
import 'package:flutter/material.dart';

class UsersOverviewModel extends FlutterFlowModel<UsersOverviewWidget> {
  ///  Local state fields for this page.

  List<String> labelsList = ['Friday Only', 'Friday & Saturday', 'None'];
  void addToLabelsList(String item) => labelsList.add(item);
  void removeFromLabelsList(String item) => labelsList.remove(item);
  void removeAtIndexFromLabelsList(int index) => labelsList.removeAt(index);
  void insertAtIndexInLabelsList(int index, String item) =>
      labelsList.insert(index, item);
  void updateLabelsListAtIndex(int index, Function(String) updateFn) =>
      labelsList[index] = updateFn(labelsList[index]);

  ///  State fields for stateful widgets in this page.

  // Model for usersList component.
  late UsersListModel usersListModel;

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
  void initState(BuildContext context) {
    usersListModel = createModel(context, () => UsersListModel());
  }

  @override
  void dispose() {
    usersListModel.dispose();

    /// Dispose query cache managers for this widget.

    clearUsersDataCache();
  }
}
