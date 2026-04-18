import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CommunityRecord extends FirestoreRecord {
  CommunityRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "Category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "Description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "PhotoURL" field.
  String? _photoURL;
  String get photoURL => _photoURL ?? '';
  bool hasPhotoURL() => _photoURL != null;

  // "Community_category" field.
  DocumentReference? _communityCategory;
  DocumentReference? get communityCategory => _communityCategory;
  bool hasCommunityCategory() => _communityCategory != null;

  // "Members" field.
  List<DocumentReference>? _members;
  List<DocumentReference> get members => _members ?? const [];
  bool hasMembers() => _members != null;

  // "isMainCommunity" field.
  bool? _isMainCommunity;
  bool get isMainCommunity => _isMainCommunity ?? false;
  bool hasIsMainCommunity() => _isMainCommunity != null;

  void _initializeFields() {
    _name = snapshotData['Name'] as String?;
    _category = snapshotData['Category'] as String?;
    _description = snapshotData['Description'] as String?;
    _photoURL = snapshotData['PhotoURL'] as String?;
    _communityCategory =
        snapshotData['Community_category'] as DocumentReference?;
    _members = getDataList(snapshotData['Members']);
    _isMainCommunity = snapshotData['isMainCommunity'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Community');

  static Stream<CommunityRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CommunityRecord.fromSnapshot(s));

  static Future<CommunityRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CommunityRecord.fromSnapshot(s));

  static CommunityRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CommunityRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CommunityRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CommunityRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CommunityRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CommunityRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCommunityRecordData({
  String? name,
  String? category,
  String? description,
  String? photoURL,
  DocumentReference? communityCategory,
  bool? isMainCommunity,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Name': name,
      'Category': category,
      'Description': description,
      'PhotoURL': photoURL,
      'Community_category': communityCategory,
      'isMainCommunity': isMainCommunity,
    }.withoutNulls,
  );

  return firestoreData;
}

class CommunityRecordDocumentEquality implements Equality<CommunityRecord> {
  const CommunityRecordDocumentEquality();

  @override
  bool equals(CommunityRecord? e1, CommunityRecord? e2) {
    const listEquality = ListEquality();
    return e1?.name == e2?.name &&
        e1?.category == e2?.category &&
        e1?.description == e2?.description &&
        e1?.photoURL == e2?.photoURL &&
        e1?.communityCategory == e2?.communityCategory &&
        listEquality.equals(e1?.members, e2?.members) &&
        e1?.isMainCommunity == e2?.isMainCommunity;
  }

  @override
  int hash(CommunityRecord? e) => const ListEquality().hash([
        e?.name,
        e?.category,
        e?.description,
        e?.photoURL,
        e?.communityCategory,
        e?.members,
        e?.isMainCommunity
      ]);

  @override
  bool isValidKey(Object? o) => o is CommunityRecord;
}
