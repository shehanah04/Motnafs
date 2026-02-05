import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'create_acc_vendor_widget.dart' show CreateAccVendorWidget;
import 'package:flutter/material.dart';

class CreateAccVendorModel extends FlutterFlowModel<CreateAccVendorWidget> {
  ///  State fields for stateful widgets in this page.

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
  // State field(s) for license widget.
  FocusNode? licenseFocusNode;
  TextEditingController? licenseTextController;
  String? Function(BuildContext, String?)? licenseTextControllerValidator;
  bool isDataUploading_uploadDataYbl = false;
  FFUploadedFile uploadedLocalFile_uploadDataYbl =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  DateTime? datePicked;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  UserRecord? createdUserDoc;
  bool isDataUploading_uploadData3cb = false;
  FFUploadedFile uploadedLocalFile_uploadData3cb =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData3cb = '';

  // State field(s) for password widget.
  FocusNode? passwordFocusNode;
  TextEditingController? passwordTextController;
  late bool passwordVisibility;
  String? Function(BuildContext, String?)? passwordTextControllerValidator;

  @override
  void initState(BuildContext context) {
    passwordVisibility = false;
  }

  @override
  void dispose() {
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    emailFocusNode?.dispose();
    emailTextController?.dispose();

    phonenumberFocusNode?.dispose();
    phonenumberTextController?.dispose();

    textFieldFocusNode?.dispose();
    textController3?.dispose();

    licenseFocusNode?.dispose();
    licenseTextController?.dispose();

    passwordFocusNode?.dispose();
    passwordTextController?.dispose();
  }
}
