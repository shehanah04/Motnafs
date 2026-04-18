import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class VendorRecord extends FirestoreRecord {
  VendorRecord._(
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

  // "LicenseID" field.
  String? _licenseID;
  String get licenseID => _licenseID ?? '';
  bool hasLicenseID() => _licenseID != null;

  // "LicenseExpairyDate" field.
  DateTime? _licenseExpairyDate;
  DateTime? get licenseExpairyDate => _licenseExpairyDate;
  bool hasLicenseExpairyDate() => _licenseExpairyDate != null;

  // "PhotoURL" field.
  String? _photoURL;
  String get photoURL => _photoURL ?? '';
  bool hasPhotoURL() => _photoURL != null;

  // "User" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "LicensePhotoURL" field.
  String? _licensePhotoURL;
  String get licensePhotoURL => _licensePhotoURL ?? '';
  bool hasLicensePhotoURL() => _licensePhotoURL != null;

  // "Status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "UID" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  void _initializeFields() {
    _name = snapshotData['Name'] as String?;
    _phoneNumber = snapshotData['PhoneNumber'] as String?;
    _location = snapshotData['Location'] as String?;
    _licenseID = snapshotData['LicenseID'] as String?;
    _licenseExpairyDate = snapshotData['LicenseExpairyDate'] as DateTime?;
    _photoURL = snapshotData['PhotoURL'] as String?;
    _user = snapshotData['User'] as DocumentReference?;
    _licensePhotoURL = snapshotData['LicensePhotoURL'] as String?;
    _status = snapshotData['Status'] as String?;
    _uid = snapshotData['UID'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Vendor');

  static Stream<VendorRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => VendorRecord.fromSnapshot(s));

  static Future<VendorRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => VendorRecord.fromSnapshot(s));

  static VendorRecord fromSnapshot(DocumentSnapshot snapshot) => VendorRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static VendorRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      VendorRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'VendorRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is VendorRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createVendorRecordData({
  String? name,
  String? phoneNumber,
  String? location,
  String? licenseID,
  DateTime? licenseExpairyDate,
  String? photoURL,
  DocumentReference? user,
  String? licensePhotoURL,
  String? status,
  String? uid,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Name': name,
      'PhoneNumber': phoneNumber,
      'Location': location,
      'LicenseID': licenseID,
      'LicenseExpairyDate': licenseExpairyDate,
      'PhotoURL': photoURL,
      'User': user,
      'LicensePhotoURL': licensePhotoURL,
      'Status': status,
      'UID': uid,
    }.withoutNulls,
  );

  return firestoreData;
}

class VendorRecordDocumentEquality implements Equality<VendorRecord> {
  const VendorRecordDocumentEquality();

  @override
  bool equals(VendorRecord? e1, VendorRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.location == e2?.location &&
        e1?.licenseID == e2?.licenseID &&
        e1?.licenseExpairyDate == e2?.licenseExpairyDate &&
        e1?.photoURL == e2?.photoURL &&
        e1?.user == e2?.user &&
        e1?.licensePhotoURL == e2?.licensePhotoURL &&
        e1?.status == e2?.status &&
        e1?.uid == e2?.uid;
  }

  @override
  int hash(VendorRecord? e) => const ListEquality().hash([
        e?.name,
        e?.phoneNumber,
        e?.location,
        e?.licenseID,
        e?.licenseExpairyDate,
        e?.photoURL,
        e?.user,
        e?.licensePhotoURL,
        e?.status,
        e?.uid
      ]);

  @override
  bool isValidKey(Object? o) => o is VendorRecord;
}
