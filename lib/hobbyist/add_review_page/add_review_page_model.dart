import '/backend/backend.dart';
import '/components/back_arrow/back_arrow_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'add_review_page_widget.dart' show AddReviewPageWidget;
import 'package:flutter/material.dart';

class AddReviewPageModel extends FlutterFlowModel<AddReviewPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for backArrow component.
  late BackArrowModel backArrowModel;
  // State field(s) for RatingBar widget.
  double? ratingBarValue;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  HobbyistRecord? hobbyist;

  @override
  void initState(BuildContext context) {
    backArrowModel = createModel(context, () => BackArrowModel());
  }

  @override
  void dispose() {
    backArrowModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
