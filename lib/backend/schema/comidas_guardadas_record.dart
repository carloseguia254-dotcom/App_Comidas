import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ComidasGuardadasRecord extends FirestoreRecord {
  ComidasGuardadasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre_platillo" field.
  String? _nombrePlatillo;
  String get nombrePlatillo => _nombrePlatillo ?? '';
  bool hasNombrePlatillo() => _nombrePlatillo != null;

  // "tipo_comida" field.
  String? _tipoComida;
  String get tipoComida => _tipoComida ?? '';
  bool hasTipoComida() => _tipoComida != null;

  // "es_favorito" field.
  bool? _esFavorito;
  bool get esFavorito => _esFavorito ?? false;
  bool hasEsFavorito() => _esFavorito != null;

  // "fecha_consumo" field.
  DateTime? _fechaConsumo;
  DateTime? get fechaConsumo => _fechaConsumo;
  bool hasFechaConsumo() => _fechaConsumo != null;

  // "user_ref" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  void _initializeFields() {
    _nombrePlatillo = snapshotData['nombre_platillo'] as String?;
    _tipoComida = snapshotData['tipo_comida'] as String?;
    _esFavorito = snapshotData['es_favorito'] as bool?;
    _fechaConsumo = snapshotData['fecha_consumo'] as DateTime?;
    _userRef = snapshotData['user_ref'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('comidas_guardadas');

  static Stream<ComidasGuardadasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ComidasGuardadasRecord.fromSnapshot(s));

  static Future<ComidasGuardadasRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => ComidasGuardadasRecord.fromSnapshot(s));

  static ComidasGuardadasRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ComidasGuardadasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ComidasGuardadasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ComidasGuardadasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ComidasGuardadasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ComidasGuardadasRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createComidasGuardadasRecordData({
  String? nombrePlatillo,
  String? tipoComida,
  bool? esFavorito,
  DateTime? fechaConsumo,
  DocumentReference? userRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre_platillo': nombrePlatillo,
      'tipo_comida': tipoComida,
      'es_favorito': esFavorito,
      'fecha_consumo': fechaConsumo,
      'user_ref': userRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class ComidasGuardadasRecordDocumentEquality
    implements Equality<ComidasGuardadasRecord> {
  const ComidasGuardadasRecordDocumentEquality();

  @override
  bool equals(ComidasGuardadasRecord? e1, ComidasGuardadasRecord? e2) {
    return e1?.nombrePlatillo == e2?.nombrePlatillo &&
        e1?.tipoComida == e2?.tipoComida &&
        e1?.esFavorito == e2?.esFavorito &&
        e1?.fechaConsumo == e2?.fechaConsumo &&
        e1?.userRef == e2?.userRef;
  }

  @override
  int hash(ComidasGuardadasRecord? e) => const ListEquality().hash([
        e?.nombrePlatillo,
        e?.tipoComida,
        e?.esFavorito,
        e?.fechaConsumo,
        e?.userRef
      ]);

  @override
  bool isValidKey(Object? o) => o is ComidasGuardadasRecord;
}
