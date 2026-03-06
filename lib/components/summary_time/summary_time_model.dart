import '/assets/farsai/farsai_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'summary_time_widget.dart' show SummaryTimeWidget;
import 'package:flutter/material.dart';

class SummaryTimeModel extends FlutterFlowModel<SummaryTimeWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Farsai component.
  late FarsaiModel farsaiModel;

  @override
  void initState(BuildContext context) {
    farsaiModel = createModel(context, () => FarsaiModel());
  }

  @override
  void dispose() {
    farsaiModel.dispose();
  }
}
