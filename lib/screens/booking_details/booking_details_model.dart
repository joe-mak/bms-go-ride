import '/components/my_booking_details/my_booking_details_widget.dart';
import '/components/navigation/back_home/back_home_widget.dart';
import '/components/navigation/swipe_button/swipe_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'booking_details_widget.dart' show BookingDetailsWidget;
import 'package:flutter/material.dart';

class BookingDetailsModel extends FlutterFlowModel<BookingDetailsWidget> {
  ///  Local state fields for this page.

  bool? isSelecting = false;

  ///  State fields for stateful widgets in this page.

  // Model for Back_Home component.
  late BackHomeModel backHomeModel;
  // Model for My_Booking_Details component.
  late MyBookingDetailsModel myBookingDetailsModel;
  // Model for Swipe_Button component.
  late SwipeButtonModel swipeButtonModel;

  @override
  void initState(BuildContext context) {
    backHomeModel = createModel(context, () => BackHomeModel());
    myBookingDetailsModel = createModel(context, () => MyBookingDetailsModel());
    swipeButtonModel = createModel(context, () => SwipeButtonModel());
  }

  @override
  void dispose() {
    backHomeModel.dispose();
    myBookingDetailsModel.dispose();
    swipeButtonModel.dispose();
  }
}
