import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'inspect_defect_model.dart';
export 'inspect_defect_model.dart';

class InspectDefectWidget extends StatefulWidget {
  const InspectDefectWidget({
    super.key,
    this.height,
  });

  final double? height;

  @override
  State<InspectDefectWidget> createState() => _InspectDefectWidgetState();
}

class _InspectDefectWidgetState extends State<InspectDefectWidget> {
  late InspectDefectModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InspectDefectModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/inspect-defect.webp',
      height: widget.height,
      fit: BoxFit.cover,
    );
  }
}
