import '/flutter_flow/flutter_flow_rive_controller.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'onboard_complete_widget.dart' show OnboardCompleteWidget;
import 'package:flutter/material.dart';

class OnboardCompleteModel extends FlutterFlowModel<OnboardCompleteWidget> {
  ///  Local state fields for this page.

  int? selectedCount;

  ///  State fields for stateful widgets in this page.

  // State field(s) for RiveAnimation widget.
  final riveAnimationAnimationsList = [
    'show',
  ];
  List<FlutterFlowRiveController> riveAnimationControllers = [];

  @override
  void initState(BuildContext context) {
    riveAnimationAnimationsList.forEach((name) {
      riveAnimationControllers.add(FlutterFlowRiveController(
        name,
      ));
    });
  }

  @override
  void dispose() {}
}
