import '/backend/backend.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'hobbyist_profile_page_widget.dart' show HobbyistProfilePageWidget;
import 'package:flutter/material.dart';

class HobbyistProfilePageModel
    extends FlutterFlowModel<HobbyistProfilePageWidget> {
  ///  Local state fields for this page.

  int? completedThisMonthCount = 0;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in HobbyistProfilePage widget.
  HobbyistRecord? currentUser;
  // Stores action output result for [Firestore Query - Query a collection] action in HobbyistProfilePage widget.
  List<BookingRecord>? bookingQueryResult;
  // Model for navBar component.
  late NavBarModel navBarModel;

  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    navBarModel.dispose();
  }
}
