import '/components/label/label_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'after_battery_widget.dart' show AfterBatteryWidget;
import 'package:flutter/material.dart';

class AfterBatteryModel extends FlutterFlowModel<AfterBatteryWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Label component.
  late LabelModel labelModel;
  // State field(s) for Slider widget.
  double? sliderValue;

  @override
  void initState(BuildContext context) {
    labelModel = createModel(context, () => LabelModel());
  }

  @override
  void dispose() {
    labelModel.dispose();
  }
}
