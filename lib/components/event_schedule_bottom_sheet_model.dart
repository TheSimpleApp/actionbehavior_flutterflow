import '/flutter_flow/flutter_flow_util.dart';
import 'event_schedule_bottom_sheet_widget.dart'
    show EventScheduleBottomSheetWidget;
import 'package:flutter/material.dart';

class EventScheduleBottomSheetModel
    extends FlutterFlowModel<EventScheduleBottomSheetWidget> {
  ///  Local state fields for this component.

  bool hideCheckIhn = true;

  String sep27StartEndTitle = '2:00pm - 9:30pm';

  String sep28StartEndTitle = '7:00am - 11:30pm';

  bool showTeamActionCheers = false;

  bool showNightOfHonor = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();
  }
}
