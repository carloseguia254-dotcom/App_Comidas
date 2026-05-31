import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class IngredientesExtraRecord extends FirestoreRecord {
  IngredientesExtraRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre_ingrediente" field.
  String? _nombreIngrediente;
  String get nombreIngrediente => _nombreIngrediente ?? '';
  bool hasNombreIngrediente() => _nombreIngrediente != null;

  // "comida_ref" field.
  DocumentReference? _comidaRef;
  DocumentReference? get comidaRef => _comidaRef;
  bool hasComidaRef() => _comidaRef != null;

  void _initializeFields() {
    _nombreIngrediente = snapshotData['nombre_ingrediente'] as String?;
    _comidaRef = snapshotData['comida_ref'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('ingredientes_extra');

  static Stream<IngredientesExtraRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => IngredientesExtraRecord.fromSnapshot(s));

  static Future<IngredientesExtraRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => IngredientesExtraRecord.fromSnapshot(s));

  static IngredientesExtraRecord fromSnapshot(DocumentSnapshot snapshot) =>
      IngredientesExtraRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static IngredientesExtraRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      IngredientesExtraRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'IngredientesExtraRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is IngredientesExtraRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createIngredientesExtraRecordData({
  String? nombreIngrediente,
  DocumentReference? comidaRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre_ingrediente': nombreIngrediente,
      'comida_ref': comidaRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class IngredientesExtraRecordDocumentEquality
    implements Equality<IngredientesExtraRecord> {
  const IngredientesExtraRecordDocumentEquality();

  @override
  bool equals(IngredientesExtraRecord? e1, IngredientesExtraRecord? e2) {
    return e1?.nombreIngrediente == e2?.nombreIngrediente &&
        e1?.comidaRef == e2?.comidaRef;
  }

  @override
  int hash(IngredientesExtraRecord? e) =>
      const ListEquality().hash([e?.nombreIngrediente, e?.comidaRef]);

  @override
  bool isValidKey(Object? o) => o is IngredientesExtraRecord;
}
