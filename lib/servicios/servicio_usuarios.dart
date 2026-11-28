import 'package:cloud_firestore/cloud_firestore.dart';

import '../modelos/nino.dart';
import '../modelos/usuario.dart';
import '../utilidades/validaciones.dart';

class ServicioUsuarios {
  ServicioUsuarios({FirebaseFirestore? firestore}) : _firestoreInyectado = firestore;

  final FirebaseFirestore? _firestoreInyectado;

  FirebaseFirestore get _firestore =>
      _firestoreInyectado ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _usuarios =>
      _firestore.collection('usuarios');

  CollectionReference<Map<String, dynamic>> get _ninos =>
      _firestore.collection('ninos');

  Future<void> guardarUsuario(Usuario usuario) async {
    try {
      await _usuarios.doc(usuario.id).set(usuario.aMapa());
    } on FirebaseException catch (error) {
      throw ErrorAplicacion(_mensajeFirestore(error, 'No se pudo guardar el perfil.'));
    } catch (_) {
      throw ErrorAplicacion('Error al guardar datos. Inténtalo nuevamente.');
    }
  }

  Future<Usuario> obtenerUsuario(String uid) async {
    try {
      final documento = await _usuarios.doc(uid).get();
      if (!documento.exists || documento.data() == null) {
        throw ErrorAplicacion('No se encontró el perfil del usuario.');
      }
      return Usuario.desdeMapa(documento.id, documento.data()!);
    } on ErrorAplicacion {
      rethrow;
    } on FirebaseException catch (error) {
      throw ErrorAplicacion(_mensajeFirestore(error, 'No se pudo cargar el perfil.'));
    } catch (_) {
      throw ErrorAplicacion('Error de conexión. Revisa tu internet.');
    }
  }

  String generarIdNino() {
    return _ninos.doc().id;
  }

  Future<void> guardarNino(Nino nino) async {
    try {
      await _ninos.doc(nino.id).set(nino.aMapa());
    } on FirebaseException catch (error) {
      throw ErrorAplicacion(_mensajeFirestore(error, 'No se pudo guardar el perfil del niño.'));
    } catch (_) {
      throw ErrorAplicacion('Error al guardar datos. Inténtalo nuevamente.');
    }
  }

  Future<List<Nino>> obtenerNinosDelApoderado(String apoderadoId) async {
    try {
      final consulta = await _ninos.where('apoderadoId', isEqualTo: apoderadoId).get();
      return consulta.docs
          .map((documento) => Nino.desdeMapa(documento.id, documento.data()))
          .toList();
    } on FirebaseException catch (error) {
      throw ErrorAplicacion(_mensajeFirestore(error, 'No se pudieron cargar los perfiles de los niños.'));
    } catch (_) {
      throw ErrorAplicacion('Error de conexión. Revisa tu internet.');
    }
  }

  Future<Nino> obtenerNinoDelApoderado({
    required String ninoId,
    required String apoderadoId,
  }) async {
    try {
      final documento = await _ninos.doc(ninoId).get();
      if (!documento.exists || documento.data() == null) {
        throw ErrorAplicacion('No se encontró el perfil del niño.');
      }
      final nino = Nino.desdeMapa(documento.id, documento.data()!);
      if (nino.apoderadoId != apoderadoId) {
        throw ErrorAplicacion('No tienes permiso para ver este perfil.');
      }
      return nino;
    } on ErrorAplicacion {
      rethrow;
    } on FirebaseException catch (error) {
      throw ErrorAplicacion(_mensajeFirestore(error, 'No se pudo cargar el perfil del niño.'));
    } catch (_) {
      throw ErrorAplicacion('Error de conexión. Revisa tu internet.');
    }
  }

  String _mensajeFirestore(FirebaseException error, String respaldo) {
    if (error.code == 'unavailable' || error.code == 'network-request-failed') {
      return 'Error de conexión. Revisa tu internet.';
    }
    if (error.code == 'permission-denied') {
      return 'No tienes permiso para realizar esta acción.';
    }
    return respaldo;
  }
}
