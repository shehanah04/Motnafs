import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RequestRecord extends FirestoreRecord {
  RequestRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Topic" field.
  String? _topic;
  String get topic => _topic ?? '';
  bool hasTopic() => _topic != null;

  // "Content" field.
  String? _content;
  String get content => _content ?? '';
  bool hasContent() => _content != null;

  // "DateTime" field.
  DateTime? _dateTime;
  DateTime? get dateTime => _dateTime;
  bool hasDateTime() => _dateTime != null;

  // "Stauts" field.
  String? _stauts;
  String get stauts => _stauts ?? '';
  bool hasStauts() => _stauts != null;

  // "Admin" field.
  DocumentReference? _admin;
  DocumentReference? get admin => _admin;
  bool hasAdmin() => _admin != null;

  // "Sender" field.
  DocumentReference? _sender;
  DocumentReference? get sender => _sender;
  bool hasSender() => _sender != null;

  // "RequestType" field.
  String? _requestType;
  String get requestType => _requestType ?? '';
  bool hasRequestType() => _requestType != null;

  // "AdminResponse" field.
  String? _adminResponse;
  String get adminResponse => _adminResponse ?? '';
  bool hasAdminResponse() => _adminResponse != null;

  // "CommunityName" field.
  String? _communityName;
  String get communityName => _communityName ?? '';
  bool hasCommunityName() => _communityName != null;

  // "Description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "PhotoURL" field.
  String? _photoURL;
  String get photoURL => _photoURL ?? '';
  bool hasPhotoURL() => _photoURL != null;

  // "CategoryName" field.
  String? _categoryName;
  String get categoryName => _categoryName ?? '';
  bool hasCategoryName() => _categoryName != null;

  void _initializeFields() {
    _topic = snapshotData['Topic'] as String?;
    _content = snapshotData['Content'] as String?;
    _dateTime = snapshotData['DateTime'] as DateTime?;
    _stauts = snapshotData['Stauts'] as String?;
    _admin = snapshotData['Admin'] as DocumentReference?;
    _sender = snapshotData['Sender'] as DocumentReference?;
    _requestType = snapshotData['RequestType'] as String?;
    _adminResponse = snapshotData['AdminResponse'] as String?;
    _communityName = snapshotData['CommunityName'] as String?;
    _description = snapshotData['Description'] as String?;
    _photoURL = snapshotData['PhotoURL'] as String?;
    _categoryName = snapshotData['CategoryName'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Request');

  static Stream<RequestRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RequestRecord.fromSnapshot(s));

  static Future<RequestRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => RequestRecord.fromSnapshot(s));

  static RequestRecord fromSnapshot(DocumentSnapshot snapshot) =>
      RequestRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RequestRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RequestRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RequestRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RequestRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createRequestRecordData({
  String? topic,
  String? content,
  DateTime? dateTime,
  String? stauts,
  DocumentReference? admin,
  DocumentReference? sender,
  String? requestType,
  String? adminResponse,
  String? communityName,
  String? description,
  String? photoURL,
  String? categoryName,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Topic': topic,
      'Content': content,
      'DateTime': dateTime,
      'Stauts': stauts,
      'Admin': admin,
      'Sender': sender,
      'RequestType': requestType,
      'AdminResponse': adminResponse,
      'CommunityName': communityName,
      'Description': description,
      'PhotoURL': photoURL,
      'CategoryName': categoryName,
    }.withoutNulls,
  );

  return firestoreData;
}

class RequestRecordDocumentEquality implements Equality<RequestRecord> {
  const RequestRecordDocumentEquality();

  @override
  bool equals(RequestRecord? e1, RequestRecord? e2) {
    return e1?.topic == e2?.topic &&
        e1?.content == e2?.content &&
        e1?.dateTime == e2?.dateTime &&
        e1?.stauts == e2?.stauts &&
        e1?.admin == e2?.admin &&
        e1?.sender == e2?.sender &&
        e1?.requestType == e2?.requestType &&
        e1?.adminResponse == e2?.adminResponse &&
        e1?.communityName == e2?.communityName &&
        e1?.description == e2?.description &&
        e1?.photoURL == e2?.photoURL &&
        e1?.categoryName == e2?.categoryName;
  }

  @override
  int hash(RequestRecord? e) => const ListEquality().hash([
        e?.topic,
        e?.content,
        e?.dateTime,
        e?.stauts,
        e?.admin,
        e?.sender,
        e?.requestType,
        e?.adminResponse,
        e?.communityName,
        e?.description,
        e?.photoURL,
        e?.categoryName
      ]);

  @override
  bool isValidKey(Object? o) => o is RequestRecord;
}
