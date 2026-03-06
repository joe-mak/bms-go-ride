import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'inspect_normal_model.dart';
export 'inspect_normal_model.dart';

class InspectNormalWidget extends StatefulWidget {
  const InspectNormalWidget({
    super.key,
    this.height,
  });

  final double? height;

  @override
  State<InspectNormalWidget> createState() => _InspectNormalWidgetState();
}

class _InspectNormalWidgetState extends State<InspectNormalWidget> {
  late InspectNormalModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InspectNormalModel());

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
      'assets/images/inspect-normal.webp',
      height: widget.height,
      fit: BoxFit.fitHeight,
    );
  }
}
