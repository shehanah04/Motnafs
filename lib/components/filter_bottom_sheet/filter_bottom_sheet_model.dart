import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'filter_bottom_sheet_widget.dart' show FilterBottomSheetWidget;
import 'package:flutter/material.dart';

class FilterBottomSheetModel extends FlutterFlowModel<FilterBottomSheetWidget> {
  ///  Local state fields for this component.

  bool showAll = false;

  List<String> top6Categories = [
    '🏛️ المتاحف',
    '🗣️ اللغة والترجمة',
    '🎬 الأفلام',
    '🎵 الموسيقى',
    '✒️ الأدب',
    '🎨 الفنون البصرية'
  ];
  void addToTop6Categories(String item) => top6Categories.add(item);
  void removeFromTop6Categories(String item) => top6Categories.remove(item);
  void removeAtIndexFromTop6Categories(int index) =>
      top6Categories.removeAt(index);
  void insertAtIndexInTop6Categories(int index, String item) =>
      top6Categories.insert(index, item);
  void updateTop6CategoriesAtIndex(int index, Function(String) updateFn) =>
      top6Categories[index] = updateFn(top6Categories[index]);

  ///  State fields for stateful widgets in this component.

  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController1;
  List<String>? get choiceChipsValues1 => choiceChipsValueController1?.value;
  set choiceChipsValues1(List<String>? val) =>
      choiceChipsValueController1?.value = val;
  // State field(s) for RadioButton widget.
  FormFieldController<String>? radioButtonValueController;
  // State field(s) for Slider widget.
  double? sliderValue;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController2;
  String? get choiceChipsValue2 =>
      choiceChipsValueController2?.value?.firstOrNull;
  set choiceChipsValue2(String? val) =>
      choiceChipsValueController2?.value = val != null ? [val] : [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  /// Additional helper methods.
  String? get radioButtonValue => radioButtonValueController?.value;
}
