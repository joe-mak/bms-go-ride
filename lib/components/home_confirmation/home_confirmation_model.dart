import '/components/navigation/double_button/double_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'home_confirmation_widget.dart' show HomeConfirmationWidget;
import 'package:flutter/material.dart';

class HomeConfirmationModel extends FlutterFlowModel<HomeConfirmationWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Double_Button component.
  late DoubleButtonModel doubleButtonModel;

  @override
  void initState(BuildContext context) {
    doubleButtonModel = createModel(context, () => DoubleButtonModel());
  }

  @override
  void dispose() {
    doubleButtonModel.dispose();
  }
}
