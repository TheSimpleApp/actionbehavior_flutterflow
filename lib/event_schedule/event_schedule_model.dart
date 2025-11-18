import '/components/event_schedule_bottom_sheet_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'event_schedule_widget.dart' show EventScheduleWidget;
import 'package:flutter/material.dart';

class EventScheduleModel extends FlutterFlowModel<EventScheduleWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for EventScheduleBottomSheet component.
  late EventScheduleBottomSheetModel eventScheduleBottomSheetModel;

  @override
  void initState(BuildContext context) {
    eventScheduleBottomSheetModel =
        createModel(context, () => EventScheduleBottomSheetModel());
  }

  @override
  void dispose() {
    eventScheduleBottomSheetModel.dispose();
  }
}
