import '/components/booking_steps/booking_confirmation/booking_confirmation_widget.dart';
import '/components/booking_steps/booking_inspect/booking_inspect_widget.dart';
import '/components/booking_steps/booking_purpose/booking_purpose_widget.dart';
import '/components/booking_steps/booking_time/booking_time_widget.dart';
import '/components/navigation/back_home/back_home_widget.dart';
import '/components/navigation/double_button/double_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'booking_widget.dart' show BookingWidget;
import 'package:flutter/material.dart';

class BookingModel extends FlutterFlowModel<BookingWidget> {
  ///  Local state fields for this page.

  bool? isSelecting = false;

  ///  State fields for stateful widgets in this page.

  // Model for Back_Home component.
  late BackHomeModel backHomeModel;
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // Model for Booking_Time component.
  late BookingTimeModel bookingTimeModel;
  // Model for Booking_Purpose component.
  late BookingPurposeModel bookingPurposeModel;
  // Model for Booking_Inspect component.
  late BookingInspectModel bookingInspectModel;
  // Model for Booking_Confirmation component.
  late BookingConfirmationModel bookingConfirmationModel;
  // Model for Double_Button component.
  late DoubleButtonModel doubleButtonModel;

  @override
  void initState(BuildContext context) {
    backHomeModel = createModel(context, () => BackHomeModel());
    bookingTimeModel = createModel(context, () => BookingTimeModel());
    bookingPurposeModel = createModel(context, () => BookingPurposeModel());
    bookingInspectModel = createModel(context, () => BookingInspectModel());
    bookingConfirmationModel =
        createModel(context, () => BookingConfirmationModel());
    doubleButtonModel = createModel(context, () => DoubleButtonModel());
  }

  @override
  void dispose() {
    backHomeModel.dispose();
    bookingTimeModel.dispose();
    bookingPurposeModel.dispose();
    bookingInspectModel.dispose();
    bookingConfirmationModel.dispose();
    doubleButtonModel.dispose();
  }
}
