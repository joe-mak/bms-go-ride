import '/components/bike_inspect_normal/bike_inspect_normal_widget.dart';
import '/components/label/label_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'after_inspect_widget.dart' show AfterInspectWidget;
import 'package:flutter/material.dart';

class AfterInspectModel extends FlutterFlowModel<AfterInspectWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Label component.
  late LabelModel labelModel;
  // Model for Bike_Inspect_Normal component.
  late BikeInspectNormalModel bikeInspectNormalModel;

  @override
  void initState(BuildContext context) {
    labelModel = createModel(context, () => LabelModel());
    bikeInspectNormalModel =
        createModel(context, () => BikeInspectNormalModel());
  }

  @override
  void dispose() {
    labelModel.dispose();
    bikeInspectNormalModel.dispose();
  }
}
