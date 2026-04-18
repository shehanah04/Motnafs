import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PaymentRecord extends FirestoreRecord {
  PaymentRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "Amount" field.
  double? _amount;
  double get amount => _amount ?? 0.0;
  bool hasAmount() => _amount != null;

  // "Method" field.
  String? _method;
  String get method => _method ?? '';
  bool hasMethod() => _method != null;

  // "Booking" field.
  DocumentReference? _booking;
  DocumentReference? get booking => _booking;
  bool hasBooking() => _booking != null;

  // "Points" field.
  int? _points;
  int get points => _points ?? 0;
  bool hasPoints() => _points != null;

  void _initializeFields() {
    _status = snapshotData['Status'] as String?;
    _amount = castToType<double>(snapshotData['Amount']);
    _method = snapshotData['Method'] as String?;
    _booking = snapshotData['Booking'] as DocumentReference?;
    _points = castToType<int>(snapshotData['Points']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Payment');

  static Stream<PaymentRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PaymentRecord.fromSnapshot(s));

  static Future<PaymentRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PaymentRecord.fromSnapshot(s));

  static PaymentRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PaymentRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PaymentRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PaymentRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PaymentRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PaymentRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPaymentRecordData({
  String? status,
  double? amount,
  String? method,
  DocumentReference? booking,
  int? points,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Status': status,
      'Amount': amount,
      'Method': method,
      'Booking': booking,
      'Points': points,
    }.withoutNulls,
  );

  return firestoreData;
}

class PaymentRecordDocumentEquality implements Equality<PaymentRecord> {
  const PaymentRecordDocumentEquality();

  @override
  bool equals(PaymentRecord? e1, PaymentRecord? e2) {
    return e1?.status == e2?.status &&
        e1?.amount == e2?.amount &&
        e1?.method == e2?.method &&
        e1?.booking == e2?.booking &&
        e1?.points == e2?.points;
  }

  @override
  int hash(PaymentRecord? e) => const ListEquality()
      .hash([e?.status, e?.amount, e?.method, e?.booking, e?.points]);

  @override
  bool isValidKey(Object? o) => o is PaymentRecord;
}
