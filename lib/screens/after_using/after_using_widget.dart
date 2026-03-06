import '/components/after_steps/after_battery/after_battery_widget.dart';
import '/components/after_steps/after_inspect/after_inspect_widget.dart';
import '/components/completed/completed_widget.dart';
import '/components/home_confirmation/home_confirmation_widget.dart';
import '/components/navigation/back_home/back_home_widget.dart';
import '/components/navigation/double_button/double_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'after_using_model.dart';
export 'after_using_model.dart';

class AfterUsingWidget extends StatefulWidget {
  const AfterUsingWidget({super.key});

  static String routeName = 'After_Using';
  static String routePath = '/afterUsing';

  @override
  State<AfterUsingWidget> createState() => _AfterUsingWidgetState();
}

class _AfterUsingWidgetState extends State<AfterUsingWidget> {
  late AfterUsingModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AfterUsingModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).secondary,
        body: Align(
          alignment: AlignmentDirectional(0.0, -1.0),
          child: Container(
            width: 600.0,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.fitHeight,
                alignment: AlignmentDirectional(1.0, -1.0),
                image: Image.asset(
                  'assets/images/header-watermark.png',
                ).image,
              ),
              gradient: LinearGradient(
                colors: [
                  FlutterFlowTheme.of(context).primary,
                  Color(0xFF0B3625)
                ],
                stops: [0.0, 1.0],
                begin: AlignmentDirectional(0.0, -1.0),
                end: AlignmentDirectional(0, 1.0),
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.none,
                  alignment: AlignmentDirectional(1.25, -1.1),
                  image: Image.asset(
                    'assets/images/header-watermark.png',
                  ).image,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 24.0, 16.0, 0.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        wrapWithModel(
                          model: _model.backHomeModel,
                          updateCallback: () => safeSetState(() {}),
                          child: BackHomeWidget(
                            action: () async {
                              await showModalBottomSheet(
                                isScrollControlled: true,
                                backgroundColor: Colors.transparent,
                                isDismissible: false,
                                enableDrag: false,
                                context: context,
                                builder: (context) {
                                  return GestureDetector(
                                    onTap: () {
                                      FocusScope.of(context).unfocus();
                                      FocusManager.instance.primaryFocus
                                          ?.unfocus();
                                    },
                                    child: Padding(
                                      padding: MediaQuery.viewInsetsOf(context),
                                      child: HomeConfirmationWidget(),
                                    ),
                                  );
                                },
                              ).then((value) => safeSetState(() {}));
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    child: Container(
                      decoration: BoxDecoration(),
                    ),
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(0.0),
                        bottomRight: Radius.circular(0.0),
                        topLeft: Radius.circular(24.0),
                        topRight: Radius.circular(24.0),
                      ),
                      child: Container(
                        width: double.infinity,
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
                        child: Stack(
                          alignment: AlignmentDirectional(0.0, 1.0),
                          children: [
                            Container(
                              width: double.infinity,
                              child: PageView(
                                physics: const NeverScrollableScrollPhysics(),
                                controller: _model.pageViewController ??=
                                    PageController(initialPage: 0),
                                scrollDirection: Axis.horizontal,
                                children: [
                                  wrapWithModel(
                                    model: _model.afterBatteryModel,
                                    updateCallback: () => safeSetState(() {}),
                                    child: AfterBatteryWidget(),
                                  ),
                                  wrapWithModel(
                                    model: _model.afterInspectModel,
                                    updateCallback: () => safeSetState(() {}),
                                    child: AfterInspectWidget(),
                                  ),
                                ],
                              ),
                            ),
                            wrapWithModel(
                              model: _model.doubleButtonModel,
                              updateCallback: () => safeSetState(() {}),
                              child: DoubleButtonWidget(
                                wordingA: 'ย้อนกลับ',
                                wordingB: valueOrDefault<String>(
                                  _model.pageViewCurrentIndex == 1
                                      ? 'ยืนยัน'
                                      : 'ถัดไป',
                                  'ถัดไป',
                                ),
                                actionA: () async {
                                  await _model.pageViewController?.previousPage(
                                    duration: Duration(milliseconds: 300),
                                    curve: Curves.ease,
                                  );
                                },
                                actionB: () async {
                                  if (_model.pageViewCurrentIndex == 1) {
                                    await showModalBottomSheet(
                                      isScrollControlled: true,
                                      backgroundColor: Colors.transparent,
                                      enableDrag: false,
                                      context: context,
                                      builder: (context) {
                                        return GestureDetector(
                                          onTap: () {
                                            FocusScope.of(context).unfocus();
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                          },
                                          child: Padding(
                                            padding: MediaQuery.viewInsetsOf(
                                                context),
                                            child: CompletedWidget(
                                              title:
                                                  'เสร็จสิ้นการปฎิบัติหลังการใช้งาน',
                                              desc: 'กำลังกลับสู่หน้าแรก',
                                            ),
                                          ),
                                        );
                                      },
                                    ).then((value) => safeSetState(() {}));
                                  } else {
                                    await _model.pageViewController?.nextPage(
                                      duration: Duration(milliseconds: 300),
                                      curve: Curves.ease,
                                    );
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ].divide(SizedBox(height: 8.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
