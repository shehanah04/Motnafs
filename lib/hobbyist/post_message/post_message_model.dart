import '/flutter_flow/flutter_flow_util.dart';
import 'post_message_widget.dart' show PostMessageWidget;
import 'package:flutter/material.dart';

class PostMessageModel extends FlutterFlowModel<PostMessageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Column1 widget.
  ScrollController? column1ScrollController;
  // State field(s) for ListView widget.
  ScrollController? listViewController;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {
    column1ScrollController = ScrollController();
    listViewController = ScrollController();
  }

  @override
  void dispose() {
    column1ScrollController?.dispose();
    listViewController?.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
