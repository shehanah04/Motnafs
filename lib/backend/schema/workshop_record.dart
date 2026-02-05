import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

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

  // "Duration" field.
  double? _duration;
  double get duration => _duration ?? 0.0;
  bool hasDuration() => _duration != null;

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

  // "Sessions" field.
  List<DateTime>? _sessions;
  List<DateTime> get sessions => _sessions ?? const [];
  bool hasSessions() => _sessions != null;

  // "Vendor" field.
  DocumentReference? _vendor;
  DocumentReference? get vendor => _vendor;
  bool hasVendor() => _vendor != null;

  // "points" field.
  double? _points;
  double get points => _points ?? 0.0;
  bool hasPoints() => _points != null;

  void _initializeFields() {
    _name = snapshotData['Name'] as String?;
    _description = snapshotData['Description'] as String?;
    _capacity = castToType<int>(snapshotData['Capacity']);
    _location = snapshotData['Location'] as String?;
    _locationURL = snapshotData['locationURL'] as String?;
    _price = castToType<double>(snapshotData['Price']);
    _duration = castToType<double>(snapshotData['Duration']);
    _gender = snapshotData['Gender'] as String?;
    _photoURL = snapshotData['PhotoURL'] as String?;
    _catogary = snapshotData['Catogary'] as String?;
    _sessions = getDataList(snapshotData['Sessions']);
    _vendor = snapshotData['Vendor'] as DocumentReference?;
    _points = castToType<double>(snapshotData['points']);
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
  double? duration,
  String? gender,
  String? photoURL,
  String? catogary,
  DocumentReference? vendor,
  double? points,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Name': name,
      'Description': description,
      'Capacity': capacity,
      'Location': location,
      'locationURL': locationURL,
      'Price': price,
      'Duration': duration,
      'Gender': gender,
      'PhotoURL': photoURL,
      'Catogary': catogary,
      'Vendor': vendor,
      'points': points,
    }.withoutNulls,
  );

  return firestoreData;
}

class WorkshopRecordDocumentEquality implements Equality<WorkshopRecord> {
  const WorkshopRecordDocumentEquality();

  @override
  bool equals(WorkshopRecord? e1, WorkshopRecord? e2) {
    const listEquality = ListEquality();
    return e1?.name == e2?.name &&
        e1?.description == e2?.description &&
        e1?.capacity == e2?.capacity &&
        e1?.location == e2?.location &&
        e1?.locationURL == e2?.locationURL &&
        e1?.price == e2?.price &&
        e1?.duration == e2?.duration &&
        e1?.gender == e2?.gender &&
        e1?.photoURL == e2?.photoURL &&
        e1?.catogary == e2?.catogary &&
        listEquality.equals(e1?.sessions, e2?.sessions) &&
        e1?.vendor == e2?.vendor &&
        e1?.points == e2?.points;
  }

  @override
  int hash(WorkshopRecord? e) => const ListEquality().hash([
        e?.name,
        e?.description,
        e?.capacity,
        e?.location,
        e?.locationURL,
        e?.price,
        e?.duration,
        e?.gender,
        e?.photoURL,
        e?.catogary,
        e?.sessions,
        e?.vendor,
        e?.points
      ]);

  @override
  bool isValidKey(Object? o) => o is WorkshopRecord;
}
