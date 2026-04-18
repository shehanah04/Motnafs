import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PersonalityProfilesRecord extends FirestoreRecord {
  PersonalityProfilesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "TitleAR" field.
  String? _titleAR;
  String get titleAR => _titleAR ?? '';
  bool hasTitleAR() => _titleAR != null;

  // "Description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "imageURL" field.
  String? _imageURL;
  String get imageURL => _imageURL ?? '';
  bool hasImageURL() => _imageURL != null;

  // "Traits" field.
  String? _traits;
  String get traits => _traits ?? '';
  bool hasTraits() => _traits != null;

  // "Color" field.
  String? _color;
  String get color => _color ?? '';
  bool hasColor() => _color != null;

  void _initializeFields() {
    _type = snapshotData['Type'] as String?;
    _titleAR = snapshotData['TitleAR'] as String?;
    _description = snapshotData['Description'] as String?;
    _imageURL = snapshotData['imageURL'] as String?;
    _traits = snapshotData['Traits'] as String?;
    _color = snapshotData['Color'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('PersonalityProfiles');

  static Stream<PersonalityProfilesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PersonalityProfilesRecord.fromSnapshot(s));

  static Future<PersonalityProfilesRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => PersonalityProfilesRecord.fromSnapshot(s));

  static PersonalityProfilesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PersonalityProfilesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PersonalityProfilesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PersonalityProfilesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PersonalityProfilesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PersonalityProfilesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPersonalityProfilesRecordData({
  String? type,
  String? titleAR,
  String? description,
  String? imageURL,
  String? traits,
  String? color,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Type': type,
      'TitleAR': titleAR,
      'Description': description,
      'imageURL': imageURL,
      'Traits': traits,
      'Color': color,
    }.withoutNulls,
  );

  return firestoreData;
}

class PersonalityProfilesRecordDocumentEquality
    implements Equality<PersonalityProfilesRecord> {
  const PersonalityProfilesRecordDocumentEquality();

  @override
  bool equals(PersonalityProfilesRecord? e1, PersonalityProfilesRecord? e2) {
    return e1?.type == e2?.type &&
        e1?.titleAR == e2?.titleAR &&
        e1?.description == e2?.description &&
        e1?.imageURL == e2?.imageURL &&
        e1?.traits == e2?.traits &&
        e1?.color == e2?.color;
  }

  @override
  int hash(PersonalityProfilesRecord? e) => const ListEquality().hash(
      [e?.type, e?.titleAR, e?.description, e?.imageURL, e?.traits, e?.color]);

  @override
  bool isValidKey(Object? o) => o is PersonalityProfilesRecord;
}
