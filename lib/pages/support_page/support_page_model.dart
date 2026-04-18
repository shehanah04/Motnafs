import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'support_page_widget.dart' show SupportPageWidget;
import 'package:flutter/material.dart';

class SupportPageModel extends FlutterFlowModel<SupportPageWidget> {
  ///  Local state fields for this page.

  DocumentReference? userRef;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in SupportPage widget.
  HobbyistRecord? hobbyist;
  // Stores action output result for [Firestore Query - Query a collection] action in SupportPage widget.
  VendorRecord? vendor;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
