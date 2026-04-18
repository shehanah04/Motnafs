import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'edit_workshop_details_widget.dart' show EditWorkshopDetailsWidget;
import 'package:flutter/material.dart';

class EditWorkshopDetailsModel
    extends FlutterFlowModel<EditWorkshopDetailsWidget> {
  ///  Local state fields for this page.

  List<DateTime> sessionList = [];
  void addToSessionList(DateTime item) => sessionList.add(item);
  void removeFromSessionList(DateTime item) => sessionList.remove(item);
  void removeAtIndexFromSessionList(int index) => sessionList.removeAt(index);
  void insertAtIndexInSessionList(int index, DateTime item) =>
      sessionList.insert(index, item);
  void updateSessionListAtIndex(int index, Function(DateTime) updateFn) =>
      sessionList[index] = updateFn(sessionList[index]);

  FFUploadedFile? workshopNewPhoto;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_uploadDataKnc = false;
  FFUploadedFile uploadedLocalFile_uploadDataKnc =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // State field(s) for WorkshopName widget.
  FocusNode? workshopNameFocusNode;
  TextEditingController? workshopNameTextController;
  String? Function(BuildContext, String?)? workshopNameTextControllerValidator;
  // State field(s) for WorkshopDescription widget.
  FocusNode? workshopDescriptionFocusNode;
  TextEditingController? workshopDescriptionTextController;
  String? Function(BuildContext, String?)?
      workshopDescriptionTextControllerValidator;
  // State field(s) for attendees widget.
  int? attendeesValue;
  // State field(s) for duration widget.
  FocusNode? durationFocusNode;
  TextEditingController? durationTextController;
  String? Function(BuildContext, String?)? durationTextControllerValidator;
  DateTime? datePicked;
  bool isDataUploading_uploadData4wl = false;
  FFUploadedFile uploadedLocalFile_uploadData4wl =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData4wl = '';

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  SessionsRecord? output;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    workshopNameFocusNode?.dispose();
    workshopNameTextController?.dispose();

    workshopDescriptionFocusNode?.dispose();
    workshopDescriptionTextController?.dispose();

    durationFocusNode?.dispose();
    durationTextController?.dispose();
  }
}
