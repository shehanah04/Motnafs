import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'delete_sessions_model.dart';
export 'delete_sessions_model.dart';

class DeleteSessionsWidget extends StatefulWidget {
  const DeleteSessionsWidget({
    super.key,
    required this.workshopRef,
  });

  final DocumentReference? workshopRef;

  @override
  State<DeleteSessionsWidget> createState() => _DeleteSessionsWidgetState();
}

class _DeleteSessionsWidgetState extends State<DeleteSessionsWidget> {
  late DeleteSessionsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DeleteSessionsModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(10.0, 10.0, 10.0, 10.0),
      child: Container(
        width: 304.96,
        height: 381.1,
        decoration: BoxDecoration(
          color: Color(0xFFFDF8F3),
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 15.0, 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'اختر الجلسة المراد حذفها :',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: Color(0xFF505242),
                          fontSize: 16.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ],
              ),
            ),
            StreamBuilder<List<SessionsRecord>>(
              stream: querySessionsRecord(
                queryBuilder: (sessionsRecord) => sessionsRecord
                    .where(
                      'workshop_ref',
                      isEqualTo: widget.workshopRef,
                    )
                    .where(
                      'status',
                      isEqualTo: 'Active' != '' ? 'Active' : null,
                    ),
              ),
              builder: (context, snapshot) {
                // Customize what your widget looks like when it's loading.
                if (!snapshot.hasData) {
                  return Center(
                    child: SizedBox(
                      width: 30.0,
                      height: 30.0,
                      child: SpinKitFoldingCube(
                        color: Color(0x6293B2A0),
                        size: 30.0,
                      ),
                    ),
                  );
                }
                List<SessionsRecord> listViewSessionsRecordList =
                    snapshot.data!;

                return ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemCount: listViewSessionsRecordList.length,
                  itemBuilder: (context, listViewIndex) {
                    final listViewSessionsRecord =
                        listViewSessionsRecordList[listViewIndex];
                    return InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        if (_model.sessions
                            .contains(listViewSessionsRecord.reference)) {
                          _model.removeFromSessions(
                              listViewSessionsRecord.reference);
                          safeSetState(() {});
                        } else {
                          _model
                              .addToSessions(listViewSessionsRecord.reference);
                          safeSetState(() {});
                        }
                      },
                      child: Container(
                        width: 100.0,
                        height: 63.06,
                        decoration: BoxDecoration(
                          color: _model.sessions
                                  .contains(listViewSessionsRecord.reference)
                              ? Color(0xFFBDC1B8)
                              : Color(0xFFFDF8F3),
                        ),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 15.0, 0.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                dateTimeFormat(
                                  "MMMMEEEEd",
                                  listViewSessionsRecord.startTime!,
                                  locale:
                                      FFLocalizations.of(context).languageCode,
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Align(
                    alignment: AlignmentDirectional(0.0, 0.8),
                    child: FFButtonWidget(
                      onPressed: () async {
                        if (_model.sessions.length > 0) {
                          for (int loop1Index = 0;
                              loop1Index < _model.sessions.length;
                              loop1Index++) {
                            final currentLoop1Item =
                                _model.sessions[loop1Index];

                            await currentLoop1Item
                                .update(createSessionsRecordData(
                              status: 'Canceled',
                            ));
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'الرجاء اختيار جلسة أولاً',
                                style: TextStyle(
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                ),
                              ),
                              duration: Duration(milliseconds: 4000),
                              backgroundColor:
                                  FlutterFlowTheme.of(context).secondary,
                            ),
                          );
                        }

                        _model.canceledSessions = await querySessionsRecordOnce(
                          queryBuilder: (sessionsRecord) => sessionsRecord
                              .where(
                                'workshop_ref',
                                isEqualTo: widget.workshopRef,
                              )
                              .where(
                                'status',
                                isEqualTo: 'Canceled',
                              ),
                        );
                        _model.allSessions = await querySessionsRecordOnce(
                          queryBuilder: (sessionsRecord) =>
                              sessionsRecord.where(
                            'workshop_ref',
                            isEqualTo: widget.workshopRef,
                          ),
                        );
                        if (_model.canceledSessions?.length ==
                            _model.allSessions?.length) {
                          await widget.workshopRef!
                              .update(createWorkshopRecordData(
                            status: 'Canceled',
                          ));
                        }

                        safeSetState(() {});
                      },
                      text: 'حذف',
                      options: FFButtonOptions(
                        width: 100.0,
                        height: 35.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 10.0, 16.0, 10.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: Color(0xFFA73A40),
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  font: GoogleFonts.signika(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: Color(0xFFFBF9F9),
                                  fontSize: 17.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                        elevation: 0.0,
                        borderRadius: BorderRadius.circular(18.0),
                      ),
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional(0.0, 1.0),
                    child: FFButtonWidget(
                      onPressed: () async {
                        context.safePop();
                      },
                      text: 'العودة',
                      options: FFButtonOptions(
                        width: 100.0,
                        height: 35.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: Color(0xFFBDC1B8),
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                        elevation: 0.0,
                        borderRadius: BorderRadius.circular(18.0),
                      ),
                    ),
                  ),
                ].divide(SizedBox(width: 20.0)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
