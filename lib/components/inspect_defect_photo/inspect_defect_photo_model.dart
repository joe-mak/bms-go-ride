import '/components/navigation/single_button/single_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'inspect_defect_photo_widget.dart' show InspectDefectPhotoWidget;
import 'package:flutter/material.dart';

class InspectDefectPhotoModel
    extends FlutterFlowModel<InspectDefectPhotoWidget> {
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
