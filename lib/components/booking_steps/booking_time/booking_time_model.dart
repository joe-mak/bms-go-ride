import '/assets/farsai/farsai_widget.dart';
import '/components/summary_time/summary_time_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'booking_time_widget.dart' show BookingTimeWidget;
import 'package:flutter/material.dart';

class BookingTimeModel extends FlutterFlowModel<BookingTimeWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Farsai component.
  late FarsaiModel farsaiModel;
  // Model for Summary_Time component.
  late SummaryTimeModel summaryTimeModel;

  @override
  void initState(BuildContext context) {
    farsaiModel = createModel(context, () => FarsaiModel());
    summaryTimeModel = createModel(context, () => SummaryTimeModel());
  }

  @override
  void dispose() {
    farsaiModel.dispose();
    summaryTimeModel.dispose();
  }
}
