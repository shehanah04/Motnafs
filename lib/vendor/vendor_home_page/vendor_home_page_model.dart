import '/components/vendor_nav_bar/vendor_nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'vendor_home_page_widget.dart' show VendorHomePageWidget;
import 'package:flutter/material.dart';

class VendorHomePageModel extends FlutterFlowModel<VendorHomePageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for vendorNavBar component.
  late VendorNavBarModel vendorNavBarModel;

  @override
  void initState(BuildContext context) {
    vendorNavBarModel = createModel(context, () => VendorNavBarModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    vendorNavBarModel.dispose();
  }
}
