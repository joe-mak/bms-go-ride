import '/components/bike_card/bike_card_widget.dart';
import '/components/hero_banner/hero_banner_widget.dart';
import '/components/my_booking/my_booking_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'home_widget.dart' show HomeWidget;
import 'package:flutter/material.dart';

class HomeModel extends FlutterFlowModel<HomeWidget> {
  ///  Local state fields for this page.

  DateTime? current;

  ///  State fields for stateful widgets in this page.

  // Model for Hero_Banner component.
  late HeroBannerModel heroBannerModel;
  // Model for Bike_Card component.
  late BikeCardModel bikeCardModel1;
  // Model for Bike_Card component.
  late BikeCardModel bikeCardModel2;
  // Model for My_Booking component.
  late MyBookingModel myBookingModel;

  @override
  void initState(BuildContext context) {
    heroBannerModel = createModel(context, () => HeroBannerModel());
    bikeCardModel1 = createModel(context, () => BikeCardModel());
    bikeCardModel2 = createModel(context, () => BikeCardModel());
    myBookingModel = createModel(context, () => MyBookingModel());
  }

  @override
  void dispose() {
    heroBannerModel.dispose();
    bikeCardModel1.dispose();
    bikeCardModel2.dispose();
    myBookingModel.dispose();
  }
}
