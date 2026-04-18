import '/components/back_arrow/back_arrow_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'vendor_edit_profile_widget.dart' show VendorEditProfileWidget;
import 'package:flutter/material.dart';

class VendorEditProfileModel extends FlutterFlowModel<VendorEditProfileWidget> {
  ///  Local state fields for this page.

  FFUploadedFile? vendorSelectedPhoto;

  ///  State fields for stateful widgets in this page.

  // Model for backArrow component.
  late BackArrowModel backArrowModel;
  bool isDataUploading_uploadphotoVendor = false;
  FFUploadedFile uploadedLocalFile_uploadphotoVendor =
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
  bool isDataUploading_uploadDataAhj = false;
  FFUploadedFile uploadedLocalFile_uploadDataAhj =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataAhj = '';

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
  }
}
