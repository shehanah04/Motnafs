import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'first_hobbyist_home_page_widget.dart' show FirstHobbyistHomePageWidget;
import 'package:flutter/material.dart';

class FirstHobbyistHomePageModel
    extends FlutterFlowModel<FirstHobbyistHomePageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // State field(s) for MouseRegion widget.
  bool mouseRegionHovered1 = false;
  // State field(s) for MouseRegion widget.
  bool mouseRegionHovered2 = false;
  // State field(s) for MouseRegion widget.
  bool mouseRegionHovered3 = false;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
