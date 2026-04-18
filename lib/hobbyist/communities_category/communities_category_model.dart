import '/components/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'communities_category_widget.dart' show CommunitiesCategoryWidget;
import 'package:flutter/material.dart';

class CommunitiesCategoryModel
    extends FlutterFlowModel<CommunitiesCategoryWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Tab widget.
  TabController? tabController;
  int get tabCurrentIndex => tabController != null ? tabController!.index : 0;
  int get tabPreviousIndex =>
      tabController != null ? tabController!.previousIndex : 0;

  // Model for navBar component.
  late NavBarModel navBarModel1;
  // Model for navBar component.
  late NavBarModel navBarModel2;

  @override
  void initState(BuildContext context) {
    navBarModel1 = createModel(context, () => NavBarModel());
    navBarModel2 = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    tabController?.dispose();
    navBarModel1.dispose();
    navBarModel2.dispose();
  }
}
