import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'nightof_honor_model.dart';
export 'nightof_honor_model.dart';

class NightofHonorWidget extends StatefulWidget {
  const NightofHonorWidget({super.key});

  @override
  State<NightofHonorWidget> createState() => _NightofHonorWidgetState();
}

class _NightofHonorWidgetState extends State<NightofHonorWidget> {
  late NightofHonorModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NightofHonorModel());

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
          maxWidth: 550.0,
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
              Flexible(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              64.0, 0.0, 0.0, 0.0),
                          child: Text(
                            'Night of Honor',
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
                                'NIGHTOF_HONOR_COMP_close_ICN_ON_TAP');
                            logFirebaseEvent(
                                'IconButton_close_dialog_drawer_etc');
                            Navigator.pop(context);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(24.0),
                child: MarkdownBody(
                  data:
                      '''ABC\'s Night of Honor includes recognizing individuals who go above and beyond each and every day in exhibiting our Core Values! Summit Awards are the most prestigious honor recognized at ABC.\n\n**Nominate a deserving member of the ABC team [HERE](https://docs.google.com/forms/d/e/1FAIpQLSfLST6jLvSGicg_oL-BSRqqxRNmhTKFUiHo318LU9m4-IoPnA/viewform?usp=sf_link).**''',
                  selectable: false,
                  onTapLink: (_, url, __) => launchURL(url!),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
