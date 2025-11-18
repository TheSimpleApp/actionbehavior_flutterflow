import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'travel_reimbursements_model.dart';
export 'travel_reimbursements_model.dart';

class TravelReimbursementsWidget extends StatefulWidget {
  const TravelReimbursementsWidget({super.key});

  @override
  State<TravelReimbursementsWidget> createState() =>
      _TravelReimbursementsWidgetState();
}

class _TravelReimbursementsWidgetState
    extends State<TravelReimbursementsWidget> {
  late TravelReimbursementsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TravelReimbursementsModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(12.0),
      child: Container(
        constraints: BoxConstraints(
          maxWidth: 500.0,
        ),
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: FlutterFlowTheme.of(context).alternate,
            width: 1.0,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              64.0, 0.0, 0.0, 0.0),
                          child: Text(
                            'Travel Policies',
                            textAlign: TextAlign.center,
                            style: FlutterFlowTheme.of(context)
                                .headlineSmall
                                .override(
                                  fontFamily: 'Satoshi',
                                  letterSpacing: 0.0,
                                ),
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 16.0, 0.0),
                        child: FlutterFlowIconButton(
                          borderRadius: 20.0,
                          borderWidth: 1.0,
                          buttonSize: 48.0,
                          icon: Icon(
                            Icons.close,
                            color: FlutterFlowTheme.of(context).primaryText,
                            size: 24.0,
                          ),
                          onPressed: () async {
                            logFirebaseEvent(
                                'TRAVEL_REIMBURSEMENTS_close_ICN_ON_TAP');
                            logFirebaseEvent(
                                'IconButton_close_dialog_drawer_etc');
                            Navigator.pop(context);
                          },
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.all(24.0),
                    child: MarkdownBody(
                      data:
                          '''## Out of State\n\n**Flight:** FLIGHT AVAILABLE\n\n**Hotel:** HOTEL PROVIDED\n\n**Mileage:** N/A\n\n**Parking:** YES AT AIRPORT, IF CARPOOL\n\n**Rideshare:** YES, IF CARPOOL\n\n**Unique Cases:** REGIONAL DISCRETION\n\n---\n\n## 6 Hours or Less from DFW\n\n**Flight:** NO FLIGHT\n\n**Hotel:** HOTEL PROVIDED\n\n**Mileage:** YES, IF CARPOOL\n\n**Parking:** YES, IF CARPOOL\n\n**Rideshare:** YES, IF CARPOOL\n\n**Unique Cases:** REGIONAL DISCRETION\n\n---\n\n## More than 6 Hours from DFW\n\n**Flight:** FLIGHT AVAILABLE\n\n**Hotel:** HOTEL PROVIDED\n\n**Mileage:** YES, IF CARPOOL\n\n**Parking:** YES, IF CARPOOL\n\n**Rideshare:** YES, IF CARPOOL\n\n**Unique Cases:** REGIONAL DISCRETION''',
                      selectable: false,
                      onTapLink: (_, url, __) => launchURL(url!),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
