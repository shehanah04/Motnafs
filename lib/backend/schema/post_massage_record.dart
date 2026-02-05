import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PostMassageRecord extends FirestoreRecord {
  PostMassageRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Content" field.
  String? _content;
  String get content => _content ?? '';
  bool hasContent() => _content != null;

  // "DateTime" field.
  DateTime? _dateTime;
  DateTime? get dateTime => _dateTime;
  bool hasDateTime() => _dateTime != null;

  // "Hobbyist" field.
  DocumentReference? _hobbyist;
  DocumentReference? get hobbyist => _hobbyist;
  bool hasHobbyist() => _hobbyist != null;

  // "Community" field.
  DocumentReference? _community;
  DocumentReference? get community => _community;
  bool hasCommunity() => _community != null;

  void _initializeFields() {
    _content = snapshotData['Content'] as String?;
    _dateTime = snapshotData['DateTime'] as DateTime?;
    _hobbyist = snapshotData['Hobbyist'] as DocumentReference?;
    _community = snapshotData['Community'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('PostMassage');

  static Stream<PostMassageRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PostMassageRecord.fromSnapshot(s));

  static Future<PostMassageRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PostMassageRecord.fromSnapshot(s));

  static PostMassageRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PostMassageRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PostMassageRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PostMassageRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PostMassageRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PostMassageRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPostMassageRecordData({
  String? content,
  DateTime? dateTime,
  DocumentReference? hobbyist,
  DocumentReference? community,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Content': content,
      'DateTime': dateTime,
      'Hobbyist': hobbyist,
      'Community': community,
    }.withoutNulls,
  );

  return firestoreData;
}

class PostMassageRecordDocumentEquality implements Equality<PostMassageRecord> {
  const PostMassageRecordDocumentEquality();

  @override
  bool equals(PostMassageRecord? e1, PostMassageRecord? e2) {
    return e1?.content == e2?.content &&
        e1?.dateTime == e2?.dateTime &&
        e1?.hobbyist == e2?.hobbyist &&
        e1?.community == e2?.community;
  }

  @override
  int hash(PostMassageRecord? e) => const ListEquality()
      .hash([e?.content, e?.dateTime, e?.hobbyist, e?.community]);

  @override
  bool isValidKey(Object? o) => o is PostMassageRecord;
}
