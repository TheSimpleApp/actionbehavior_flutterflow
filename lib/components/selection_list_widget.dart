import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'selection_list_model.dart';
export 'selection_list_model.dart';

class SelectionListWidget extends StatefulWidget {
  const SelectionListWidget({
    super.key,
    this.userDoc,
  });

  final UsersRecord? userDoc;

  @override
  State<SelectionListWidget> createState() => _SelectionListWidgetState();
}

class _SelectionListWidgetState extends State<SelectionListWidget> {
  late SelectionListModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SelectionListModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).primaryBackground,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(4.0, 0.0, 0.0, 0.0),
                    child: Text(
                      'Select Option',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Satoshi',
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(4.0, 6.0, 12.0, 12.0),
                child: Builder(
                  builder: (context) {
                    final titleGroups = FFAppState().TitleGroups.toList();

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children:
                          List.generate(titleGroups.length, (titleGroupsIndex) {
                        final titleGroupsItem = titleGroups[titleGroupsIndex];
                        return Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'SELECTION_LIST_COMP_Text_fv5fy1qn_ON_TAP');
                                logFirebaseEvent('Text_backend_call');

                                await widget.userDoc!.reference
                                    .update(createUsersRecordData(
                                  empTitleGroup: titleGroupsItem,
                                ));
                                logFirebaseEvent(
                                    'Text_close_dialog_drawer_etc');
                                Navigator.pop(context);
                              },
                              child: Text(
                                titleGroupsItem,
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'Satoshi',
                                      letterSpacing: 0.0,
                                    ),
                              ),
                            ),
                          ],
                        );
                      }).divide(SizedBox(height: 4.0)),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
