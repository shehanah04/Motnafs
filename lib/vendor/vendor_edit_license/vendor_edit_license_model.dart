import '/components/back_arrow/back_arrow_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'vendor_edit_license_widget.dart' show VendorEditLicenseWidget;
import 'package:flutter/material.dart';

class VendorEditLicenseModel extends FlutterFlowModel<VendorEditLicenseWidget> {
  ///  Local state fields for this page.

  DateTime? pickedExpiryDate;

  FFUploadedFile? vendorUploadedLicense;

  ///  State fields for stateful widgets in this page.

  // Model for backArrow component.
  late BackArrowModel backArrowModel;
  // State field(s) for licenseID widget.
  FocusNode? licenseIDFocusNode;
  TextEditingController? licenseIDTextController;
  String? Function(BuildContext, String?)? licenseIDTextControllerValidator;
  DateTime? datePicked;
  bool isDataUploading_uploadDataEab = false;
  FFUploadedFile uploadedLocalFile_uploadDataEab =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  bool isDataUploading_uploadData7cp = false;
  FFUploadedFile uploadedLocalFile_uploadData7cp =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData7cp = '';

  @override
  void initState(BuildContext context) {
    backArrowModel = createModel(context, () => BackArrowModel());
  }

  @override
  void dispose() {
    backArrowModel.dispose();
    licenseIDFocusNode?.dispose();
    licenseIDTextController?.dispose();
  }
}
