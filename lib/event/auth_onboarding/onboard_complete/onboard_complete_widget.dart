import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:rive/rive.dart' hide LinearGradient;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'onboard_complete_model.dart';
export 'onboard_complete_model.dart';

class OnboardCompleteWidget extends StatefulWidget {
  const OnboardCompleteWidget({
    super.key,
    this.currentUserCount,
  });

  final int? currentUserCount;

  static String routeName = 'OnboardComplete';
  static String routePath = '/onboardComplete';

  @override
  State<OnboardCompleteWidget> createState() => _OnboardCompleteWidgetState();
}

class _OnboardCompleteWidgetState extends State<OnboardCompleteWidget>
    with TickerProviderStateMixin {
  late OnboardCompleteModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OnboardCompleteModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'OnboardComplete'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('ONBOARD_COMPLETE_OnboardComplete_ON_INIT');
      logFirebaseEvent('OnboardComplete_update_page_state');
      _model.selectedCount = widget.currentUserCount;
      safeSetState(() {});
    });

    animationsMap.addAll({
      'textOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          VisibilityEffect(duration: 1.ms),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 2000.0.ms,
            duration: 400.0.ms,
            begin: Offset(0.0, 40.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 2000.0.ms,
            duration: 400.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'buttonOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          VisibilityEffect(duration: 2300.ms),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 2000.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
    });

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
          body: SafeArea(
            top: true,
            child: Align(
              alignment: AlignmentDirectional(0.0, 0.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 260.0,
                    height: 160.0,
                    child: RiveAnimation.asset(
                      'assets/rive_animations/checkmark_icon_(1).riv',
                      artboard: 'Artboard',
                      fit: BoxFit.cover,
                      controllers: _model.riveAnimationControllers,
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 12.0),
                    child: Text(
                      'Registration Complete',
                      style:
                          FlutterFlowTheme.of(context).headlineSmall.override(
                                fontFamily: 'Satoshi',
                                letterSpacing: 0.0,
                              ),
                    ).animateOnPageLoad(
                        animationsMap['textOnPageLoadAnimation']!),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                    child: FFButtonWidget(
                      onPressed: () async {
                        logFirebaseEvent(
                            'ONBOARD_COMPLETE_CONTINUE_BTN_ON_TAP');
                        if (valueOrDefault(
                                currentUserDocument?.empTitleGroup, '') ==
                            'EXEC') {
                          logFirebaseEvent('Button_backend_call');

                          await currentUserReference!
                              .update(createUsersRecordData(
                            onboardComplete: true,
                            onboardDate: getCurrentTimestamp,
                          ));
                          logFirebaseEvent('Button_update_app_state');
                          FFAppState().RegistrantCount =
                              FFAppState().RegistrantCount + 1;
                          safeSetState(() {});
                          logFirebaseEvent('Button_navigate_to');

                          context
                              .pushNamed(ConferenceLandingCopyWidget.routeName);

                          return;
                        } else {
                          if (valueOrDefault(
                                  currentUserDocument?.formHotelAccommodations,
                                  '') ==
                              'None') {
                            logFirebaseEvent('Button_backend_call');

                            await currentUserReference!
                                .update(createUsersRecordData(
                              onboardComplete: true,
                              onboardDate: getCurrentTimestamp,
                            ));
                            logFirebaseEvent('Button_update_app_state');
                            FFAppState().RegistrantCount =
                                FFAppState().RegistrantCount + 1;
                            safeSetState(() {});
                            logFirebaseEvent('Button_navigate_to');

                            context
                                .goNamed(ConferenceLandingCopyWidget.routeName);

                            return;
                          } else {
                            if ((widget.currentUserCount! >= 3) ||
                                ((currentUserDocument?.generalRoommatePrefs
                                                .toList() ??
                                            [])
                                        .length >
                                    0) ||
                                ((currentUserDocument?.newUserSelectionList
                                                .toList() ??
                                            [])
                                        .length >=
                                    3)) {
                              logFirebaseEvent('Button_backend_call');

                              await currentUserReference!
                                  .update(createUsersRecordData(
                                onboardComplete: true,
                                onboardDate: getCurrentTimestamp,
                              ));
                              logFirebaseEvent('Button_update_app_state');
                              FFAppState().RegistrantCount =
                                  FFAppState().RegistrantCount + 1;
                              safeSetState(() {});
                              logFirebaseEvent('Button_navigate_to');

                              context.goNamed(
                                  ConferenceLandingCopyWidget.routeName);

                              return;
                            } else {
                              logFirebaseEvent('Button_navigate_to');

                              context.goNamed(SelectRoommatesWidget.routeName);

                              logFirebaseEvent('Button_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'At least 3 roommate preferences required.',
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
                          }
                        }
                      },
                      text: 'Continue',
                      options: FFButtonOptions(
                        height: 40.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            24.0, 0.0, 24.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).secondary,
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
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ).animateOnPageLoad(
                        animationsMap['buttonOnPageLoadAnimation']!),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
