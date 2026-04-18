import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'add_new_workshop_widget.dart' show AddNewWorkshopWidget;
import 'package:flutter/material.dart';

class AddNewWorkshopModel extends FlutterFlowModel<AddNewWorkshopWidget> {
  ///  Local state fields for this page.

  FFUploadedFile? workshopPhoto;

  List<DateTime> sessionList = [];
  void addToSessionList(DateTime item) => sessionList.add(item);
  void removeFromSessionList(DateTime item) => sessionList.remove(item);
  void removeAtIndexFromSessionList(int index) => sessionList.removeAt(index);
  void insertAtIndexInSessionList(int index, DateTime item) =>
      sessionList.insert(index, item);
  void updateSessionListAtIndex(int index, Function(DateTime) updateFn) =>
      sessionList[index] = updateFn(sessionList[index]);

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_workshopPhoto = false;
  FFUploadedFile uploadedLocalFile_workshopPhoto =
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
  // State field(s) for city widget.
  String? cityValue;
  FormFieldController<String>? cityValueController;
  // State field(s) for district widget.
  FocusNode? districtFocusNode;
  TextEditingController? districtTextController;
  String? Function(BuildContext, String?)? districtTextControllerValidator;
  // State field(s) for LocationURL widget.
  FocusNode? locationURLFocusNode;
  TextEditingController? locationURLTextController;
  String? Function(BuildContext, String?)? locationURLTextControllerValidator;
  // State field(s) for category widget.
  String? categoryValue;
  FormFieldController<String>? categoryValueController;
  // State field(s) for Price widget.
  FocusNode? priceFocusNode;
  TextEditingController? priceTextController;
  String? Function(BuildContext, String?)? priceTextControllerValidator;
  // State field(s) for Gender widget.
  String? genderValue;
  FormFieldController<String>? genderValueController;
  // State field(s) for attendees widget.
  int? attendeesValue;
  // State field(s) for duration widget.
  FocusNode? durationFocusNode;
  TextEditingController? durationTextController;
  String? Function(BuildContext, String?)? durationTextControllerValidator;
  DateTime? datePicked;
  bool isDataUploading_uploadDataTr3 = false;
  FFUploadedFile uploadedLocalFile_uploadDataTr3 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataTr3 = '';

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  WorkshopRecord? newWorkshop;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  SessionsRecord? session;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    workshopNameFocusNode?.dispose();
    workshopNameTextController?.dispose();

    workshopDescriptionFocusNode?.dispose();
    workshopDescriptionTextController?.dispose();

    districtFocusNode?.dispose();
    districtTextController?.dispose();

    locationURLFocusNode?.dispose();
    locationURLTextController?.dispose();

    priceFocusNode?.dispose();
    priceTextController?.dispose();

    durationFocusNode?.dispose();
    durationTextController?.dispose();
  }
}
