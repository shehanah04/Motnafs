import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'explore_workshops_page_widget.dart' show ExploreWorkshopsPageWidget;
import 'package:flutter/material.dart';

class ExploreWorkshopsPageModel
    extends FlutterFlowModel<ExploreWorkshopsPageWidget> {
  ///  Local state fields for this page.

  List<dynamic> allCitiesList = [];
  void addToAllCitiesList(dynamic item) => allCitiesList.add(item);
  void removeFromAllCitiesList(dynamic item) => allCitiesList.remove(item);
  void removeAtIndexFromAllCitiesList(int index) =>
      allCitiesList.removeAt(index);
  void insertAtIndexInAllCitiesList(int index, dynamic item) =>
      allCitiesList.insert(index, item);
  void updateAllCitiesListAtIndex(int index, Function(dynamic) updateFn) =>
      allCitiesList[index] = updateFn(allCitiesList[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
