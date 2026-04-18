import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'community_req_details_widget.dart' show CommunityReqDetailsWidget;
import 'package:flutter/material.dart';

class CommunityReqDetailsModel
    extends FlutterFlowModel<CommunityReqDetailsWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  CategoriesRecord? catogrey;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
