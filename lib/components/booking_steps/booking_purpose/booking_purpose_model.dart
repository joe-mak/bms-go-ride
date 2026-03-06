import '/components/label/label_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'booking_purpose_widget.dart' show BookingPurposeWidget;
import 'package:flutter/material.dart';

class BookingPurposeModel extends FlutterFlowModel<BookingPurposeWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Label component.
  late LabelModel labelModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {
    labelModel = createModel(context, () => LabelModel());
  }

  @override
  void dispose() {
    labelModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
