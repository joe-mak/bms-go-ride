import '/components/navigation/back_home/back_home_widget.dart';
import '/components/video_card/video_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'tutorial_widget.dart' show TutorialWidget;
import 'package:flutter/material.dart';

class TutorialModel extends FlutterFlowModel<TutorialWidget> {
  ///  Local state fields for this page.

  bool? isSelecting = false;

  ///  State fields for stateful widgets in this page.

  // Model for Back_Home component.
  late BackHomeModel backHomeModel;
  // Model for Video_Card component.
  late VideoCardModel videoCardModel1;
  // Model for Video_Card component.
  late VideoCardModel videoCardModel2;
  // Model for Video_Card component.
  late VideoCardModel videoCardModel3;

  @override
  void initState(BuildContext context) {
    backHomeModel = createModel(context, () => BackHomeModel());
    videoCardModel1 = createModel(context, () => VideoCardModel());
    videoCardModel2 = createModel(context, () => VideoCardModel());
    videoCardModel3 = createModel(context, () => VideoCardModel());
  }

  @override
  void dispose() {
    backHomeModel.dispose();
    videoCardModel1.dispose();
    videoCardModel2.dispose();
    videoCardModel3.dispose();
  }
}
