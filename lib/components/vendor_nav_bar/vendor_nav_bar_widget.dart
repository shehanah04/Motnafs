import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'vendor_nav_bar_model.dart';
export 'vendor_nav_bar_model.dart';

class VendorNavBarWidget extends StatefulWidget {
  const VendorNavBarWidget({
    super.key,
    required this.activeTab,
  });

  final String? activeTab;

  @override
  State<VendorNavBarWidget> createState() => _VendorNavBarWidgetState();
}

class _VendorNavBarWidgetState extends State<VendorNavBarWidget> {
  late VendorNavBarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => VendorNavBarModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 517.3,
      height: 100.0,
      constraints: BoxConstraints(
        maxWidth: 350.0,
        maxHeight: 50.0,
      ),
      decoration: BoxDecoration(
        color: Color(0xFFEFF1EA),
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: Color(0x33000000),
            offset: Offset(
              0.0,
              2.0,
            ),
          )
        ],
        borderRadius: BorderRadius.circular(24.0),
        border: Border.all(
          color: Color(0xFFF9F5F5),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FlutterFlowIconButton(
            borderRadius: 8.0,
            buttonSize: 65.17,
            fillColor: Color(0xFFEFF1EA),
            icon: Icon(
              Icons.person,
              color: widget.activeTab == 'profile'
                  ? Color(0xFFAC0B04)
                  : Colors.black,
              size: 35.0,
            ),
            onPressed: () async {
              context.pushNamed(VendorProfilePageWidget.routeName);
            },
          ),
          FlutterFlowIconButton(
            borderRadius: 8.0,
            buttonSize: 62.5,
            fillColor: Color(0xFFEFF1EA),
            icon: Icon(
              Icons.add_circle_outline,
              color: widget.activeTab == 'addWorkshop'
                  ? Color(0xFFB0CBE7)
                  : Colors.black,
              size: 35.0,
            ),
            onPressed: () async {
              context.pushNamed(AddNewWorkshopWidget.routeName);
            },
          ),
          FlutterFlowIconButton(
            borderRadius: 8.0,
            buttonSize: 62.5,
            fillColor: Color(0xFFEFF1EA),
            icon: Icon(
              Icons.home,
              color: widget.activeTab == 'home'
                  ? Color(0xFFFBC2BB)
                  : Colors.black,
              size: 35.0,
            ),
            onPressed: () async {
              context.pushNamed(VendorHomePageWidget.routeName);
            },
          ),
        ],
      ),
    );
  }
}
