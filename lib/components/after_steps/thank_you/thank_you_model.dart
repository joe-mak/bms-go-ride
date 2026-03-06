import '/components/navigation/single_button/single_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'thank_you_widget.dart' show ThankYouWidget;
import 'package:flutter/material.dart';

class ThankYouModel extends FlutterFlowModel<ThankYouWidget> {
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
