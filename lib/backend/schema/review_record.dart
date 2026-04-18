import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReviewRecord extends FirestoreRecord {
  ReviewRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Content" field.
  String? _content;
  String get content => _content ?? '';
  bool hasContent() => _content != null;

  // "Hobbyist" field.
  DocumentReference? _hobbyist;
  DocumentReference? get hobbyist => _hobbyist;
  bool hasHobbyist() => _hobbyist != null;

  // "Session" field.
  DocumentReference? _session;
  DocumentReference? get session => _session;
  bool hasSession() => _session != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "rating" field.
  int? _rating;
  int get rating => _rating ?? 0;
  bool hasRating() => _rating != null;

  // "workshop_ref" field.
  DocumentReference? _workshopRef;
  DocumentReference? get workshopRef => _workshopRef;
  bool hasWorkshopRef() => _workshopRef != null;

  void _initializeFields() {
    _content = snapshotData['Content'] as String?;
    _hobbyist = snapshotData['Hobbyist'] as DocumentReference?;
    _session = snapshotData['Session'] as DocumentReference?;
    _createdAt = snapshotData['created_at'] as DateTime?;
    _rating = castToType<int>(snapshotData['rating']);
    _workshopRef = snapshotData['workshop_ref'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Review');

  static Stream<ReviewRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ReviewRecord.fromSnapshot(s));

  static Future<ReviewRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ReviewRecord.fromSnapshot(s));

  static ReviewRecord fromSnapshot(DocumentSnapshot snapshot) => ReviewRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ReviewRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReviewRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ReviewRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ReviewRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createReviewRecordData({
  String? content,
  DocumentReference? hobbyist,
  DocumentReference? session,
  DateTime? createdAt,
  int? rating,
  DocumentReference? workshopRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Content': content,
      'Hobbyist': hobbyist,
      'Session': session,
      'created_at': createdAt,
      'rating': rating,
      'workshop_ref': workshopRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReviewRecordDocumentEquality implements Equality<ReviewRecord> {
  const ReviewRecordDocumentEquality();

  @override
  bool equals(ReviewRecord? e1, ReviewRecord? e2) {
    return e1?.content == e2?.content &&
        e1?.hobbyist == e2?.hobbyist &&
        e1?.session == e2?.session &&
        e1?.createdAt == e2?.createdAt &&
        e1?.rating == e2?.rating &&
        e1?.workshopRef == e2?.workshopRef;
  }

  @override
  int hash(ReviewRecord? e) => const ListEquality().hash([
        e?.content,
        e?.hobbyist,
        e?.session,
        e?.createdAt,
        e?.rating,
        e?.workshopRef
      ]);

  @override
  bool isValidKey(Object? o) => o is ReviewRecord;
}
