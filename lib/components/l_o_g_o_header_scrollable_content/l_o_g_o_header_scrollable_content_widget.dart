import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'l_o_g_o_header_scrollable_content_model.dart';
export 'l_o_g_o_header_scrollable_content_model.dart';

class LOGOHeaderScrollableContentWidget extends StatefulWidget {
  const LOGOHeaderScrollableContentWidget({
    super.key,
    required this.widgetChild,
  });

  final Widget Function()? widgetChild;

  @override
  State<LOGOHeaderScrollableContentWidget> createState() =>
      _LOGOHeaderScrollableContentWidgetState();
}

class _LOGOHeaderScrollableContentWidgetState
    extends State<LOGOHeaderScrollableContentWidget> {
  late LOGOHeaderScrollableContentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LOGOHeaderScrollableContentModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Align(
          alignment: AlignmentDirectional(0.0, 0.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.asset(
              'assets/images/___(1).png',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Align(
          alignment: AlignmentDirectional(0.0, 0.0),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Container(
                width: double.infinity,
                height: 160.0,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: Image.asset(
                      'assets/images/123.png',
                    ).image,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 10.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
