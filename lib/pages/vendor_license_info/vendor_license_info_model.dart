import '/backend/backend.dart';
import '/components/back_arrow/back_arrow_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'vendor_license_info_widget.dart' show VendorLicenseInfoWidget;
import 'package:flutter/material.dart';

class VendorLicenseInfoModel extends FlutterFlowModel<VendorLicenseInfoWidget> {
  ///  Local state fields for this page.

  FFUploadedFile? uploadedLicense;

  DateTime? licenseExpairyDate;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for license widget.
  FocusNode? licenseFocusNode;
  TextEditingController? licenseTextController;
  String? Function(BuildContext, String?)? licenseTextControllerValidator;
  String? _licenseTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'رقم الوثيقة مطلوب';
    }

    if (val.length < 11) {
      return 'يرجى إدخال رقم الوثيقة بصيغة  صحيحة';
    }
    if (val.length > 11) {
      return 'يرجى إدخال رقم الوثيقة بصيغة  صحيحة';
    }
    if (!RegExp('^FL-\\d{8}\$').hasMatch(val)) {
      return 'يرجى إدخال رقم الوثيقة بصيغة  صحيحة';
    }
    return null;
  }

  DateTime? datePicked;
  bool isDataUploading_uploadDataYbl = false;
  FFUploadedFile uploadedLocalFile_uploadDataYbl =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  bool isDataUploading_uploadDataJr5 = false;
  FFUploadedFile uploadedLocalFile_uploadDataJr5 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataJr5 = '';

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  UserRecord? createdUserDoc;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  VendorRecord? createdvendor;
  // Model for backArrow component.
  late BackArrowModel backArrowModel;

  @override
  void initState(BuildContext context) {
    licenseTextControllerValidator = _licenseTextControllerValidator;
    backArrowModel = createModel(context, () => BackArrowModel());
  }

  @override
  void dispose() {
    licenseFocusNode?.dispose();
    licenseTextController?.dispose();

    backArrowModel.dispose();
  }
}
