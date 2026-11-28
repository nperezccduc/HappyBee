import 'package:firebase_auth/firebase_auth.dart';

import '../modelos/nino.dart';
import '../modelos/usuario.dart';
import '../utilidades/validaciones.dart';
import 'estado_firebase.dart';
import 'servicio_usuarios.dart';

class ServicioAuth {
  ServicioAuth({
    FirebaseAuth? auth,
    ServicioUsuarios? servicioUsuarios,
  })  : _authInyectado = auth,
        _servicioUsuariosInyectado = servicioUsuarios;

  final FirebaseAuth? _authInyectado;
  final ServicioUsuarios? _servicioUsuariosInyectado;

  FirebaseAuth get _auth => _authInyectado ?? FirebaseAuth.instance;
  ServicioUsuarios get _servicioUsuarios =>
      _servicioUsuariosInyectado ?? ServicioUsuarios();

  User? get usuarioAuth => _auth.currentUser;

  String? get uidActual => _auth.currentUser?.uid;

  Stream<User?> cambiosDeSesion() => _auth.authStateChanges();

  void _asegurarFirebaseListo() {
    if (!EstadoFirebase.listo) {
      throw ErrorAplicacion(mensajeFirebaseNoConfigurado());
    }
  }

  Future<Usuario> iniciarSesion({
    required String correo,
    required String contrasena,
  }) async {
    _asegurarFirebaseListo();
    try {
      final credencial = await _auth.signInWithEmailAndPassword(
        email: correo.trim(),
        password: contrasena,
      );
      final uid = credencial.user?.uid;
      if (uid == null) {
        throw ErrorAplicacion('No se pudo iniciar sesión.');
      }
      return await _servicioUsuarios.obtenerUsuario(uid);
    } on ErrorAplicacion catch (_) {
      await _auth.signOut();
      rethrow;
    } on FirebaseAuthException catch (error) {
      throw ErrorAplicacion(_mensajeAuth(error));
    } on FirebaseException catch (_) {
      await _auth.signOut();
      throw ErrorAplicacion('Error de conexión. Revisa tu internet.');
    } catch (_) {
      throw ErrorAplicacion('Error de conexión. Revisa tu internet.');
    }
  }

  Future<Usuario> registrarApoderado({
    required String nombre,
    required String apellido,
    required String rut,
    required String correo,
    required String telefono,
    required String contrasena,
  }) async {
    return _registrarUsuarioConCuenta(
      correo: correo,
      contrasena: contrasena,
      usuarioBuilder: (uid) => Usuario(
        id: uid,
        nombre: nombre.trim(),
        apellido: apellido.trim(),
        correo: correo.trim(),
        rol: 'apoderado',
        rut: rut.trim(),
        telefono: telefono.trim(),
        fechaCreacion: DateTime.now(),
      ),
    );
  }

  Future<Usuario> registrarDentista({
    required String nombre,
    required String apellido,
    required String rut,
    required String correo,
    required String telefono,
    required String especialidad,
    required String numeroRegistroProfesional,
    required String contrasena,
  }) async {
    return _registrarUsuarioConCuenta(
      correo: correo,
      contrasena: contrasena,
      usuarioBuilder: (uid) => Usuario(
        id: uid,
        nombre: nombre.trim(),
        apellido: apellido.trim(),
        correo: correo.trim(),
        rol: 'dentista',
        rut: rut.trim(),
        telefono: telefono.trim(),
        especialidad: especialidad.trim(),
        numeroRegistroProfesional: numeroRegistroProfesional.trim(),
        fechaCreacion: DateTime.now(),
      ),
    );
  }

  Future<Nino> registrarNino({
    required String nombre,
    required String apellido,
    required DateTime fechaNacimiento,
    required String sexo,
  }) async {
    _asegurarFirebaseListo();
    final uidApoderado = uidActual;
    if (uidApoderado == null) {
      throw ErrorAplicacion('Debes iniciar sesión como apoderado para registrar a un niño.');
    }

    final apoderado = await _servicioUsuarios.obtenerUsuario(uidApoderado);
    if (!apoderado.esApoderado) {
      throw ErrorAplicacion('Solo un apoderado autenticado puede registrar a un niño.');
    }

    final edad = Validaciones.calcularEdad(fechaNacimiento);
    final errorEdad = Validaciones.edadNino(edad);
    if (errorEdad != null) {
      throw ErrorAplicacion(errorEdad);
    }

    final nino = Nino(
      id: _servicioUsuarios.generarIdNino(),
      nombre: nombre.trim(),
      apellido: apellido.trim(),
      fechaNacimiento: fechaNacimiento,
      edad: edad,
      sexo: sexo,
      apoderadoId: uidApoderado,
      fechaCreacion: DateTime.now(),
    );
    await _servicioUsuarios.guardarNino(nino);
    return nino;
  }

  Future<Usuario> _registrarUsuarioConCuenta({
    required String correo,
    required String contrasena,
    required Usuario Function(String uid) usuarioBuilder,
  }) async {
    _asegurarFirebaseListo();
    UserCredential? credencial;
    try {
      credencial = await _auth.createUserWithEmailAndPassword(
        email: correo.trim(),
        password: contrasena,
      );
      final uid = credencial.user?.uid;
      if (uid == null) {
        throw ErrorAplicacion('No se pudo crear la cuenta.');
      }
      final usuario = usuarioBuilder(uid);
      await _servicioUsuarios.guardarUsuario(usuario);
      return usuario;
    } on ErrorAplicacion catch (_) {
      await _revertirCuenta(credencial);
      rethrow;
    } on FirebaseAuthException catch (error) {
      throw ErrorAplicacion(_mensajeAuth(error));
    } on FirebaseException catch (_) {
      await _revertirCuenta(credencial);
      throw ErrorAplicacion('Error al guardar datos. Inténtalo nuevamente.');
    } catch (_) {
      await _revertirCuenta(credencial);
      throw ErrorAplicacion('Error de conexión. Revisa tu internet.');
    }
  }

  Future<void> _revertirCuenta(UserCredential? credencial) async {
    try {
      await credencial?.user?.delete();
    } catch (_) {
      await _auth.signOut();
    }
  }

  Future<void> cerrarSesion() async {
    if (!EstadoFirebase.listo) {
      return;
    }
    await _auth.signOut();
  }

  String _mensajeAuth(FirebaseAuthException error) {
    switch (error.code) {
      case 'email-already-in-use':
        return 'Este correo ya está registrado.';
      case 'invalid-email':
        return 'El correo no tiene un formato válido.';
      case 'weak-password':
        return 'La contraseña no cumple la política de seguridad.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
      case 'invalid-login-credentials':
        return 'Correo o contraseña incorrectos.';
      case 'network-request-failed':
        return 'Error de conexión. Revisa tu internet.';
      case 'too-many-requests':
        return 'Demasiados intentos. Espera un momento e inténtalo otra vez.';
      default:
        return 'Ocurrió un error. Inténtalo nuevamente.';
    }
  }
}
