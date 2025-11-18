import '/components/day_itinerary_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'itinerary_model.dart';
export 'itinerary_model.dart';

class ItineraryWidget extends StatefulWidget {
  const ItineraryWidget({super.key});

  static String routeName = 'Itinerary';
  static String routePath = '/itinerary';

  @override
  State<ItineraryWidget> createState() => _ItineraryWidgetState();
}

class _ItineraryWidgetState extends State<ItineraryWidget> {
  late ItineraryModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ItineraryModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'Itinerary'});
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
        body: SafeArea(
          top: true,
          child: wrapWithModel(
            model: _model.dayItineraryModel,
            updateCallback: () => safeSetState(() {}),
            child: DayItineraryWidget(),
          ),
        ),
      ),
    );
  }
}
