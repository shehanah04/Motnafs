import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SessionsRecord extends FirestoreRecord {
  SessionsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "workshop_ref" field.
  DocumentReference? _workshopRef;
  DocumentReference? get workshopRef => _workshopRef;
  bool hasWorkshopRef() => _workshopRef != null;

  // "start_time" field.
  DateTime? _startTime;
  DateTime? get startTime => _startTime;
  bool hasStartTime() => _startTime != null;

  // "end_time" field.
  DateTime? _endTime;
  DateTime? get endTime => _endTime;
  bool hasEndTime() => _endTime != null;

  // "attendees" field.
  List<DocumentReference>? _attendees;
  List<DocumentReference> get attendees => _attendees ?? const [];
  bool hasAttendees() => _attendees != null;

  // "status" field.
  String? _status;

  /// Active or Canceled
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "sessionID" field.
  String? _sessionID;
  String get sessionID => _sessionID ?? '';
  bool hasSessionID() => _sessionID != null;

  void _initializeFields() {
    _workshopRef = snapshotData['workshop_ref'] as DocumentReference?;
    _startTime = snapshotData['start_time'] as DateTime?;
    _endTime = snapshotData['end_time'] as DateTime?;
    _attendees = getDataList(snapshotData['attendees']);
    _status = snapshotData['status'] as String?;
    _sessionID = snapshotData['sessionID'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Sessions');

  static Stream<SessionsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SessionsRecord.fromSnapshot(s));

  static Future<SessionsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SessionsRecord.fromSnapshot(s));

  static SessionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SessionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SessionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SessionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SessionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SessionsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSessionsRecordData({
  DocumentReference? workshopRef,
  DateTime? startTime,
  DateTime? endTime,
  String? status,
  String? sessionID,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'workshop_ref': workshopRef,
      'start_time': startTime,
      'end_time': endTime,
      'status': status,
      'sessionID': sessionID,
    }.withoutNulls,
  );

  return firestoreData;
}

class SessionsRecordDocumentEquality implements Equality<SessionsRecord> {
  const SessionsRecordDocumentEquality();

  @override
  bool equals(SessionsRecord? e1, SessionsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.workshopRef == e2?.workshopRef &&
        e1?.startTime == e2?.startTime &&
        e1?.endTime == e2?.endTime &&
        listEquality.equals(e1?.attendees, e2?.attendees) &&
        e1?.status == e2?.status &&
        e1?.sessionID == e2?.sessionID;
  }

  @override
  int hash(SessionsRecord? e) => const ListEquality().hash([
        e?.workshopRef,
        e?.startTime,
        e?.endTime,
        e?.attendees,
        e?.status,
        e?.sessionID
      ]);

  @override
  bool isValidKey(Object? o) => o is SessionsRecord;
}
