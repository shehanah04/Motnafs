import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'delete_sessions_widget.dart' show DeleteSessionsWidget;
import 'package:flutter/material.dart';

class DeleteSessionsModel extends FlutterFlowModel<DeleteSessionsWidget> {
  ///  Local state fields for this component.

  List<DocumentReference> sessions = [];
  void addToSessions(DocumentReference item) => sessions.add(item);
  void removeFromSessions(DocumentReference item) => sessions.remove(item);
  void removeAtIndexFromSessions(int index) => sessions.removeAt(index);
  void insertAtIndexInSessions(int index, DocumentReference item) =>
      sessions.insert(index, item);
  void updateSessionsAtIndex(int index, Function(DocumentReference) updateFn) =>
      sessions[index] = updateFn(sessions[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<SessionsRecord>? canceledSessions;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<SessionsRecord>? allSessions;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
