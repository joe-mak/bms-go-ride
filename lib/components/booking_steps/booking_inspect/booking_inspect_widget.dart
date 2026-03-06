import '/components/bike_inspect_normal/bike_inspect_normal_widget.dart';
import '/components/label/label_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'booking_inspect_model.dart';
export 'booking_inspect_model.dart';

class BookingInspectWidget extends StatefulWidget {
  const BookingInspectWidget({super.key});

  @override
  State<BookingInspectWidget> createState() => _BookingInspectWidgetState();
}

class _BookingInspectWidgetState extends State<BookingInspectWidget> {
  late BookingInspectModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BookingInspectModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(0.0),
        bottomRight: Radius.circular(0.0),
        topLeft: Radius.circular(24.0),
        topRight: Radius.circular(24.0),
      ),
      child: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).primaryBackground,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(0.0),
            bottomRight: Radius.circular(0.0),
            topLeft: Radius.circular(24.0),
            topRight: Radius.circular(24.0),
          ),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 16.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                  child: wrapWithModel(
                    model: _model.labelModel,
                    updateCallback: () => safeSetState(() {}),
                    child: LabelWidget(
                      text: 'ตรวจสอบภาพจักรยานไฟฟ้า',
                    ),
                  ),
                ),
                Text(
                  'ตรวจสอบสภาพจักรยานไฟฟ้า\nก่อนเริ่มใช้งาน',
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).headlineSmall.override(
                        font: GoogleFonts.notoSansThai(
                          fontWeight: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .fontStyle,
                        ),
                        letterSpacing: 0.0,
                        fontWeight: FlutterFlowTheme.of(context)
                            .headlineSmall
                            .fontWeight,
                        fontStyle: FlutterFlowTheme.of(context)
                            .headlineSmall
                            .fontStyle,
                      ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.asset(
                    'assets/images/inspect.webp',
                    height: 156.0,
                    fit: BoxFit.cover,
                  ),
                ),
                wrapWithModel(
                  model: _model.bikeInspectNormalModel,
                  updateCallback: () => safeSetState(() {}),
                  child: BikeInspectNormalWidget(),
                ),
              ]
                  .divide(SizedBox(height: 16.0))
                  .addToEnd(SizedBox(height: 124.0)),
            ),
          ),
        ),
      ),
    );
  }
}
