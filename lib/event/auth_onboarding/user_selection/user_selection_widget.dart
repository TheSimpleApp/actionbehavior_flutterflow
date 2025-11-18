import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/empty_listsimple/empty_listsimple_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:sticky_headers/sticky_headers.dart';
import 'package:collection/collection.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:text_search/text_search.dart';
import 'user_selection_model.dart';
export 'user_selection_model.dart';

class UserSelectionWidget extends StatefulWidget {
  const UserSelectionWidget({super.key});

  @override
  State<UserSelectionWidget> createState() => _UserSelectionWidgetState();
}

class _UserSelectionWidgetState extends State<UserSelectionWidget> {
  late UserSelectionModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => UserSelectionModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('USER_SELECTION_UserSelection_ON_INIT_STA');
      if (valueOrDefault(currentUserDocument?.empTitleGroup, '') == 'BCBA') {
        logFirebaseEvent('UserSelection_update_component_state');
        _model.userPermissions = FFAppState().BCBA.toList().cast<String>();
      } else if (valueOrDefault(currentUserDocument?.empTitleGroup, '') ==
          'OM') {
        logFirebaseEvent('UserSelection_update_component_state');
        _model.userPermissions = FFAppState().OM.toList().cast<String>();
      } else if (valueOrDefault(currentUserDocument?.empTitleGroup, '') ==
          'HQ') {
        logFirebaseEvent('UserSelection_update_component_state');
        _model.userPermissions = FFAppState().HQ.toList().cast<String>();
      } else if (valueOrDefault(currentUserDocument?.empTitleGroup, '') ==
          'CD') {
        logFirebaseEvent('UserSelection_update_component_state');
        _model.userPermissions = FFAppState().CD.toList().cast<String>();
      } else if (valueOrDefault(currentUserDocument?.empTitleGroup, '') ==
          'RCD') {
        logFirebaseEvent('UserSelection_update_component_state');
        _model.userPermissions = FFAppState().RCD.toList().cast<String>();
      } else if (valueOrDefault(currentUserDocument?.empTitleGroup, '') ==
          'RDO') {
        logFirebaseEvent('UserSelection_update_component_state');
        _model.userPermissions = FFAppState().RDO.toList().cast<String>();
      } else if (valueOrDefault(currentUserDocument?.empTitleGroup, '') ==
          'Rising Star') {
        logFirebaseEvent('UserSelection_update_component_state');
        _model.addToUserPermissions('Rising Star');
      }

