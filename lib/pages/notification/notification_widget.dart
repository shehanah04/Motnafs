import '/backend/backend.dart';
import '/components/no_notification_found/no_notification_found_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'notification_model.dart';
export 'notification_model.dart';

class NotificationWidget extends StatefulWidget {
  const NotificationWidget({
    super.key,
    required this.userRef,
  });

  final String? userRef;

  static String routeName = 'notification';
  static String routePath = '/notification';

  @override
  State<NotificationWidget> createState() => _NotificationWidgetState();
}

class _NotificationWidgetState extends State<NotificationWidget> {
  late NotificationModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NotificationModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.hobbyist = await queryHobbyistRecordOnce(
        queryBuilder: (hobbyistRecord) => hobbyistRecord.where(
          'UID',
          isEqualTo: widget.userRef,
        ),
        singleRecord: true,
      ).then((s) => s.firstOrNull);
      if (!(_model.hobbyist != null)) {
        _model.vendor = await queryVendorRecordOnce(
          queryBuilder: (vendorRecord) => vendorRecord.where(
            'UID',
            isEqualTo: widget.userRef,
          ),
          singleRecord: true,
        ).then((s) => s.firstOrNull);
      }
    });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFF1F4F8),
        body: Stack(
          children: [
            Align(
              alignment: AlignmentDirectional(0.0, 0.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.asset(
                  'assets/images/bg2.png',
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
                          'assets/images/1234.png',
                        ).image,
                      ),
                    ),
                    child: Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 10.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                    color: FlutterFlowTheme.of(context).info,
                                    size: 24.0,
                                  ),
                                  onPressed: () async {
                                    context.safePop();
                                  },
                                ),
                              ),
                            ),
                            Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Text(
                                'الإشعارات',
                                textAlign: TextAlign.center,
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color: Colors.white,
                                      fontSize: 28.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                            ),
                            Opacity(
                              opacity: 0.0,
                              child: Align(
                                alignment: AlignmentDirectional(1.0, 0.0),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      12.0, 0.0, 0.0, 12.0),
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
                                    onPressed: () {
                                      print('IconButton pressed ...');
                                    },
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
                      primary: false,
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          StreamBuilder<List<NotificationsRecord>>(
                            stream: queryNotificationsRecord(
                              queryBuilder: (notificationsRecord) =>
                                  notificationsRecord
                                      .where(
                                        'recipient_ref',
                                        isEqualTo: widget.userRef,
                                      )
                                      .orderBy('created_at', descending: true),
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
                              List<NotificationsRecord>
                                  listViewNotificationsRecordList =
                                  snapshot.data!;
                              if (listViewNotificationsRecordList.isEmpty) {
                                return Center(
                                  child: NoNotificationFoundWidget(),
                                );
                              }

                              return ListView.separated(
                                padding: EdgeInsets.fromLTRB(
                                  0,
                                  10.0,
                                  0,
                                  10.0,
                                ),
                                shrinkWrap: true,
                                scrollDirection: Axis.vertical,
                                itemCount:
                                    listViewNotificationsRecordList.length,
                                separatorBuilder: (_, __) =>
                                    SizedBox(height: 15.0),
                                itemBuilder: (context, listViewIndex) {
                                  final listViewNotificationsRecord =
                                      listViewNotificationsRecordList[
                                          listViewIndex];
                                  return Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    child: InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        await listViewNotificationsRecord
                                            .reference
                                            .update(
                                                createNotificationsRecordData(
                                          isRead: true,
                                        ));
                                        if ((listViewNotificationsRecord.type ==
                                                'support') ||
                                            (listViewNotificationsRecord.type ==
                                                'communityRejected')) {
                                          context.pushNamed(
                                            SupportPageWidget.routeName,
                                            queryParameters: {
                                              'userRef': serializeParam(
                                                listViewNotificationsRecord
                                                    .recipientRef,
                                                ParamType.String,
                                              ),
                                            }.withoutNulls,
                                          );
                                        } else {
                                          if (listViewNotificationsRecord
                                                  .type ==
                                              'communityApproved') {
                                            context.pushNamed(
                                              CommunitiesCategoryWidget
                                                  .routeName,
                                              queryParameters: {
                                                'tabIndex': serializeParam(
                                                  1,
                                                  ParamType.int,
                                                ),
                                              }.withoutNulls,
                                            );
                                          } else {
                                            if (listViewNotificationsRecord
                                                    .type ==
                                                'cancel') {
                                              context.pushNamed(
                                                HobbyistBookingsPageWidget
                                                    .routeName,
                                                queryParameters: {
                                                  'tabIndex': serializeParam(
                                                    1,
                                                    ParamType.int,
                                                  ),
                                                }.withoutNulls,
                                              );
                                            } else {
                                              if (listViewNotificationsRecord
                                                      .type ==
                                                  'license') {
                                                context.pushNamed(
                                                    VendorEditLicenseWidget
                                                        .routeName);
                                              } else {
                                                if (listViewNotificationsRecord
                                                        .type ==
                                                    'reminder') {
                                                  context.pushNamed(
                                                    HobbyistBookingsPageWidget
                                                        .routeName,
                                                    queryParameters: {
                                                      'tabIndex':
                                                          serializeParam(
                                                        0,
                                                        ParamType.int,
                                                      ),
                                                    }.withoutNulls,
                                                  );
                                                } else {
                                                  if (listViewNotificationsRecord
                                                          .type ==
                                                      'point') {
                                                    context.pushNamed(
                                                        HobbyistProfilePageWidget
                                                            .routeName);
                                                  }
                                                }
                                              }
                                            }
                                          }
                                        }
                                      },
                                      child: Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: Color(0x90A1A9A3),
                                          boxShadow: [
                                            BoxShadow(
                                              blurRadius: 1.0,
                                              color: Color(0x33000000),
                                              offset: Offset(3.0, 0.0),
                                              spreadRadius: 2.0,
                                            )
                                          ],
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                          border: Border.all(
                                            color: Color(0xFF747E7D),
                                            width: 1.0,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(5.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Container(
                                                width: 40.0,
                                                height: 40.0,
                                                decoration: BoxDecoration(
                                                  color: Color(0x81747E7D),
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                    color: Color(0xFF747E7D),
                                                    width: 2.0,
                                                  ),
                                                ),
                                                child: Builder(
                                                  builder: (context) {
                                                    if (listViewNotificationsRecord
                                                            .type ==
                                                        'support') {
                                                      return Icon(
                                                        Icons.support_agent,
                                                        color:
                                                            Color(0xFF38403F),
                                                        size: 30.0,
                                                      );
                                                    } else if (listViewNotificationsRecord
                                                            .type ==
                                                        'communityApproved') {
                                                      return Icon(
                                                        Icons.auto_awesome,
                                                        color:
                                                            Color(0xFF38403F),
                                                        size: 30.0,
                                                      );
                                                    } else if ((listViewNotificationsRecord
                                                                .type ==
                                                            'cancel') ||
                                                        (listViewNotificationsRecord
                                                                .type ==
                                                            'communityRejected')) {
                                                      return Icon(
                                                        Icons
                                                            .event_busy_rounded,
                                                        color:
                                                            Color(0xFF38403F),
                                                        size: 30.0,
                                                      );
                                                    } else if (listViewNotificationsRecord
                                                            .type ==
                                                        'reminder') {
                                                      return Icon(
                                                        Icons.event_available,
                                                        color:
                                                            Color(0xFF38403F),
                                                        size: 30.0,
                                                      );
                                                    } else if (listViewNotificationsRecord
                                                            .type ==
                                                        'point') {
                                                      return Icon(
                                                        Icons.celebration,
                                                        color:
                                                            Color(0xFF38403F),
                                                        size: 30.0,
                                                      );
                                                    } else if (listViewNotificationsRecord
                                                            .type ==
                                                        'license') {
                                                      return Icon(
                                                        Icons.pending_actions,
                                                        color:
                                                            Color(0xFF38403F),
                                                        size: 30.0,
                                                      );
                                                    } else {
                                                      return Icon(
                                                        Icons.pending_actions,
                                                        color:
                                                            Color(0xFF38403F),
                                                        size: 30.0,
                                                      );
                                                    }
                                                  },
                                                ),
                                              ),
                                              Expanded(
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          8.0, 0.0, 4.0, 0.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceAround,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Text(
                                                            listViewNotificationsRecord
                                                                .title,
                                                            maxLines: 1,
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyLarge
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .interTight(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyLarge
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Color(
                                                                      0xFF2A2F2E),
                                                                  fontSize:
                                                                      16.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                          if (listViewNotificationsRecord
                                                                  .isRead ==
                                                              false)
                                                            Icon(
                                                              Icons
                                                                  .circle_sharp,
                                                              color: Color(
                                                                  0xFF6B1C20),
                                                              size: 10.0,
                                                            ),
                                                        ],
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    1.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Text(
                                                          listViewNotificationsRecord
                                                              .body,
                                                          maxLines: 2,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xDF2A2F2E),
                                                                fontSize: 14.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                                lineHeight: 1.2,
                                                              ),
                                                        ),
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        4.0,
                                                                        2.0,
                                                                        0.0,
                                                                        4.0),
                                                            child: FaIcon(
                                                              FontAwesomeIcons
                                                                  .solidClock,
                                                              color: Color(
                                                                  0xFF3D4252),
                                                              size: 12.0,
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        2.0,
                                                                        0.0,
                                                                        4.0),
                                                            child: Text(
                                                              dateTimeFormat(
                                                                "d/M/y",
                                                                listViewNotificationsRecord
                                                                    .createdAt!,
                                                                locale: FFLocalizations.of(
                                                                        context)
                                                                    .languageCode,
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .labelSmall
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelSmall
                                                                          .fontStyle,
                                                                    ),
                                                                    color: Color(
                                                                        0xFF606A85),
                                                                    fontSize:
                                                                        12.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              Align(
                                                alignment: AlignmentDirectional(
                                                    0.0, 1.0),
                                                child: Icon(
                                                  Icons.arrow_forward_ios,
                                                  color: Color(0xFF38403F),
                                                  size: 20.0,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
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
  }
}
