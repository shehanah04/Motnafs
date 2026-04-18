import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'cancel_booked_workshop_widget.dart' show CancelBookedWorkshopWidget;
import 'package:flutter/material.dart';

class CancelBookedWorkshopModel
    extends FlutterFlowModel<CancelBookedWorkshopWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  SessionsRecord? bookedSession;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  PaymentRecord? payment;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
