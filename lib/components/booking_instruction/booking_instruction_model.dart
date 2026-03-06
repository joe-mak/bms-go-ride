import '/components/navigation/single_button/single_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'booking_instruction_widget.dart' show BookingInstructionWidget;
import 'package:flutter/material.dart';

class BookingInstructionModel
    extends FlutterFlowModel<BookingInstructionWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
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
