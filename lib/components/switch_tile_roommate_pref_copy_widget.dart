import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'switch_tile_roommate_pref_copy_model.dart';
export 'switch_tile_roommate_pref_copy_model.dart';

class SwitchTileRoommatePrefCopyWidget extends StatefulWidget {
  const SwitchTileRoommatePrefCopyWidget({
    super.key,
    this.title,
  });

  final String? title;

  @override
  State<SwitchTileRoommatePrefCopyWidget> createState() =>
      _SwitchTileRoommatePrefCopyWidgetState();
}

class _SwitchTileRoommatePrefCopyWidgetState
    extends State<SwitchTileRoommatePrefCopyWidget> {
  late SwitchTileRoommatePrefCopyModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SwitchTileRoommatePrefCopyModel());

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
      padding: EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 4.0),
      child: Container(
        width: MediaQuery.sizeOf(context).width * 1.0,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(
            color: FlutterFlowTheme.of(context).secondaryText,
          ),
        ),
        child: AuthUserStreamWidget(
          builder: (context) => Material(
            color: Colors.transparent,
            child: SwitchListTile.adaptive(
              value: _model.switchListTileValue ??=
                  !(currentUserDocument?.generalRoommatePrefs.toList() ?? [])
                          .contains(widget.title)
                      ? false
                      : true,
              onChanged: (newValue) async {
                safeSetState(() => _model.switchListTileValue = newValue);
                if (newValue) {
                  logFirebaseEvent('SWITCH_TILE_ROOMMATE_PREF_COPY_SwitchLis');
                  logFirebaseEvent('SwitchListTile_backend_call');

                  await currentUserReference!.update({
                    ...mapToFirestore(
                      {
                        'generalRoommatePrefs':
                            FieldValue.arrayUnion([widget.title]),
                      },
                    ),
                  });
                } else {
                  logFirebaseEvent('SWITCH_TILE_ROOMMATE_PREF_COPY_SwitchLis');
                  logFirebaseEvent('SwitchListTile_backend_call');

                  await currentUserReference!.update({
                    ...mapToFirestore(
                      {
                        'generalRoommatePrefs':
                            FieldValue.arrayRemove([widget.title]),
                      },
                    ),
                  });
                }
              },
              title: Text(
                widget.title!,
                style: FlutterFlowTheme.of(context).labelLarge.override(
                      fontFamily: 'Satoshi',
                      color: FlutterFlowTheme.of(context).primaryText,
                      letterSpacing: 0.0,
                    ),
              ),
              tileColor: FlutterFlowTheme.of(context).primaryBackground,
              activeColor: FlutterFlowTheme.of(context).primary,
              activeTrackColor: FlutterFlowTheme.of(context).tertiary,
              dense: true,
              controlAffinity: ListTileControlAffinity.trailing,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(0.0),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
