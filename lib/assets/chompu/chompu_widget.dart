import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'chompu_model.dart';
export 'chompu_model.dart';

class ChompuWidget extends StatefulWidget {
  const ChompuWidget({
    super.key,
    this.height,
  });

  final double? height;

  @override
  State<ChompuWidget> createState() => _ChompuWidgetState();
}

class _ChompuWidgetState extends State<ChompuWidget> {
  late ChompuModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChompuModel());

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
      'assets/images/chomphu.webp',
      height: widget.height,
      fit: BoxFit.fitWidth,
    );
  }
}
