import '/components/confirmation_list/confirmation_list_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'booking_confirmation_model.dart';
export 'booking_confirmation_model.dart';

class BookingConfirmationWidget extends StatefulWidget {
  const BookingConfirmationWidget({super.key});

  @override
  State<BookingConfirmationWidget> createState() =>
      _BookingConfirmationWidgetState();
}

class _BookingConfirmationWidgetState extends State<BookingConfirmationWidget> {
  late BookingConfirmationModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BookingConfirmationModel());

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
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'ยืนยันการจอง',
                        style:
                            FlutterFlowTheme.of(context).headlineSmall.override(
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
                      Text(
                        'กรุณาตรวจสอบข้อมูลก่อนยืนยัน',
                        style: FlutterFlowTheme.of(context).labelLarge.override(
                              font: GoogleFonts.notoSansThai(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontStyle,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                      ),
                    ].divide(SizedBox(height: 8.0)),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    wrapWithModel(
                      model: _model.confirmationListModel1,
                      updateCallback: () => safeSetState(() {}),
                      child: ConfirmationListWidget(),
                    ),
                    wrapWithModel(
                      model: _model.confirmationListModel2,
                      updateCallback: () => safeSetState(() {}),
                      child: ConfirmationListWidget(
                        title: 'สีจักรยาน',
                        detail: 'ฟ้า',
                      ),
                    ),
                    wrapWithModel(
                      model: _model.confirmationListModel3,
                      updateCallback: () => safeSetState(() {}),
                      child: ConfirmationListWidget(
                        title: 'ผู้จอง',
                        detail: 'อ้วนชัย',
                      ),
                    ),
                    wrapWithModel(
                      model: _model.confirmationListModel4,
                      updateCallback: () => safeSetState(() {}),
                      child: ConfirmationListWidget(
                        title: 'วันที่',
                        detail: '10 ก.พ. 2569',
                      ),
                    ),
                    wrapWithModel(
                      model: _model.confirmationListModel5,
                      updateCallback: () => safeSetState(() {}),
                      child: ConfirmationListWidget(
                        title: 'เวลา',
                        detail: '16.30 น. - 18.00 น.',
                      ),
                    ),
                    wrapWithModel(
                      model: _model.confirmationListModel6,
                      updateCallback: () => safeSetState(() {}),
                      child: ConfirmationListWidget(
                        title: 'ระยะเวลา',
                        detail: '90 นาที',
                      ),
                    ),
                    wrapWithModel(
                      model: _model.confirmationListModel7,
                      updateCallback: () => safeSetState(() {}),
                      child: ConfirmationListWidget(
                        title: 'วัตถุประสงค์',
                        detail: 'ซื้อของกลางซอย',
                      ),
                    ),
                    wrapWithModel(
                      model: _model.confirmationListModel8,
                      updateCallback: () => safeSetState(() {}),
                      child: ConfirmationListWidget(
                        title: 'สภาพจักรยานไฟฟ้า',
                        detail: 'สภาพปกติ',
                      ),
                    ),
                  ],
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
