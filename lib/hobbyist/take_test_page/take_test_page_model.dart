import '/backend/api_requests/api_calls.dart';
import '/components/back_arrow/back_arrow_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'take_test_page_widget.dart' show TakeTestPageWidget;
import 'package:flutter/material.dart';

class TakeTestPageModel extends FlutterFlowModel<TakeTestPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for backArrow component.
  late BackArrowModel backArrowModel;
  // Stores action output result for [Backend Call - API (Create Test)] action in Button widget.
  ApiCallResponse? apiResult8x4;

  @override
  void initState(BuildContext context) {
    backArrowModel = createModel(context, () => BackArrowModel());
  }

  @override
  void dispose() {
    backArrowModel.dispose();
  }
}
