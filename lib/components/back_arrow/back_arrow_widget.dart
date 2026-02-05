import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'back_arrow_model.dart';
export 'back_arrow_model.dart';

class BackArrowWidget extends StatefulWidget {
  const BackArrowWidget({super.key});

  @override
  State<BackArrowWidget> createState() => _BackArrowWidgetState();
}

class _BackArrowWidgetState extends State<BackArrowWidget> {
  late BackArrowModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BackArrowModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(-1.0, 0.0),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 12.0, 12.0),
        child: FlutterFlowIconButton(
          borderColor: Color(0xFFB7BDA1),
          borderRadius: 100.0,
          borderWidth: 3.0,
          buttonSize: 50.0,
          fillColor: Color(0x79FCFFF9),
          icon: Icon(
            Icons.arrow_back_ios_sharp,
            color: FlutterFlowTheme.of(context).info,
            size: 24.0,
          ),
          onPressed: () async {
            context.safePop();
          },
        ),
      ),
    );
  }
}
