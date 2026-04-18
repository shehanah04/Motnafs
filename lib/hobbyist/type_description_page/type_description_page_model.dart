import '/components/back_arrow/back_arrow_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'type_description_page_widget.dart' show TypeDescriptionPageWidget;
import 'package:flutter/material.dart';

class TypeDescriptionPageModel
    extends FlutterFlowModel<TypeDescriptionPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for backArrow component.
  late BackArrowModel backArrowModel;

  @override
  void initState(BuildContext context) {
    backArrowModel = createModel(context, () => BackArrowModel());
  }

  @override
  void dispose() {
    backArrowModel.dispose();
  }
}
