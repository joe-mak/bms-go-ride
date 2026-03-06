import '/assets/farsai/farsai_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'after_instruction_widget.dart' show AfterInstructionWidget;
import 'package:flutter/material.dart';

class AfterInstructionModel extends FlutterFlowModel<AfterInstructionWidget> {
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
