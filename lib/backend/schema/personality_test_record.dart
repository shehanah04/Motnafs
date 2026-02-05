import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PersonalityTestRecord extends FirestoreRecord {
  PersonalityTestRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "TestID" field.
  String? _testID;
  String get testID => _testID ?? '';
  bool hasTestID() => _testID != null;

  // "Type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "Name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "Description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  void _initializeFields() {
    _testID = snapshotData['TestID'] as String?;
    _type = snapshotData['Type'] as String?;
    _name = snapshotData['Name'] as String?;
    _description = snapshotData['Description'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('PersonalityTest');

  static Stream<PersonalityTestRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PersonalityTestRecord.fromSnapshot(s));

  static Future<PersonalityTestRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PersonalityTestRecord.fromSnapshot(s));

  static PersonalityTestRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PersonalityTestRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PersonalityTestRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PersonalityTestRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PersonalityTestRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PersonalityTestRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPersonalityTestRecordData({
  String? testID,
  String? type,
  String? name,
  String? description,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'TestID': testID,
      'Type': type,
      'Name': name,
      'Description': description,
    }.withoutNulls,
  );

  return firestoreData;
}

class PersonalityTestRecordDocumentEquality
    implements Equality<PersonalityTestRecord> {
  const PersonalityTestRecordDocumentEquality();

  @override
  bool equals(PersonalityTestRecord? e1, PersonalityTestRecord? e2) {
    return e1?.testID == e2?.testID &&
        e1?.type == e2?.type &&
        e1?.name == e2?.name &&
        e1?.description == e2?.description;
  }

  @override
  int hash(PersonalityTestRecord? e) =>
      const ListEquality().hash([e?.testID, e?.type, e?.name, e?.description]);

  @override
  bool isValidKey(Object? o) => o is PersonalityTestRecord;
}
