import '/components/day_itinerary_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'itinerary_widget.dart' show ItineraryWidget;
import 'package:flutter/material.dart';

class ItineraryModel extends FlutterFlowModel<ItineraryWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for DayItinerary component.
  late DayItineraryModel dayItineraryModel;

  @override
  void initState(BuildContext context) {
    dayItineraryModel = createModel(context, () => DayItineraryModel());
  }

  @override
  void dispose() {
    dayItineraryModel.dispose();
  }
}
