import '/flutter_flow/flutter_flow_util.dart';
import 'handle_req_details_widget.dart' show HandleReqDetailsWidget;
import 'package:flutter/material.dart';

class HandleReqDetailsModel extends FlutterFlowModel<HandleReqDetailsWidget> {
  ///  State fields for stateful widgets in this page.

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
