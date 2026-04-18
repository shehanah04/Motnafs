import '/components/back_arrow/back_arrow_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'creating_community_request_widget.dart'
    show CreatingCommunityRequestWidget;
import 'package:flutter/material.dart';

class CreatingCommunityRequestModel
    extends FlutterFlowModel<CreatingCommunityRequestWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for backArrow component.
  late BackArrowModel backArrowModel;
  bool isDataUploading_uploadcommunityPhoto = false;
  FFUploadedFile uploadedLocalFile_uploadcommunityPhoto =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // State field(s) for communityname widget.
  FocusNode? communitynameFocusNode;
  TextEditingController? communitynameTextController;
  String? Function(BuildContext, String?)? communitynameTextControllerValidator;
  String? _communitynameTextControllerValidator(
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

  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  bool isDataUploading_uploadDataGmm = false;
  FFUploadedFile uploadedLocalFile_uploadDataGmm =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataGmm = '';

  @override
  void initState(BuildContext context) {
    backArrowModel = createModel(context, () => BackArrowModel());
    communitynameTextControllerValidator =
        _communitynameTextControllerValidator;
    descriptionTextControllerValidator = _descriptionTextControllerValidator;
  }

  @override
  void dispose() {
    backArrowModel.dispose();
    communitynameFocusNode?.dispose();
    communitynameTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();
  }
}
