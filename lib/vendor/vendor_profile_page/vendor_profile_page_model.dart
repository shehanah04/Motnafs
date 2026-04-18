import '/components/vendor_nav_bar/vendor_nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'vendor_profile_page_widget.dart' show VendorProfilePageWidget;
import 'package:flutter/material.dart';

class VendorProfilePageModel extends FlutterFlowModel<VendorProfilePageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for vendorNavBar component.
  late VendorNavBarModel vendorNavBarModel;

  @override
  void initState(BuildContext context) {
    vendorNavBarModel = createModel(context, () => VendorNavBarModel());
  }

  @override
  void dispose() {
    vendorNavBarModel.dispose();
  }
}
