import '/flutter_flow/flutter_flow_expanded_image_view.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'vendor_license_model.dart';
export 'vendor_license_model.dart';

class VendorLicenseWidget extends StatefulWidget {
  const VendorLicenseWidget({
    super.key,
    required this.licenseURL,
  });

  final String? licenseURL;

  @override
  State<VendorLicenseWidget> createState() => _VendorLicenseWidgetState();
}

class _VendorLicenseWidgetState extends State<VendorLicenseWidget> {
  late VendorLicenseModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => VendorLicenseModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Container(
        width: 715.7,
        height: 538.68,
        decoration: BoxDecoration(
          color: Color(0xFFF5F8F3),
          borderRadius: BorderRadius.circular(22.0),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Align(
              alignment: AlignmentDirectional(-1.0, 0.0),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 12.0, 2.0),
                child: FlutterFlowIconButton(
                  borderColor: Color(0xFFB7BDA1),
                  borderRadius: 100.0,
                  borderWidth: 3.0,
                  buttonSize: 50.0,
                  fillColor: Color(0x79FCFFF9),
                  icon: Icon(
                    Icons.arrow_back_ios_sharp,
                    color: Color(0xFFB7BDA1),
                    size: 24.0,
                  ),
                  onPressed: () async {
                    context.safePop();
                  },
                ),
              ),
            ),
            Align(
              alignment: AlignmentDirectional(0.0, -0.83),
              child: InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  await Navigator.push(
                    context,
                    PageTransition(
                      type: PageTransitionType.fade,
                      child: FlutterFlowExpandedImageView(
                        image: Image.network(
                          widget.licenseURL!,
                          fit: BoxFit.contain,
                          alignment: Alignment(0.0, 0.0),
                        ),
                        allowRotation: false,
                        tag: widget.licenseURL!,
                        useHeroAnimation: true,
                      ),
                    ),
                  );
                },
                child: Hero(
                  tag: widget.licenseURL!,
                  transitionOnUserGestures: true,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Image.network(
                      widget.licenseURL!,
                      width: double.infinity,
                      height: 468.03,
                      fit: BoxFit.contain,
                      alignment: Alignment(0.0, 0.0),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
