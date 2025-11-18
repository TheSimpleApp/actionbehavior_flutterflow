import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'admin_action_matches_model.dart';
export 'admin_action_matches_model.dart';

class AdminActionMatchesWidget extends StatefulWidget {
  const AdminActionMatchesWidget({super.key});

  static String routeName = 'AdminAction-Matches';
  static String routePath = '/adminAction';

  @override
  State<AdminActionMatchesWidget> createState() =>
      _AdminActionMatchesWidgetState();
}

class _AdminActionMatchesWidgetState extends State<AdminActionMatchesWidget> {
  late AdminActionMatchesModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AdminActionMatchesModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'AdminAction-Matches'});
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: PopScope(
        canPop: false,
        child: Scaffold(
          key: scaffoldKey,
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          appBar: AppBar(
            backgroundColor: FlutterFlowTheme.of(context).primary,
            automaticallyImplyLeading: false,
            leading: FlutterFlowIconButton(
              borderColor: Colors.transparent,
              borderRadius: 30.0,
              borderWidth: 1.0,
              buttonSize: 60.0,
              icon: Icon(
                Icons.arrow_back_rounded,
                color: Colors.white,
                size: 30.0,
              ),
              onPressed: () async {
                logFirebaseEvent('ADMIN_ACTION_MATCHES_arrow_back_rounded_');
                logFirebaseEvent('IconButton_navigate_back');
                context.pop();
              },
            ),
            title: Text(
              'Matches',
              style: FlutterFlowTheme.of(context).headlineMedium.override(
                    fontFamily: 'Satoshi',
                    color: Colors.white,
                    fontSize: 22.0,
                    letterSpacing: 0.0,
                  ),
            ),
            actions: [],
            centerTitle: true,
            elevation: 2.0,
          ),
          body: SafeArea(
            top: true,
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 0.0),
                    child: FFButtonWidget(
                      onPressed: () async {
                        logFirebaseEvent(
                            'ADMIN_ACTION_MATCHES_FIND_MATCHES_BTN_ON');
                        logFirebaseEvent('Button_update_page_state');
                        _model.loopCount = 0;
                        safeSetState(() {});
                        logFirebaseEvent('Button_firestore_query');
                        _model.userselectionsMatchfind =
                            await queryUserSelectionsRecordOnce(
                          queryBuilder: (userSelectionsRecord) =>
                              userSelectionsRecord.whereNotIn(
                                  'match', ['Yes', 'No', 'Missing']),
                        );
                        while (_model.loopCount <
                            _model.userselectionsMatchfind!.length) {
                          logFirebaseEvent('Button_firestore_query');
                          _model.matchFound3 =
                              await queryUserSelectionsRecordOnce(
                            queryBuilder: (userSelectionsRecord) =>
                                userSelectionsRecord
                                    .where(
                                      'user',
                                      isEqualTo: _model.userselectionsMatchfind
                                          ?.elementAtOrNull(_model.loopCount)
                                          ?.selectedUserRef,
                                    )
                                    .where(
                                      'selectedUserRef',
                                      isEqualTo: _model.userselectionsMatchfind
                                          ?.elementAtOrNull(_model.loopCount)
                                          ?.user,
                                    ),
                            singleRecord: true,
                          ).then((s) => s.firstOrNull);
                          if (_model.matchFound3 != null) {
                            logFirebaseEvent('Button_backend_call');

                            await _model.matchFound3!.reference
                                .update(createUserSelectionsRecordData(
                              match: 'Yes',
                            ));
                            logFirebaseEvent('Button_backend_call');
                            _model.userone = await UsersRecord.getDocumentOnce(
                                _model.userselectionsMatchfind!
                                    .elementAtOrNull(_model.loopCount)!
                                    .user!);
                            logFirebaseEvent('Button_backend_call');
                            _model.usertwo = await UsersRecord.getDocumentOnce(
                                _model.matchFound3!.user!);
                            logFirebaseEvent('Button_backend_call');

                            var selectionMatchesRecordReference =
                                SelectionMatchesRecord.collection.doc();
                            await selectionMatchesRecordReference
                                .set(createSelectionMatchesRecordData(
                              user1Ref: _model.userone?.reference,
                              user1Name: _model.userone?.displayName,
                              user1Ranked2: _model.userselectionsMatchfind
                                  ?.elementAtOrNull(_model.loopCount)
                                  ?.rank,
                              user2Ref: _model.usertwo?.reference,
                              user2Name: _model.usertwo?.displayName,
                              user2Ranked1: _model.matchFound3?.rank,
                              user1TotalChoices:
                                  _model.userone?.selectedRoommates.length,
                              user2TotalChoices:
                                  _model.usertwo?.selectedRoommates.length,
                            ));
                            _model.createdMatchDoc =
                                SelectionMatchesRecord.getDocumentFromData(
                                    createSelectionMatchesRecordData(
                                      user1Ref: _model.userone?.reference,
                                      user1Name: _model.userone?.displayName,
                                      user1Ranked2: _model
                                          .userselectionsMatchfind
                                          ?.elementAtOrNull(_model.loopCount)
                                          ?.rank,
                                      user2Ref: _model.usertwo?.reference,
                                      user2Name: _model.usertwo?.displayName,
                                      user2Ranked1: _model.matchFound3?.rank,
                                      user1TotalChoices: _model
                                          .userone?.selectedRoommates.length,
                                      user2TotalChoices: _model
                                          .usertwo?.selectedRoommates.length,
                                    ),
                                    selectionMatchesRecordReference);
                            logFirebaseEvent('Button_show_snack_bar');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  '${_model.userone?.displayName}matched with ${_model.usertwo?.displayName} ${_model.createdMatchDoc?.matchScore.toString()}',
                                  style: TextStyle(
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                  ),
                                ),
                                duration: Duration(milliseconds: 1000),
                                backgroundColor:
                                    FlutterFlowTheme.of(context).primary,
                              ),
                            );
                          } else {
                            logFirebaseEvent('Button_backend_call');

                            await _model.userselectionsMatchfind!
                                .elementAtOrNull(_model.loopCount)!
                                .reference
                                .update(createUserSelectionsRecordData(
                                  match: 'No',
                                ));
                          }

                          logFirebaseEvent('Button_update_page_state');
                          _model.loopCount = _model.loopCount + 1;
                        }
                        logFirebaseEvent('Button_show_snack_bar');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Completed',
                              style: TextStyle(
                                color: FlutterFlowTheme.of(context).primaryText,
                              ),
                            ),
                            duration: Duration(milliseconds: 4000),
                            backgroundColor:
                                FlutterFlowTheme.of(context).primary,
                          ),
                        );

                        safeSetState(() {});
                      },
                      text: 'Find Matches',
                      options: FFButtonOptions(
                        width: double.infinity,
                        height: 40.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            24.0, 0.0, 24.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).primary,
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  fontFamily: 'Satoshi',
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                ),
                        elevation: 3.0,
                        borderSide: BorderSide(
                          color: Colors.transparent,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(24.0),
                      ),
                    ),
                  ),
                  if (currentUserEmail == 'david.dotson@actionbehavior.com')
                    Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        FFButtonWidget(
                          onPressed: () async {
                            logFirebaseEvent(
                                'ADMIN_ACTION_MATCHES_UPDATE_USERS_BTN_ON');
                            logFirebaseEvent('Button_firestore_query');
                            _model.userSelections2 =
                                await queryUserSelectionsRecordOnce();
                            logFirebaseEvent('Button_firestore_query');
                            _model.users2 = await queryUsersRecordOnce();
                            logFirebaseEvent('Button_update_page_state');
                            _model.loopCount = 0;
                            _model.users =
                                _model.users2!.toList().cast<UsersRecord>();
                            _model.userSelections = _model.userSelections2!
                                .toList()
                                .cast<UserSelectionsRecord>();
                            while (_model.loopCount <
                                _model.userSelections.length) {
                              logFirebaseEvent('Button_firestore_query');
                              _model.foundUser = await queryUsersRecordOnce(
                                queryBuilder: (usersRecord) =>
                                    usersRecord.where(
                                  'relatedRef',
                                  isEqualTo: _model.userSelections
                                      .elementAtOrNull(_model.loopCount)
                                      ?.selected,
                                ),
                                singleRecord: true,
                              ).then((s) => s.firstOrNull);
                              if (_model.foundUser != null) {
                                logFirebaseEvent('Button_show_snack_bar');
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'User Found',
                                      style: TextStyle(
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                      ),
                                    ),
                                    duration: Duration(milliseconds: 4000),
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .primaryBackground,
                                  ),
                                );
                                logFirebaseEvent('Button_backend_call');

                                await _model.userSelections
                                    .elementAtOrNull(_model.loopCount)!
                                    .reference
                                    .update(createUserSelectionsRecordData(
                                      selectedUserRef:
                                          _model.foundUser?.reference,
                                    ));
                              } else {
                                logFirebaseEvent('Button_backend_call');

                                await _model.userSelections
                                    .elementAtOrNull(_model.loopCount)!
                                    .reference
                                    .update(createUserSelectionsRecordData(
                                      tag: 'User Not Found',
                                    ));
                              }

                              logFirebaseEvent('Button_update_page_state');
                              _model.loopCount = _model.loopCount + 1;
                            }
                            logFirebaseEvent('Button_show_snack_bar');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Completed - Loop ended at ${_model.loopCount.toString()}',
                                  style: TextStyle(
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                  ),
                                ),
                                duration: Duration(milliseconds: 2000),
                                backgroundColor:
                                    FlutterFlowTheme.of(context).primary,
                              ),
                            );

                            safeSetState(() {});
                          },
                          text: 'Update Users',
                          options: FFButtonOptions(
                            width: double.infinity,
                            height: 40.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                24.0, 0.0, 24.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).primary,
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  fontFamily: 'Satoshi',
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                ),
                            elevation: 3.0,
                            borderSide: BorderSide(
                              color: Colors.transparent,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(24.0),
                          ),
                        ),
                        FFButtonWidget(
                          onPressed: () async {
                            logFirebaseEvent(
                                'ADMIN_ACTION_MATCHES_UPDATE_INDEX_BTN_ON');
                            logFirebaseEvent('Button_update_page_state');
                            _model.loopCount = 0;
                            logFirebaseEvent('Button_firestore_query');
                            _model.rankUsers = await queryUsersRecordOnce();
                            while (
                                _model.loopCount < _model.rankUsers!.length) {
                              logFirebaseEvent('Button_update_page_state');
                              _model.loopCount = _model.loopCount + 1;
                            }
                            logFirebaseEvent('Button_show_snack_bar');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Completed - Loop ended at ${_model.loopCount.toString()}',
                                  style: TextStyle(
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                  ),
                                ),
                                duration: Duration(milliseconds: 2000),
                                backgroundColor:
                                    FlutterFlowTheme.of(context).primary,
                              ),
                            );

                            safeSetState(() {});
                          },
                          text: 'Update Index',
                          options: FFButtonOptions(
                            width: double.infinity,
                            height: 40.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                24.0, 0.0, 24.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).primary,
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  fontFamily: 'Satoshi',
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                ),
                            elevation: 3.0,
                            borderSide: BorderSide(
                              color: Colors.transparent,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(24.0),
                          ),
                        ),
                        FFButtonWidget(
                          onPressed: () async {
                            logFirebaseEvent(
                                'ADMIN_ACTION_MATCHES_DeleteOld_ON_TAP');
                            logFirebaseEvent('DeleteOld_update_page_state');
                            _model.loopCount = 0;
                            safeSetState(() {});
                            logFirebaseEvent('DeleteOld_firestore_query');
                            _model.oldRegistrations =
                                await queryUserSelectionsRecordOnce(
                              queryBuilder: (userSelectionsRecord) =>
                                  userSelectionsRecord.where(
                                'tag',
                                isEqualTo: 'User Not Found',
                              ),
                            );
                            while (_model.loopCount <
                                _model.oldRegistrations!.length) {
                              logFirebaseEvent('DeleteOld_backend_call');
                              await _model.oldRegistrations!
                                  .elementAtOrNull(_model.loopCount)!
                                  .reference
                                  .delete();
                              logFirebaseEvent('DeleteOld_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '${_model.oldRegistrations?.elementAtOrNull(_model.loopCount)?.reference.id} Deleted',
                                    style: TextStyle(
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                    ),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                  backgroundColor:
                                      FlutterFlowTheme.of(context).secondary,
                                ),
                              );
                              logFirebaseEvent('DeleteOld_update_page_state');
                              _model.loopCount = _model.loopCount + 1;
                            }
                            logFirebaseEvent('DeleteOld_show_snack_bar');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Completed - Loop ended at ${_model.loopCount.toString()}',
                                  style: TextStyle(
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                  ),
                                ),
                                duration: Duration(milliseconds: 2000),
                                backgroundColor:
                                    FlutterFlowTheme.of(context).primary,
                              ),
                            );

                            safeSetState(() {});
                          },
                          text: 'Delete Old',
                          options: FFButtonOptions(
                            width: double.infinity,
                            height: 40.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                24.0, 0.0, 24.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).primary,
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  fontFamily: 'Satoshi',
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                ),
                            elevation: 3.0,
                            borderSide: BorderSide(
                              color: Colors.transparent,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(24.0),
                          ),
                        ),
                        FFButtonWidget(
                          onPressed: () async {
                            logFirebaseEvent(
                                'ADMIN_ACTION_MATCHES_DeleteOld_ON_TAP');
                            logFirebaseEvent('DeleteOld_update_page_state');
                            _model.loopCount = 0;
                            safeSetState(() {});
                            logFirebaseEvent('DeleteOld_firestore_query');
                            _model.selectionList =
                                await querySelectionMatchesRecordOnce();
                            while (_model.loopCount <
                                _model.selectionList!.length) {
                              logFirebaseEvent('DeleteOld_backend_call');

                              await _model.selectionList!
                                  .elementAtOrNull(_model.loopCount)!
                                  .reference
                                  .update(createSelectionMatchesRecordData(
                                    matchScore: (_model.selectionList!
                                                .elementAtOrNull(
                                                    _model.loopCount)!
                                                .user1Ranked2 *
                                            _model.selectionList!
                                                .elementAtOrNull(
                                                    _model.loopCount)!
                                                .user1TotalChoices) *
                                        (_model.selectionList!
                                                .elementAtOrNull(
                                                    _model.loopCount)!
                                                .user2Ranked1 *
                                            _model.selectionList!
                                                .elementAtOrNull(
                                                    _model.loopCount)!
                                                .user2TotalChoices),
                                  ));
                              logFirebaseEvent('DeleteOld_update_page_state');
                              _model.loopCount = _model.loopCount + 1;
                              safeSetState(() {});
                            }
                            logFirebaseEvent('DeleteOld_show_snack_bar');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Complete',
                                  style: TextStyle(
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                  ),
                                ),
                                duration: Duration(milliseconds: 4000),
                                backgroundColor:
                                    FlutterFlowTheme.of(context).primary,
                              ),
                            );

                            safeSetState(() {});
                          },
                          text: 'Update Mstch Scores',
                          options: FFButtonOptions(
                            width: double.infinity,
                            height: 40.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                24.0, 0.0, 24.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).primary,
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  fontFamily: 'Satoshi',
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                ),
                            elevation: 3.0,
                            borderSide: BorderSide(
                              color: Colors.transparent,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(24.0),
                          ),
                        ),
                      ].divide(SizedBox(height: 8.0)),
                    ),
                  Text(
                    _model.loopCount.toString(),
                    style: FlutterFlowTheme.of(context).headlineSmall.override(
                          fontFamily: 'Satoshi',
                          letterSpacing: 0.0,
                        ),
                  ),
                ].divide(SizedBox(height: 24.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
