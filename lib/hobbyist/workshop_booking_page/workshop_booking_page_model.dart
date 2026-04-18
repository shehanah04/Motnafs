import '/flutter_flow/flutter_flow_util.dart';
import 'workshop_booking_page_widget.dart' show WorkshopBookingPageWidget;
import 'package:flutter/material.dart';

class WorkshopBookingPageModel
    extends FlutterFlowModel<WorkshopBookingPageWidget> {
  ///  Local state fields for this page.
  /// store "success" or "error"
  String? redeemStatus = 'error';

  /// calculated point to Riyal value
  double redeemedValue = 0.0;

  /// if the user has clicked the button at least once
  bool isRedeemAttempted = false;

  int? redeemedPoints = 0;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Custom Action - confirmBookingAction] action in Row widget.
  String? bookingResultCreditCard;
  // Stores action output result for [Custom Action - confirmBookingAction] action in Button widget.
  String? bookingResultApplePay;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
