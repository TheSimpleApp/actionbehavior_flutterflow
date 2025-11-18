import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'empty_notification_list_model.dart';
export 'empty_notification_list_model.dart';

class EmptyNotificationListWidget extends StatefulWidget {
  const EmptyNotificationListWidget({super.key});

  @override
  State<EmptyNotificationListWidget> createState() =>
      _EmptyNotificationListWidgetState();
}

class _EmptyNotificationListWidgetState
    extends State<EmptyNotificationListWidget> {
  late EmptyNotificationListModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EmptyNotificationListModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Icon(
          Icons.notifications_none,
          color: FlutterFlowTheme.of(context).secondaryText,
          size: 72.0,
        ),
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
          child: Text(
            'No Recent Announcements',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  fontFamily: 'Satoshi',
                  letterSpacing: 0.0,
                ),
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 0.0),
          child: Text(
            'Please check back later.',
            style: FlutterFlowTheme.of(context).labelMedium.override(
                  fontFamily: 'Satoshi',
                  letterSpacing: 0.0,
                ),
          ),
        ),
      ],
    );
  }
}
