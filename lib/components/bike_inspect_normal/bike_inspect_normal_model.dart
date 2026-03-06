import '/assets/inspect_defect/inspect_defect_widget.dart';
import '/assets/inspect_normal/inspect_normal_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'bike_inspect_normal_widget.dart' show BikeInspectNormalWidget;
import 'package:flutter/material.dart';

class BikeInspectNormalModel extends FlutterFlowModel<BikeInspectNormalWidget> {
  ///  Local state fields for this component.

  bool? selectNormal;

  bool? selectDefect;

  ///  State fields for stateful widgets in this component.

  // Model for Inspect_Normal component.
  late InspectNormalModel inspectNormalModel;
  // Model for Inspect_Defect component.
  late InspectDefectModel inspectDefectModel;
  bool isDataUploading_uploadDataJu9 = false;
  FFUploadedFile uploadedLocalFile_uploadDataJu9 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  @override
  void initState(BuildContext context) {
    inspectNormalModel = createModel(context, () => InspectNormalModel());
    inspectDefectModel = createModel(context, () => InspectDefectModel());
  }

  @override
  void dispose() {
    inspectNormalModel.dispose();
    inspectDefectModel.dispose();
  }
}
