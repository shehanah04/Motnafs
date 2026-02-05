import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class JoinRecord extends FirestoreRecord {
  JoinRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Hobbyist" field.
  DocumentReference? _hobbyist;
  DocumentReference? get hobbyist => _hobbyist;
  bool hasHobbyist() => _hobbyist != null;

  // "Commuunity" field.
  DocumentReference? _commuunity;
  DocumentReference? get commuunity => _commuunity;
  bool hasCommuunity() => _commuunity != null;

  void _initializeFields() {
    _hobbyist = snapshotData['Hobbyist'] as DocumentReference?;
    _commuunity = snapshotData['Commuunity'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Join');

  static Stream<JoinRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => JoinRecord.fromSnapshot(s));

  static Future<JoinRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => JoinRecord.fromSnapshot(s));

  static JoinRecord fromSnapshot(DocumentSnapshot snapshot) => JoinRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static JoinRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      JoinRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'JoinRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is JoinRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createJoinRecordData({
  DocumentReference? hobbyist,
  DocumentReference? commuunity,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Hobbyist': hobbyist,
      'Commuunity': commuunity,
    }.withoutNulls,
  );

  return firestoreData;
}

class JoinRecordDocumentEquality implements Equality<JoinRecord> {
  const JoinRecordDocumentEquality();

  @override
  bool equals(JoinRecord? e1, JoinRecord? e2) {
    return e1?.hobbyist == e2?.hobbyist && e1?.commuunity == e2?.commuunity;
  }

  @override
  int hash(JoinRecord? e) =>
      const ListEquality().hash([e?.hobbyist, e?.commuunity]);

  @override
  bool isValidKey(Object? o) => o is JoinRecord;
}
