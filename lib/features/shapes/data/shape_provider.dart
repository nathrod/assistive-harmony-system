import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/guitar_shape.dart';

class ShapeProvider {
  final FirebaseFirestore _firestore;

  ShapeProvider({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  // Coleção de Shapes públicas.
  CollectionReference<Map<String, dynamic>> get _defaultShapes =>
      _firestore.collection('default_shapes');

  // Coleção de Shapes privadas do usuário.
  CollectionReference<Map<String, dynamic>> _userShapes(
    String userId,
  ) {
    return _firestore.collection('users').doc(userId).collection('shapes');
  }

  // Consulta as Shapes disponíveis para determinado acorde.
  Future<List<GuitarShape>> fetchShapesForChord(
    String chordName, {
    String? userId,
  }) async {
    final publicSnapshot =
        await _defaultShapes.where('chordName', isEqualTo: chordName).get();

    final shapes = publicSnapshot.docs.map((doc) {
      return GuitarShape.fromMap(
        id: doc.id,
        data: doc.data(),
      );
    }).toList();

    if (userId != null) {
      final privateSnapshot = await _userShapes(userId)
          .where('chordName', isEqualTo: chordName)
          .get();

      shapes.addAll(
        privateSnapshot.docs.map((doc) {
          return GuitarShape.fromMap(
            id: doc.id,
            data: doc.data(),
            ownerId: userId,
          );
        }),
      );
    }

    return shapes;
  }

  // Consulta uma Shape pelo ID.
  Future<GuitarShape?> fetchShapeById(
    String id, {
    String? userId,
  }) async {
    final publicDoc = await _defaultShapes.doc(id).get();

    if (publicDoc.exists) {
      return GuitarShape.fromMap(
        id: publicDoc.id,
        data: publicDoc.data()!,
      );
    }

    if (userId != null) {
      final privateDoc = await _userShapes(userId).doc(id).get();

      if (privateDoc.exists) {
        return GuitarShape.fromMap(
          id: privateDoc.id,
          data: privateDoc.data()!,
          ownerId: userId,
        );
      }
    }

    return null;
  }

  // Salva uma Shape personalizada.
  Future<void> saveUserShape({
    required String userId,
    required GuitarShape shape,
  }) async {
    await _userShapes(userId).doc(shape.id).set(shape.toMap());
  }

  // Atualiza uma Shape personalizada existente.
  Future<void> updateUserShape({
    required String userId,
    required GuitarShape shape,
  }) async {
    if (shape.ownerId != userId) {
      throw StateError(
        'Não é permitido editar esta Shape.',
      );
    }

    await _userShapes(userId).doc(shape.id).update(shape.toMap());
  }

  // Exclui uma Shape personalizada.
  Future<void> deleteUserShape({
    required String userId,
    required GuitarShape shape,
  }) async {
    if (shape.ownerId != userId) {
      throw StateError(
        'Não é permitido excluir esta Shape.',
      );
    }

    await _userShapes(userId).doc(shape.id).delete();
  }
}
