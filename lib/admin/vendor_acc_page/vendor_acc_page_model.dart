import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'vendor_acc_page_widget.dart' show VendorAccPageWidget;
import 'package:flutter/material.dart';

class VendorAccPageModel extends FlutterFlowModel<VendorAccPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UserRecord? approvedUserDoc;
  // Stores action output result for [Backend Call - API (ApproveEmail)] action in Button widget.
  ApiCallResponse? apiResulttwg;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  UserRecord? rejectedUserDoc;
  // Stores action output result for [Backend Call - API (RejectEmail)] action in Button widget.
  ApiCallResponse? apiResultff7;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
