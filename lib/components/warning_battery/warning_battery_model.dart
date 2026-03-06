import '/components/navigation/single_button/single_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'warning_battery_widget.dart' show WarningBatteryWidget;
import 'package:flutter/material.dart';

class WarningBatteryModel extends FlutterFlowModel<WarningBatteryWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Single_Button component.
  late SingleButtonModel singleButtonModel;

  @override
  void initState(BuildContext context) {
    singleButtonModel = createModel(context, () => SingleButtonModel());
  }

  @override
  void dispose() {
    singleButtonModel.dispose();
  }
}
