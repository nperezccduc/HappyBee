
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../modelos/sesion_cepillado.dart';

class ServicioCepillado {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> guardarSesion(SesionCepillado sesion) async {
    final usuario = _auth.currentUser;

    if (usuario == null) {
      throw Exception('Debes iniciar sesión.');
    }

    if (usuario.uid != sesion.apoderadoUid) {
      throw Exception('No puedes guardar esta sesión.');
    }

    // Comprobar que el niño pertenece al apoderado.
    final nino = await _firestore
        .collection('ninos')
        .doc(sesion.childId)
        .get();

    if (!nino.exists ||
        nino.data()?['apoderadoId'] != usuario.uid) {
      throw Exception('El perfil infantil no está autorizado.');
    }

    // El mismo ID evita crear otro documento
    // si se repite una operación de guardado.
    await _firestore
        .collection('brushing_sessions')
        .doc(sesion.id)
        .set(sesion.aMapa());
  }

  Future<List<SesionCepillado>> obtenerHistorial(
    String childId,
  ) async {
    final usuario = _auth.currentUser;

    if (usuario == null) {
      throw Exception('Debes iniciar sesión.');
    }

    final resultado = await _firestore
        .collection('brushing_sessions')
        .where('apoderadoUid', isEqualTo: usuario.uid)
        .where('childId', isEqualTo: childId)
        .get();

    final sesiones = resultado.docs.map((doc) {
      return SesionCepillado.desdeMapa(
        doc.id,
        doc.data(),
      );
    }).toList();

    sesiones.sort(
      (a, b) => b.fecha.compareTo(a.fecha),
    );

    return sesiones;
  }
}
