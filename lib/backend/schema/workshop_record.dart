import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class WorkshopRecord extends FirestoreRecord {
  WorkshopRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "Description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "Capacity" field.
  int? _capacity;
  int get capacity => _capacity ?? 0;
  bool hasCapacity() => _capacity != null;

  // "Location" field.
  String? _location;
  String get location => _location ?? '';
  bool hasLocation() => _location != null;

  // "locationURL" field.
  String? _locationURL;
  String get locationURL => _locationURL ?? '';
  bool hasLocationURL() => _locationURL != null;

  // "Price" field.
  double? _price;
  double get price => _price ?? 0.0;
  bool hasPrice() => _price != null;

  // "Gender" field.
  String? _gender;
  String get gender => _gender ?? '';
  bool hasGender() => _gender != null;

  // "PhotoURL" field.
  String? _photoURL;
  String get photoURL => _photoURL ?? '';
  bool hasPhotoURL() => _photoURL != null;

  // "Catogary" field.
  String? _catogary;
  String get catogary => _catogary ?? '';
  bool hasCatogary() => _catogary != null;

  // "Vendor" field.
  DocumentReference? _vendor;
  DocumentReference? get vendor => _vendor;
  bool hasVendor() => _vendor != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "Status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "Duration" field.
  double? _duration;
  double get duration => _duration ?? 0.0;
  bool hasDuration() => _duration != null;

  // "average_rating" field.
  double? _averageRating;
  double get averageRating => _averageRating ?? 0.0;
  bool hasAverageRating() => _averageRating != null;

  // "review_count" field.
  int? _reviewCount;
  int get reviewCount => _reviewCount ?? 0;
  bool hasReviewCount() => _reviewCount != null;

  // "has_available_sessions" field.
  bool? _hasAvailableSessions;
  bool get hasAvailableSessions => _hasAvailableSessions ?? false;
  bool hasHasAvailableSessions() => _hasAvailableSessions != null;

  // "Points" field.
  int? _points;
  int get points => _points ?? 0;
  bool hasPoints() => _points != null;

  // "workshopID" field.
  String? _workshopID;
  String get workshopID => _workshopID ?? '';
  bool hasWorkshopID() => _workshopID != null;

  void _initializeFields() {
    _name = snapshotData['Name'] as String?;
    _description = snapshotData['Description'] as String?;
    _capacity = castToType<int>(snapshotData['Capacity']);
    _location = snapshotData['Location'] as String?;
    _locationURL = snapshotData['locationURL'] as String?;
    _price = castToType<double>(snapshotData['Price']);
    _gender = snapshotData['Gender'] as String?;
    _photoURL = snapshotData['PhotoURL'] as String?;
    _catogary = snapshotData['Catogary'] as String?;
    _vendor = snapshotData['Vendor'] as DocumentReference?;
    _createdAt = snapshotData['created_at'] as DateTime?;
    _status = snapshotData['Status'] as String?;
    _duration = castToType<double>(snapshotData['Duration']);
    _averageRating = castToType<double>(snapshotData['average_rating']);
    _reviewCount = castToType<int>(snapshotData['review_count']);
    _hasAvailableSessions = snapshotData['has_available_sessions'] as bool?;
    _points = castToType<int>(snapshotData['Points']);
    _workshopID = snapshotData['workshopID'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Workshop');

  static Stream<WorkshopRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => WorkshopRecord.fromSnapshot(s));

  static Future<WorkshopRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => WorkshopRecord.fromSnapshot(s));

  static WorkshopRecord fromSnapshot(DocumentSnapshot snapshot) =>
      WorkshopRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static WorkshopRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      WorkshopRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'WorkshopRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is WorkshopRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createWorkshopRecordData({
  String? name,
  String? description,
  int? capacity,
  String? location,
  String? locationURL,
  double? price,
  String? gender,
  String? photoURL,
  String? catogary,
  DocumentReference? vendor,
  DateTime? createdAt,
  String? status,
  double? duration,
  double? averageRating,
  int? reviewCount,
  bool? hasAvailableSessions,
  int? points,
  String? workshopID,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Name': name,
      'Description': description,
      'Capacity': capacity,
      'Location': location,
      'locationURL': locationURL,
      'Price': price,
      'Gender': gender,
      'PhotoURL': photoURL,
      'Catogary': catogary,
      'Vendor': vendor,
      'created_at': createdAt,
      'Status': status,
      'Duration': duration,
      'average_rating': averageRating,
      'review_count': reviewCount,
      'has_available_sessions': hasAvailableSessions,
      'Points': points,
      'workshopID': workshopID,
    }.withoutNulls,
  );

  return firestoreData;
}

class WorkshopRecordDocumentEquality implements Equality<WorkshopRecord> {
  const WorkshopRecordDocumentEquality();

  @override
  bool equals(WorkshopRecord? e1, WorkshopRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.description == e2?.description &&
        e1?.capacity == e2?.capacity &&
        e1?.location == e2?.location &&
        e1?.locationURL == e2?.locationURL &&
        e1?.price == e2?.price &&
        e1?.gender == e2?.gender &&
        e1?.photoURL == e2?.photoURL &&
        e1?.catogary == e2?.catogary &&
        e1?.vendor == e2?.vendor &&
        e1?.createdAt == e2?.createdAt &&
        e1?.status == e2?.status &&
        e1?.duration == e2?.duration &&
        e1?.averageRating == e2?.averageRating &&
        e1?.reviewCount == e2?.reviewCount &&
        e1?.hasAvailableSessions == e2?.hasAvailableSessions &&
        e1?.points == e2?.points &&
        e1?.workshopID == e2?.workshopID;
  }

  @override
  int hash(WorkshopRecord? e) => const ListEquality().hash([
        e?.name,
        e?.description,
        e?.capacity,
        e?.location,
        e?.locationURL,
        e?.price,
        e?.gender,
        e?.photoURL,
        e?.catogary,
        e?.vendor,
        e?.createdAt,
        e?.status,
        e?.duration,
        e?.averageRating,
        e?.reviewCount,
        e?.hasAvailableSessions,
        e?.points,
        e?.workshopID
      ]);

  @override
  bool isValidKey(Object? o) => o is WorkshopRecord;
}
