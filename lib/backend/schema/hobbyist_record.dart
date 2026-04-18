import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class HobbyistRecord extends FirestoreRecord {
  HobbyistRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "PhoneNumber" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "Location" field.
  String? _location;
  String get location => _location ?? '';
  bool hasLocation() => _location != null;

  // "Gender" field.
  String? _gender;
  String get gender => _gender ?? '';
  bool hasGender() => _gender != null;

  // "PersonalityType" field.
  String? _personalityType;
  String get personalityType => _personalityType ?? '';
  bool hasPersonalityType() => _personalityType != null;

  // "Points" field.
  int? _points;
  int get points => _points ?? 0;
  bool hasPoints() => _points != null;

  // "PhotoURL" field.
  String? _photoURL;
  String get photoURL => _photoURL ?? '';
  bool hasPhotoURL() => _photoURL != null;

  // "DOB" field.
  DateTime? _dob;
  DateTime? get dob => _dob;
  bool hasDob() => _dob != null;

  // "User" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "Test" field.
  DocumentReference? _test;
  DocumentReference? get test => _test;
  bool hasTest() => _test != null;

  // "UID" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "monthlyBonusLastGrantedAt" field.
  DateTime? _monthlyBonusLastGrantedAt;
  DateTime? get monthlyBonusLastGrantedAt => _monthlyBonusLastGrantedAt;
  bool hasMonthlyBonusLastGrantedAt() => _monthlyBonusLastGrantedAt != null;

  void _initializeFields() {
    _name = snapshotData['Name'] as String?;
    _phoneNumber = snapshotData['PhoneNumber'] as String?;
    _location = snapshotData['Location'] as String?;
    _gender = snapshotData['Gender'] as String?;
    _personalityType = snapshotData['PersonalityType'] as String?;
    _points = castToType<int>(snapshotData['Points']);
    _photoURL = snapshotData['PhotoURL'] as String?;
    _dob = snapshotData['DOB'] as DateTime?;
    _user = snapshotData['User'] as DocumentReference?;
    _test = snapshotData['Test'] as DocumentReference?;
    _uid = snapshotData['UID'] as String?;
    _monthlyBonusLastGrantedAt =
        snapshotData['monthlyBonusLastGrantedAt'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Hobbyist');

  static Stream<HobbyistRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => HobbyistRecord.fromSnapshot(s));

  static Future<HobbyistRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => HobbyistRecord.fromSnapshot(s));

  static HobbyistRecord fromSnapshot(DocumentSnapshot snapshot) =>
      HobbyistRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static HobbyistRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      HobbyistRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'HobbyistRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is HobbyistRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createHobbyistRecordData({
  String? name,
  String? phoneNumber,
  String? location,
  String? gender,
  String? personalityType,
  int? points,
  String? photoURL,
  DateTime? dob,
  DocumentReference? user,
  DocumentReference? test,
  String? uid,
  DateTime? monthlyBonusLastGrantedAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Name': name,
      'PhoneNumber': phoneNumber,
      'Location': location,
      'Gender': gender,
      'PersonalityType': personalityType,
      'Points': points,
      'PhotoURL': photoURL,
      'DOB': dob,
      'User': user,
      'Test': test,
      'UID': uid,
      'monthlyBonusLastGrantedAt': monthlyBonusLastGrantedAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class HobbyistRecordDocumentEquality implements Equality<HobbyistRecord> {
  const HobbyistRecordDocumentEquality();

  @override
  bool equals(HobbyistRecord? e1, HobbyistRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.location == e2?.location &&
        e1?.gender == e2?.gender &&
        e1?.personalityType == e2?.personalityType &&
        e1?.points == e2?.points &&
        e1?.photoURL == e2?.photoURL &&
        e1?.dob == e2?.dob &&
        e1?.user == e2?.user &&
        e1?.test == e2?.test &&
        e1?.uid == e2?.uid &&
        e1?.monthlyBonusLastGrantedAt == e2?.monthlyBonusLastGrantedAt;
  }

  @override
  int hash(HobbyistRecord? e) => const ListEquality().hash([
        e?.name,
        e?.phoneNumber,
        e?.location,
        e?.gender,
        e?.personalityType,
        e?.points,
        e?.photoURL,
        e?.dob,
        e?.user,
        e?.test,
        e?.uid,
        e?.monthlyBonusLastGrantedAt
      ]);

  @override
  bool isValidKey(Object? o) => o is HobbyistRecord;
}
