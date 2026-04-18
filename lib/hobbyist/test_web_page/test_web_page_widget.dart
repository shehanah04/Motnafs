import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_web_view.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'test_web_page_model.dart';
export 'test_web_page_model.dart';

class TestWebPageWidget extends StatefulWidget {
  const TestWebPageWidget({
    super.key,
    String? testURL,
    required this.testID,
  }) : this.testURL = testURL ?? '';

  final String testURL;
  final String? testID;

  static String routeName = 'TestWebPage';
  static String routePath = '/testWebPage';

  @override
  State<TestWebPageWidget> createState() => _TestWebPageWidgetState();
}

class _TestWebPageWidgetState extends State<TestWebPageWidget> {
  late TestWebPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TestWebPageModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<HobbyistRecord>>(
      stream: queryHobbyistRecord(
        queryBuilder: (hobbyistRecord) => hobbyistRecord.where(
          'UID',
          isEqualTo: currentUserUid,
        ),
        singleRecord: true,
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: SizedBox(
                width: 30.0,
                height: 30.0,
                child: SpinKitFoldingCube(
                  color: Color(0x6293B2A0),
                  size: 30.0,
                ),
              ),
            ),
          );
        }
        List<HobbyistRecord> testWebPageHobbyistRecordList = snapshot.data!;
        // Return an empty Container when the item does not exist.
        if (snapshot.data!.isEmpty) {
          return Container();
        }
        final testWebPageHobbyistRecord =
            testWebPageHobbyistRecordList.isNotEmpty
                ? testWebPageHobbyistRecordList.first
                : null;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Stack(
              children: [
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
                              'assets/images/1234.png',
                            ).image,
                          ),
                        ),
                        child: Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 10.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(-1.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 12.0, 12.0),
                                    child: FlutterFlowIconButton(
                                      borderColor: Color(0xFFB7BDA1),
                                      borderRadius: 100.0,
                                      borderWidth: 3.0,
                                      buttonSize: 50.0,
                                      fillColor: Color(0x79FCFFF9),
                                      icon: Icon(
                                        Icons.arrow_back_ios_sharp,
                                        color:
                                            FlutterFlowTheme.of(context).info,
                                        size: 24.0,
                                      ),
                                      onPressed: () async {
                                        _model.apiResulto08 =
                                            await PersonalityTestaAPIGroup
                                                .getResultCall
                                                .call(
                                          testId: widget.testID,
                                        );

                                        if ((_model.apiResulto08?.succeeded ??
                                                true) &&
                                            (getJsonField(
                                                  (_model.apiResulto08
                                                          ?.jsonBody ??
                                                      ''),
                                                  r'''$.data.prediction''',
                                                ) !=
                                                null)) {
                                          await testWebPageHobbyistRecord!
                                              .reference
                                              .update(createHobbyistRecordData(
                                            personalityType: getJsonField(
                                              (_model.apiResulto08?.jsonBody ??
                                                  ''),
                                              r'''$.data.prediction''',
                                            ).toString(),
                                          ));

                                          context.pushNamed(
                                              HobbyistProfilePageWidget
                                                  .routeName);
                                        } else {
                                          context.safePop();
                                        }

                                        safeSetState(() {});
                                      },
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        50.0, 0.0, 60.0, 0.0),
                                    child: Text(
                                      'اختبار الشخـصـيـة',
                                      textAlign: TextAlign.center,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: Colors.white,
                                            fontSize: 28.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Flex(
                                direction: Axis.vertical,
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  FlutterFlowWebView(
                                    content: widget.testURL,
                                    bypass: true,
                                    width: 402.0,
                                    height: MediaQuery.sizeOf(context).height *
                                        0.83,
                                    verticalScroll: true,
                                    horizontalScroll: false,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
