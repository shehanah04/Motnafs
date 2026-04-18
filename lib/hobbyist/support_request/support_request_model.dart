import '/backend/backend.dart';
import '/components/back_arrow/back_arrow_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'support_request_widget.dart' show SupportRequestWidget;
import 'package:flutter/material.dart';

class SupportRequestModel extends FlutterFlowModel<SupportRequestWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for backArrow component.
  late BackArrowModel backArrowModel;
  // State field(s) for supportTitle widget.
  FocusNode? supportTitleFocusNode;
  TextEditingController? supportTitleTextController;
  String? Function(BuildContext, String?)? supportTitleTextControllerValidator;
  String? _supportTitleTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'هذا الحقل مطلوب';
    }

    return null;
  }

  // State field(s) for description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;
  String? _descriptionTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'هذا الحقل مطلوب';
    }

    return null;
  }

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  HobbyistRecord? hobbyistDoc;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  VendorRecord? vendorDoc;

  @override
  void initState(BuildContext context) {
    backArrowModel = createModel(context, () => BackArrowModel());
    supportTitleTextControllerValidator = _supportTitleTextControllerValidator;
    descriptionTextControllerValidator = _descriptionTextControllerValidator;
  }

  @override
  void dispose() {
    backArrowModel.dispose();
    supportTitleFocusNode?.dispose();
    supportTitleTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();
  }
}
