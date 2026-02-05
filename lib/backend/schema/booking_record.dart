import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BookingRecord extends FirestoreRecord {
  BookingRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "DateTime" field.
  DateTime? _dateTime;
  DateTime? get dateTime => _dateTime;
  bool hasDateTime() => _dateTime != null;

  // "Hobbyist" field.
  DocumentReference? _hobbyist;
  DocumentReference? get hobbyist => _hobbyist;
  bool hasHobbyist() => _hobbyist != null;

  // "Workshop" field.
  DocumentReference? _workshop;
  DocumentReference? get workshop => _workshop;
  bool hasWorkshop() => _workshop != null;

  // "Status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  void _initializeFields() {
    _dateTime = snapshotData['DateTime'] as DateTime?;
    _hobbyist = snapshotData['Hobbyist'] as DocumentReference?;
    _workshop = snapshotData['Workshop'] as DocumentReference?;
    _status = snapshotData['Status'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Booking');

  static Stream<BookingRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => BookingRecord.fromSnapshot(s));

  static Future<BookingRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => BookingRecord.fromSnapshot(s));

  static BookingRecord fromSnapshot(DocumentSnapshot snapshot) =>
      BookingRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static BookingRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      BookingRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'BookingRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is BookingRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createBookingRecordData({
  DateTime? dateTime,
  DocumentReference? hobbyist,
  DocumentReference? workshop,
  String? status,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'DateTime': dateTime,
      'Hobbyist': hobbyist,
      'Workshop': workshop,
      'Status': status,
    }.withoutNulls,
  );

  return firestoreData;
}

class BookingRecordDocumentEquality implements Equality<BookingRecord> {
  const BookingRecordDocumentEquality();

  @override
  bool equals(BookingRecord? e1, BookingRecord? e2) {
    return e1?.dateTime == e2?.dateTime &&
        e1?.hobbyist == e2?.hobbyist &&
        e1?.workshop == e2?.workshop &&
        e1?.status == e2?.status;
  }

  @override
  int hash(BookingRecord? e) => const ListEquality()
      .hash([e?.dateTime, e?.hobbyist, e?.workshop, e?.status]);

  @override
  bool isValidKey(Object? o) => o is BookingRecord;
}
