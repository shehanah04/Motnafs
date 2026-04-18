import '/components/back_arrow/back_arrow_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'hobbyist_edit_profile_widget.dart' show HobbyistEditProfileWidget;
import 'package:flutter/material.dart';

class HobbyistEditProfileModel
    extends FlutterFlowModel<HobbyistEditProfileWidget> {
  ///  Local state fields for this page.

  FFUploadedFile? hobbyistSelectedPhoto;

  ///  State fields for stateful widgets in this page.

  // Model for backArrow component.
  late BackArrowModel backArrowModel;
  bool isDataUploading_uploadphotoHobbyist = false;
  FFUploadedFile uploadedLocalFile_uploadphotoHobbyist =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // State field(s) for name widget.
  FocusNode? nameFocusNode;
  TextEditingController? nameTextController;
  String? Function(BuildContext, String?)? nameTextControllerValidator;
  // State field(s) for email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  // State field(s) for phonenumber widget.
  FocusNode? phonenumberFocusNode;
  TextEditingController? phonenumberTextController;
  String? Function(BuildContext, String?)? phonenumberTextControllerValidator;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  bool isDataUploading_uploadDataHobbiyst = false;
  FFUploadedFile uploadedLocalFile_uploadDataHobbiyst =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataHobbiyst = '';

  @override
  void initState(BuildContext context) {
    backArrowModel = createModel(context, () => BackArrowModel());
  }

  @override
  void dispose() {
    backArrowModel.dispose();
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    emailFocusNode?.dispose();
    emailTextController?.dispose();

    phonenumberFocusNode?.dispose();
    phonenumberTextController?.dispose();

    textFieldFocusNode?.dispose();
    textController3?.dispose();
  }
}
