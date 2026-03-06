import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'farsai_model.dart';
export 'farsai_model.dart';

class FarsaiWidget extends StatefulWidget {
  const FarsaiWidget({
    super.key,
    this.height,
  });

  final double? height;

  @override
  State<FarsaiWidget> createState() => _FarsaiWidgetState();
}

class _FarsaiWidgetState extends State<FarsaiWidget> {
  late FarsaiModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FarsaiModel());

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
      'assets/images/farsai.webp',
      height: widget.height,
      fit: BoxFit.fitWidth,
    );
  }
}