      if (_model.userPermissions.isNotEmpty) {
        logFirebaseEvent('UserSelection_firestore_query');
        _model.eligibleSearches = await queryUsersRecordOnce(
          queryBuilder: (usersRecord) => usersRecord
              .whereIn('EmpTitleGroup', _model.userPermissions)
              .where(
                'EmpTitleGroup',
                isNotEqualTo: 'EXEC',
              ),
        );
      } else {
        logFirebaseEvent('UserSelection_wait__delay');
        await Future.delayed(
          Duration(
            milliseconds: 2000,
          ),
        );
      }
    });

    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Material(
      color: Colors.transparent,
      elevation: 0.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(0.0),
          bottomRight: Radius.circular(0.0),
          topLeft: Radius.circular(24.0),
          topRight: Radius.circular(24.0),
        ),
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(0.0),
            bottomRight: Radius.circular(0.0),
            topLeft: Radius.circular(24.0),
            topRight: Radius.circular(24.0),
          ),
          border: Border.all(
            color: FlutterFlowTheme.of(context).primaryBackground,
            width: 0.0,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              StickyHeader(
                overlapHeaders: false,
                header: Material(
                  color: Colors.transparent,
                  elevation: 1.0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(0.0),
                      bottomRight: Radius.circular(0.0),
                      topLeft: Radius.circular(24.0),
                      topRight: Radius.circular(24.0),
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).primary,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(0.0),
                        bottomRight: Radius.circular(0.0),
                        topLeft: Radius.circular(24.0),
                        topRight: Radius.circular(24.0),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              12.0, 12.0, 12.0, 24.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  'Search',
                                  textAlign: TextAlign.center,
                                  style: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .override(
                                        fontFamily: 'Satoshi',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryBackground,
                                        letterSpacing: 0.0,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 12.0, 0.0),
                                child: FlutterFlowIconButton(
                                  borderColor:
                                      FlutterFlowTheme.of(context).alternate,
                                  borderRadius: 20.0,
                                  borderWidth: 1.0,
                                  buttonSize: 40.0,
                                  fillColor:
                                      FlutterFlowTheme.of(context).alternate,
                                  icon: Icon(
                                    Icons.close,
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    size: 24.0,
                                  ),
                                  onPressed: () async {
                                    logFirebaseEvent(
                                        'USER_SELECTION_COMP_close_ICN_ON_TAP');
                                    logFirebaseEvent('IconButton_bottom_sheet');
                                    Navigator.pop(context);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 8.0, 16.0, 12.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 16.0),
                                  child: Container(
                                    width: 200.0,
                                    child: TextFormField(
                                      controller: _model.textController,
                                      focusNode: _model.textFieldFocusNode,
                                      onChanged: (_) => EasyDebounce.debounce(
                                        '_model.textController',
                                        Duration(milliseconds: 1000),
                                        () async {
                                          logFirebaseEvent(
                                              'USER_SELECTION_TextField_0dp1vgih_ON_TEX');
                                          logFirebaseEvent(
                                              'TextField_simple_search');
                                          safeSetState(() {
                                            _model.simpleSearchResults =
                                                TextSearch(
                                              _model.eligibleSearches!
                                                  .map(
                                                    (record) => TextSearchItem
                                                        .fromTerms(record, [
                                                      record.displayName
                                                    ]),
                                                  )
                                                  .toList(),
                                            )
                                                    .search(_model
                                                        .textController.text)
                                                    .map((r) => r.object)
                                                    .take(25)
                                                    .toList();
                                            ;
                                          });
                                        },
                                      ),
                                      autofocus: true,
                                      textCapitalization:
                                          TextCapitalization.none,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .override(
                                              fontFamily: 'Satoshi',
                                              letterSpacing: 0.0,
                                            ),
                                        hintText: 'Search',
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .alternate,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(24.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(24.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .alternate,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(24.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .alternate,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(24.0),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .primaryBackground,
                                        prefixIcon: Icon(
                                          Icons.search_sharp,
                                        ),
                                        suffixIcon: _model
                                                .textController!.text.isNotEmpty
                                            ? InkWell(
                                                onTap: () async {
                                                  _model.textController
                                                      ?.clear();
                                                  logFirebaseEvent(
                                                      'USER_SELECTION_TextField_0dp1vgih_ON_TEX');
                                                  logFirebaseEvent(
                                                      'TextField_simple_search');
                                                  safeSetState(() {
                                                    _model.simpleSearchResults =
                                                        TextSearch(
                                                      _model.eligibleSearches!
                                                          .map(
                                                            (record) =>
                                                                TextSearchItem
                                                                    .fromTerms(
                                                                        record,
                                                                        [
                                                                  record
                                                                      .displayName
                                                                ]),
                                                          )
                                                          .toList(),
                                                    )
                                                            .search(_model
                                                                .textController
                                                                .text)
                                                            .map(
                                                                (r) => r.object)
                                                            .take(25)
                                                            .toList();
                                                    ;
                                                  });
                                                  safeSetState(() {});
                                                },
                                                child: Icon(
                                                  Icons.clear,
                                                  color: Color(0xFF757575),
                                                  size: 22.0,
                                                ),
                                              )
                                            : null,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .override(
                                            fontFamily: 'Satoshi',
                                            letterSpacing: 0.0,
                                          ),
                                      keyboardType: TextInputType.name,
                                      validator: _model.textControllerValidator
                                          .asValidator(context),
                                      inputFormatters: [
                                        if (!isAndroid && !isiOS)
                                          TextInputFormatter.withFunction(
                                              (oldValue, newValue) {
                                            return TextEditingValue(
                                              selection: newValue.selection,
                                              text: newValue.text
                                                  .toCapitalization(
                                                      TextCapitalization.none),
                                            );
                                          }),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (_model.simpleSearchResults.isNotEmpty)
                                Text(
                                  'Please select',
                                  style: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .override(
                                        fontFamily: 'Satoshi',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 24.0),
                      child: AuthUserStreamWidget(
                        builder: (context) => Builder(
                          builder: (context) {
                            final searchItems = _model.simpleSearchResults
                                .where((e) =>
                                    e.empId !=
                                    valueOrDefault(
                                        currentUserDocument?.empId, ''))
                                .toList()
                                .sortedList(
                                    keyOf: (e) => e.displayName, desc: false)
                                .toList();
                            if (searchItems.isEmpty) {
                              return Center(
                                child: EmptyListsimpleWidget(),
                              );
                            }

                            return ListView.builder(
                              padding: EdgeInsets.zero,
                              primary: false,
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              itemCount: searchItems.length,
                              itemBuilder: (context, searchItemsIndex) {
                                final searchItemsItem =
                                    searchItems[searchItemsIndex];
                                return Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 12.0, 16.0, 0.0),
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'USER_SELECTION_Container_yvhlcjmh_ON_TAP');
                                      var _shouldSetState = false;
                                      logFirebaseEvent(
                                          'Container_firestore_query');
                                      _model.existingDoc =
                                          await queryNewUserSelectionsRecordOnce(
                                        queryBuilder:
                                            (newUserSelectionsRecord) =>
                                                newUserSelectionsRecord
                                                    .where(
                                                      'user',
                                                      isEqualTo:
                                                          currentUserReference,
                                                    )
                                                    .where(
                                                      'selected',
                                                      isEqualTo: searchItemsItem
                                                          .reference,
                                                    ),
                                        singleRecord: true,
                                      ).then((s) => s.firstOrNull);
                                      _shouldSetState = true;
                                      if (_model.existingDoc != null) {
                                        logFirebaseEvent(
                                            'Container_bottom_sheet');
                                        Navigator.pop(context);
                                        logFirebaseEvent(
                                            'Container_show_snack_bar');
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Duplicate selection detected',
                                              style: TextStyle(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                              ),
                                            ),
                                            duration:
                                                Duration(milliseconds: 4000),
                                            backgroundColor:
                                                FlutterFlowTheme.of(context)
                                                    .error,
                                          ),
                                        );
                                        if (_shouldSetState)
                                          safeSetState(() {});
                                        return;
                                      } else {
                                        logFirebaseEvent(
                                            'Container_backend_call');

                                        var newUserSelectionsRecordReference =
                                            NewUserSelectionsRecord.collection
                                                .doc();
                                        await newUserSelectionsRecordReference
                                            .set({
                                          ...createNewUserSelectionsRecordData(
                                            user: currentUserReference,
                                            selected: searchItemsItem.reference,
                                            userName: currentUserDisplayName,
                                            userEmail: currentUserEmail,
                                            userGroup: valueOrDefault(
                                                currentUserDocument
                                                    ?.empTitleGroup,
                                                ''),
                                            userEmpId: valueOrDefault(
                                                currentUserDocument?.empId, ''),
                                            selectedName:
                                                searchItemsItem.displayName,
                                            selectedEmail:
                                                searchItemsItem.email,
                                            selectedEmpId:
                                                searchItemsItem.empId,
                                            selectedGroup:
                                                searchItemsItem.empTitleGroup,
                                            userRankedSelected: ((currentUserDocument
                                                                ?.newUserSelectionList
                                                                .toList() ??
                                                            [])
                                                        .isNotEmpty
                                                    ? (currentUserDocument
                                                                ?.newUserSelectionList
                                                                .toList() ??
                                                            [])
                                                        .length
                                                    : 0) +
                                                1,
                                          ),
                                          ...mapToFirestore(
                                            {
                                              'created':
                                                  FieldValue.serverTimestamp(),
                                            },
                                          ),
                                        });
                                        _model.selectedUser =
                                            NewUserSelectionsRecord
                                                .getDocumentFromData({
                                          ...createNewUserSelectionsRecordData(
                                            user: currentUserReference,
                                            selected: searchItemsItem.reference,
                                            userName: currentUserDisplayName,
                                            userEmail: currentUserEmail,
                                            userGroup: valueOrDefault(
                                                currentUserDocument
                                                    ?.empTitleGroup,
                                                ''),
                                            userEmpId: valueOrDefault(
                                                currentUserDocument?.empId, ''),
                                            selectedName:
                                                searchItemsItem.displayName,
                                            selectedEmail:
                                                searchItemsItem.email,
                                            selectedEmpId:
                                                searchItemsItem.empId,
                                            selectedGroup:
                                                searchItemsItem.empTitleGroup,
                                            userRankedSelected: ((currentUserDocument
                                                                ?.newUserSelectionList
                                                                .toList() ??
                                                            [])
                                                        .isNotEmpty
                                                    ? (currentUserDocument
                                                                ?.newUserSelectionList
                                                                .toList() ??
                                                            [])
                                                        .length
                                                    : 0) +
                                                1,
                                          ),
                                          ...mapToFirestore(
                                            {
                                              'created': DateTime.now(),
                                            },
                                          ),
                                        }, newUserSelectionsRecordReference);
                                        _shouldSetState = true;
                                        logFirebaseEvent(
                                            'Container_backend_call');

                                        await currentUserReference!.update({
                                          ...createUsersRecordData(
                                            lastUpdated: getCurrentTimestamp,
                                          ),
                                          ...mapToFirestore(
                                            {
                                              'newUserSelectionList':
                                                  FieldValue.arrayUnion([
                                                _model.selectedUser?.reference
                                              ]),
                                            },
                                          ),
                                        });
                                        logFirebaseEvent(
                                            'Container_bottom_sheet');
                                        Navigator.pop(context);
                                      }

                                      logFirebaseEvent(
                                          'Container_show_snack_bar');
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'User successfully added',
                                            style: TextStyle(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                            ),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondary,
                                        ),
                                      );
                                      if (_shouldSetState) safeSetState(() {});
                                    },
                                    child: Material(
                                      color: Colors.transparent,
                                      elevation: 2.0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                      child: Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .primaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 12.0, 8.0, 12.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            60.0),
                                                    child: Image.network(
                                                      searchItemsItem.photoUrl,
                                                      height: 69.0,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        searchItemsItem
                                                            .displayName,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .override(
                                                                  fontFamily:
                                                                      'Satoshi',
                                                                  letterSpacing:
                                                                      0.0,
                                                                ),
                                                      ),
                                                      Text(
                                                        searchItemsItem
                                                            .empCenter,
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyLarge
                                                            .override(
                                                              fontFamily:
                                                                  'Satoshi',
                                                              fontSize: 14.0,
                                                              letterSpacing:
                                                                  0.0,
                                                            ),
                                                      ),
                                                    ],
                                                  ),
                                                ].divide(SizedBox(width: 20.0)),
                                              ),
                                              Icon(
                                                Icons.chevron_right_outlined,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                size: 24.0,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
