import '/components/event_schedule_bottom_sheet_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'event_schedule_model.dart';
export 'event_schedule_model.dart';

class EventScheduleWidget extends StatefulWidget {
  const EventScheduleWidget({super.key});

  static String routeName = 'EventSchedule';
  static String routePath = '/eventSchedule';

  @override
  State<EventScheduleWidget> createState() => _EventScheduleWidgetState();
}

class _EventScheduleWidgetState extends State<EventScheduleWidget> {
  late EventScheduleModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EventScheduleModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'EventSchedule'});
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
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: wrapWithModel(
          model: _model.eventScheduleBottomSheetModel,
          updateCallback: () => safeSetState(() {}),
          child: EventScheduleBottomSheetWidget(),
        ),
      ),
    );
  }
}
