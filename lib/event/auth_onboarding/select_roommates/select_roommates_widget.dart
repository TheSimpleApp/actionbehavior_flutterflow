import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/empty_selected_list/empty_selected_list_widget.dart';
import '/components/switch_tile_roommate_pref_widget.dart';
import '/event/auth_onboarding/user_selection/user_selection_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:provider/provider.dart';
import 'select_roommates_model.dart';
export 'select_roommates_model.dart';

class SelectRoommatesWidget extends StatefulWidget {
  const SelectRoommatesWidget({
    super.key,
    bool? userUpdate,
    this.updatedCount,
  }) : this.userUpdate = userUpdate ?? false;

  final bool userUpdate;
  final int? updatedCount;

  static String routeName = 'selectRoommates';
  static String routePath = '/select';

  @override
  State<SelectRoommatesWidget> createState() => _SelectRoommatesWidgetState();
}

class _SelectRoommatesWidgetState extends State<SelectRoommatesWidget> {
  late SelectRoommatesModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  late StreamSubscription<bool> _keyboardVisibilitySubscription;
  bool _isKeyboardVisible = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SelectRoommatesModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'selectRoommates'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('SELECT_ROOMMATES_selectRoommates_ON_INIT');
      if (valueOrDefault(currentUserDocument?.empTitleGroup, '') == 'EXEC') {
        if (valueOrDefault<bool>(currentUserDocument?.onboardComplete, false) ==
            true) {
          logFirebaseEvent('selectRoommates_navigate_to');

          context.pushNamed(ConferenceLandingCopyWidget.routeName);
        } else {
          logFirebaseEvent('selectRoommates_navigate_to');

          context.pushNamed(OnboardCompleteWidget.routeName);
        }
      } else {
        logFirebaseEvent('selectRoommates_update_page_state');
        _model.roommateCount =
            (currentUserDocument?.newUserSelectionList.toList() ?? []).length;
        _model.roommateList =
            (currentUserDocument?.newUserSelectionList.toList() ?? [])
                .toList()
                .cast<DocumentReference>();
        _model.userSelections =
            (currentUserDocument?.newUserSelectionList.toList() ?? [])
                .toList()
                .cast<DocumentReference>();
        _model.generalRoommatePreferences =
            FFAppState().GeneralRoommatePreferences.toList().cast<String>();
        _model.newUserSelections =
            (currentUserDocument?.newUserSelectionList.toList() ?? [])
                .toList()
                .cast<DocumentReference>();
        safeSetState(() {});
      }
    });

    if (!isWeb) {
      _keyboardVisibilitySubscription =
          KeyboardVisibilityController().onChange.listen((bool visible) {
        safeSetState(() {
          _isKeyboardVisible = visible;
        });
      });
    }

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    if (!isWeb) {
      _keyboardVisibilitySubscription.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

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
                logFirebaseEvent('SELECT_ROOMMATES_arrow_back_rounded_ICN_');
                logFirebaseEvent('IconButton_navigate_back');
                context.pop();
              },
            ),
            title: Text(
              'Roommate Selection',
              style: FlutterFlowTheme.of(context).headlineMedium.override(
                    fontFamily: 'Satoshi',
                    color: Colors.white,
                    fontSize: 22.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            actions: [],
            centerTitle: false,
            elevation: 2.0,
          ),
          body: SafeArea(
            top: true,
            child: Align(
              alignment: AlignmentDirectional(0.0, 0.0),
              child: Container(
                width: double.infinity,
                constraints: BoxConstraints(
                  maxWidth: 1024.0,
                ),
                decoration: BoxDecoration(),
                child: Align(
                  alignment: AlignmentDirectional(0.0, -1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(24.0, 14.0, 24.0, 24.0),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 12.0, 0.0, 0.0),
                                child: Text(
                                  'General Preferences',
                                  style: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        fontFamily: 'Satoshi',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        fontSize: 16.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 4.0),
                                child: Text(
                                  'Select all that apply',
                                  textAlign: TextAlign.center,
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'Satoshi',
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        fontSize: 12.0,
                                        letterSpacing: 0.0,
                                      ),
                                ),
                              ),
                              wrapWithModel(
                                model: _model.maleBCBAModel,
                                updateCallback: () => safeSetState(() {}),
                                updateOnChange: true,
                                child: SwitchTileRoommatePrefWidget(
                                  title: 'Any Male BCBA',
                                ),
                              ),
                              wrapWithModel(
                                model: _model.maleCDModel,
                                updateCallback: () => safeSetState(() {}),
                                child: SwitchTileRoommatePrefWidget(
                                  title: 'Any Male CD',
                                ),
                              ),
                              wrapWithModel(
                                model: _model.femaleBCBAModel,
                                updateCallback: () => safeSetState(() {}),
                                child: SwitchTileRoommatePrefWidget(
                                  title: 'Any Female BCBA',
                                ),
                              ),
                              wrapWithModel(
                                model: _model.femaleCDModel1,
                                updateCallback: () => safeSetState(() {}),
                                child: SwitchTileRoommatePrefWidget(
                                  title: 'Any Female CD',
                                ),
                              ),
                              wrapWithModel(
                                model: _model.femaleCDModel2,
                                updateCallback: () => safeSetState(() {}),
                                child: SwitchTileRoommatePrefWidget(
                                  title: 'Any Female OM',
                                ),
                              ),
                              wrapWithModel(
                                model: _model.femaleCDModel3,
                                updateCallback: () => safeSetState(() {}),
                                child: SwitchTileRoommatePrefWidget(
                                  title: 'Any Male OM',
                                ),
                              ),
                              Align(
                                alignment: AlignmentDirectional(0.0, 0.0),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 12.0, 0.0, 0.0),
                                  child: Text(
                                    'and/or',
                                    style: FlutterFlowTheme.of(context)
                                        .headlineSmall
                                        .override(
                                          fontFamily: 'Satoshi',
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          fontSize: 20.0,
                                          letterSpacing: 0.0,
                                        ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 12.0, 0.0, 0.0),
                                child: Text(
                                  'Please select 3-7 preferred roommates.',
                                  style: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        fontFamily: 'Satoshi',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        fontSize: 16.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    8.0, 0.0, 0.0, 2.0),
                                child: Text(
                                  '• Accommodations will be secured solely for those individuals for which mutually indicate each other\'s names.',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'Satoshi',
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        fontSize: 12.0,
                                        letterSpacing: 0.0,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    8.0, 0.0, 0.0, 0.0),
                                child: Text(
                                  '• Roommate options will only populate for individuals within your title group to avoid any reporting structure conflicts.',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'Satoshi',
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        fontSize: 12.0,
                                        letterSpacing: 0.0,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 24.0, 0.0, 8.0),
                                child: FFButtonWidget(
                                  onPressed: () async {
                                    logFirebaseEvent(
                                        'SELECT_ROOMMATES_PREFERRED_ROOMMATE_BTN_');
                                    logFirebaseEvent('Button_bottom_sheet');
                                    await showModalBottomSheet(
                                      isScrollControlled: true,
                                      backgroundColor: Colors.transparent,
                                      isDismissible: false,
                                      enableDrag: false,
                                      useSafeArea: true,
                                      context: context,
                                      builder: (context) {
                                        return GestureDetector(
                                          onTap: () {
                                            FocusScope.of(context).unfocus();
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                          },
                                          child: Padding(
                                            padding: MediaQuery.viewInsetsOf(
                                                context),
                                            child: Container(
                                              height: MediaQuery.sizeOf(context)
                                                      .height *
                                                  1.0,
                                              child: UserSelectionWidget(),
                                            ),
                                          ),
                                        );
                                      },
                                    ).then((value) => safeSetState(() {}));
                                  },
                                  text: 'Preferred Roommate',
                                  icon: Icon(
                                    Icons.person_add_rounded,
                                    size: 20.0,
                                  ),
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
                                    elevation: 0.0,
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(24.0),
                                    hoverColor:
                                        FlutterFlowTheme.of(context).tertiary,
                                    hoverElevation: 2.0,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 8.0, 0.0, 0.0),
                                child: Text(
                                  'Current Selections',
                                  style: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        fontFamily: 'Satoshi',
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        fontSize: 16.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 12.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 2.0, 0.0),
                                      child: Icon(
                                        Icons.reorder,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        size: 16.0,
                                      ),
                                    ),
                                    Flexible(
                                      child: Text(
                                        'Long press and drag to rearrange the priority ranking.',
                                        textAlign: TextAlign.center,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'Satoshi',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              fontSize: 12.0,
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              StreamBuilder<List<NewUserSelectionsRecord>>(
                                stream: queryNewUserSelectionsRecord(
                                  queryBuilder: (newUserSelectionsRecord) =>
                                      newUserSelectionsRecord
                                          .where(
                                            'user',
                                            isEqualTo: currentUserReference,
                                          )
                                          .orderBy('user_ranked_selected'),
                                ),
                                builder: (context, snapshot) {
                                  // Customize what your widget looks like when it's loading.
                                  if (!snapshot.hasData) {
                                    return Center(
                                      child: SizedBox(
                                        width: 50.0,
                                        height: 50.0,
                                        child: CircularProgressIndicator(
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                                  List<NewUserSelectionsRecord>
                                      listViewNewUserSelectionsRecordList =
                                      snapshot.data!;
                                  if (listViewNewUserSelectionsRecordList
                                      .isEmpty) {
                                    return Center(
                                      child: EmptySelectedListWidget(),
                                    );
                                  }

                                  return ReorderableListView.builder(
                                    padding: EdgeInsets.zero,
                                    primary: false,
                                    proxyDecorator: (Widget child, int index,
                                            Animation<double> animation) =>
                                        Material(
                                            color: Colors.transparent,
                                            child: child),
                                    shrinkWrap: true,
                                    scrollDirection: Axis.vertical,
                                    itemCount:
                                        listViewNewUserSelectionsRecordList
                                            .length,
                                    itemBuilder: (context, listViewIndex) {
                                      final listViewNewUserSelectionsRecord =
                                          listViewNewUserSelectionsRecordList[
                                              listViewIndex];
                                      return Container(
                                        key: ValueKey("ListView_1hd0qt1t" +
                                            '_' +
                                            listViewIndex.toString()),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Flexible(
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 12.0),
                                                child: Material(
                                                  color: Colors.transparent,
                                                  elevation: 0.0,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  child: AnimatedContainer(
                                                    duration: Duration(
                                                        milliseconds: 100),
                                                    curve: Curves.easeInOut,
                                                    height: 60.0,
                                                    decoration: BoxDecoration(
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .primaryBackground,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                      border: Border.all(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .alternate,
                                                        width: 1.0,
                                                      ),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsets.all(8.0),
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            8.0,
                                                                            0.0),
                                                                child:
                                                                    Container(
                                                                  width: 40.0,
                                                                  height: 40.0,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .tertiary,
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            24.0),
                                                                  ),
                                                                  child: Align(
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                    child:
                                                                        Padding(
                                                                      padding:
                                                                          EdgeInsets.all(
                                                                              4.0),
                                                                      child:
                                                                          Text(
                                                                        listViewNewUserSelectionsRecord
                                                                            .userRankedSelected
                                                                            .toString(),
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              fontFamily: 'Satoshi',
                                                                              letterSpacing: 0.0,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Expanded(
                                                                child: Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Text(
                                                                      listViewNewUserSelectionsRecord
                                                                          .selectedName,
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            fontFamily:
                                                                                'Satoshi',
                                                                            letterSpacing:
                                                                                0.0,
                                                                          ),
                                                                    ),
                                                                    Text(
                                                                      listViewNewUserSelectionsRecord
                                                                          .selectedGroup,
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            fontFamily:
                                                                                'Satoshi',
                                                                            fontSize:
                                                                                12.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                          ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        0.0,
                                                                        valueOrDefault<
                                                                            double>(
                                                                          isWeb
                                                                              ? 40.0
                                                                              : 0.0,
                                                                          0.0,
                                                                        ),
                                                                        0.0),
                                                                child:
                                                                    FlutterFlowIconButton(
                                                                  borderColor:
                                                                      Colors
                                                                          .transparent,
                                                                  borderRadius:
                                                                      20.0,
                                                                  borderWidth:
                                                                      1.0,
                                                                  buttonSize:
                                                                      40.0,
                                                                  icon: Icon(
                                                                    Icons
                                                                        .delete_outline,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .error,
                                                                    size: 24.0,
                                                                  ),
                                                                  onPressed:
                                                                      () async {
                                                                    logFirebaseEvent(
                                                                        'SELECT_ROOMMATES_IconButtonWeb_ON_TAP');
                                                                    logFirebaseEvent(
                                                                        'IconButtonWeb_custom_action');
                                                                    await actions
                                                                        .deleteAndUpdateRanksNew(
                                                                      currentUserReference!,
                                                                      listViewNewUserSelectionsRecord,
                                                                    );
                                                                    logFirebaseEvent(
                                                                        'IconButtonWeb_haptic_feedback');
                                                                    HapticFeedback
                                                                        .mediumImpact();
                                                                    logFirebaseEvent(
                                                                        'IconButtonWeb_update_page_state');
                                                                    _model
                                                                        .roommateList = (currentUserDocument?.newUserSelectionList.toList() ??
                                                                            [])
                                                                        .toList()
                                                                        .cast<
                                                                            DocumentReference>();
                                                                    _model.userSelections = _model
                                                                        .roommateList
                                                                        .toList()
                                                                        .cast<
                                                                            DocumentReference>();
                                                                    _model.roommateCount = _model
                                                                        .roommateList
                                                                        .length;
                                                                    safeSetState(
                                                                        () {});
                                                                  },
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 4.0)),
                                        ),
                                      );
                                    },
                                    onReorder: (int reorderableOldIndex,
                                        int reorderableNewIndex) async {
                                      logFirebaseEvent(
                                          'SELECT_ROOMMATES_ListView_1hd0qt1t_ON_RE');
                                      logFirebaseEvent(
                                          'ListView_custom_action');
                                      await actions.reorderRoommatesNew(
                                        listViewNewUserSelectionsRecordList
                                            .toList(),
                                        reorderableOldIndex,
                                        reorderableNewIndex,
                                      );

                                      safeSetState(() {});
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
                          if (!(isWeb
                              ? MediaQuery.viewInsetsOf(context).bottom > 0
                              : _isKeyboardVisible))
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 24.0, 0.0, 24.0),
                              child: FFButtonWidget(
                                onPressed: () async {
                                  logFirebaseEvent(
                                      'SELECT_ROOMMATES_PAGE_SUBMIT_BTN_ON_TAP');
                                  if ((_model.roommateCount >= 3) ||
                                      ((currentUserDocument
                                                      ?.generalRoommatePrefs
                                                      .toList() ??
                                                  [])
                                              .length >=
                                          1) ||
                                      ((currentUserDocument
                                                      ?.newUserSelectionList
                                                      .toList() ??
                                                  [])
                                              .length >=
                                          3)) {
                                    if (valueOrDefault<bool>(
                                            currentUserDocument
                                                ?.onboardComplete,
                                            false) ==
                                        true) {
                                      logFirebaseEvent('Button_navigate_to');

                                      context.goNamed(Profile2Widget.routeName);

                                      if (widget.userUpdate == true) {
                                        logFirebaseEvent(
                                            'Button_show_snack_bar');
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Your changes have been saved',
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
                                      }
                                    } else {
                                      logFirebaseEvent('Button_navigate_to');

                                      context.goNamed(
                                        OnboardCompleteWidget.routeName,
                                        queryParameters: {
                                          'currentUserCount': serializeParam(
                                            _model.roommateCount,
                                            ParamType.int,
                                          ),
                                        }.withoutNulls,
                                        extra: <String, dynamic>{
                                          kTransitionInfoKey: TransitionInfo(
                                            hasTransition: true,
                                            transitionType:
                                                PageTransitionType.fade,
                                          ),
                                        },
                                      );
                                    }
                                  } else {
                                    logFirebaseEvent('Button_show_snack_bar');
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'At least 3 selections are required.',
                                          style: TextStyle(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                          ),
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                        backgroundColor:
                                            FlutterFlowTheme.of(context).error,
                                      ),
                                    );
                                    return;
                                  }
                                },
                                text: widget.userUpdate == true
                                    ? 'Update'
                                    : 'Submit',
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
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
