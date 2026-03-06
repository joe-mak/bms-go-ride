import '/components/after_steps/after_battery/after_battery_widget.dart';
import '/components/after_steps/after_inspect/after_inspect_widget.dart';
import '/components/navigation/back_home/back_home_widget.dart';
import '/components/navigation/double_button/double_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'after_using_widget.dart' show AfterUsingWidget;
import 'package:flutter/material.dart';

class AfterUsingModel extends FlutterFlowModel<AfterUsingWidget> {
  ///  Local state fields for this page.

  bool? isSelecting = false;

  ///  State fields for stateful widgets in this page.

  // Model for Back_Home component.
  late BackHomeModel backHomeModel;
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // Model for After_Battery component.
  late AfterBatteryModel afterBatteryModel;
  // Model for After_Inspect component.
  late AfterInspectModel afterInspectModel;
  // Model for Double_Button component.
  late DoubleButtonModel doubleButtonModel;

  @override
  void initState(BuildContext context) {
    backHomeModel = createModel(context, () => BackHomeModel());
    afterBatteryModel = createModel(context, () => AfterBatteryModel());
    afterInspectModel = createModel(context, () => AfterInspectModel());
    doubleButtonModel = createModel(context, () => DoubleButtonModel());
  }

  @override
  void dispose() {
    backHomeModel.dispose();
    afterBatteryModel.dispose();
    afterInspectModel.dispose();
    doubleButtonModel.dispose();
  }
}
