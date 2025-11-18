import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'rank_drop_down_model.dart';
export 'rank_drop_down_model.dart';

class RankDropDownWidget extends StatefulWidget {
  const RankDropDownWidget({
    super.key,
    this.parameter1,
    this.parameter2,
    this.selectedUser,
  });

  final int? parameter1;
  final List<int>? parameter2;
  final UserSelectionsRecord? selectedUser;

  @override
  State<RankDropDownWidget> createState() => _RankDropDownWidgetState();
}

class _RankDropDownWidgetState extends State<RankDropDownWidget> {
  late RankDropDownModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RankDropDownModel());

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
      padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 12.0),
      child: FlutterFlowDropDown<String>(
        controller: _model.dropDownValueController ??=
            FormFieldController<String>(
          _model.dropDownValue ??= widget.parameter1?.toString(),
        ),
        options: widget.parameter2!.map((e) => e.toString()).toList(),
        onChanged: (val) async {
          safeSetState(() => _model.dropDownValue = val);
          logFirebaseEvent('RANK_DROP_DOWN_DropDown_g6mujjhm_ON_FORM');
          logFirebaseEvent('DropDown_backend_call');

          await widget.selectedUser!.reference
              .update(createUserSelectionsRecordData(
            rank: functions.converStringToInteger(_model.dropDownValue!),
          ));
        },
        width: 90.0,
        height: 60.0,
        textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
              fontFamily: 'Satoshi',
              color: FlutterFlowTheme.of(context).secondaryText,
              letterSpacing: 0.0,
            ),
        hintText: 'Rank',
        icon: Icon(
          Icons.keyboard_arrow_down_rounded,
          color: FlutterFlowTheme.of(context).secondaryText,
          size: 24.0,
        ),
        fillColor: FlutterFlowTheme.of(context).primaryBackground,
        elevation: 0.0,
        borderColor: FlutterFlowTheme.of(context).secondaryText,
        borderWidth: 1.0,
        borderRadius: 8.0,
        margin: EdgeInsetsDirectional.fromSTEB(16.0, 4.0, 16.0, 4.0),
        hidesUnderline: true,
        isOverButton: true,
        isSearchable: false,
        isMultiSelect: false,
        labelText: '',
        labelTextStyle: FlutterFlowTheme.of(context).labelMedium.override(
              fontFamily: 'Satoshi',
              color: FlutterFlowTheme.of(context).primaryText,
              letterSpacing: 0.0,
            ),
      ),
    );
  }
}
