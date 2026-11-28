import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../servicios/estado_firebase.dart';
import '../servicios/servicio_auth.dart';
import '../servicios/servicio_usuarios.dart';
import '../utilidades/validaciones.dart';
import '../widgets/campo_texto.dart';
import 'pantalla_login.dart';
import 'pantalla_principal.dart';
import 'pantalla_registro_nino.dart';

class PantallaSeleccionTipoUsuario extends StatelessWidget {
  const PantallaSeleccionTipoUsuario({super.key});

  Future<void> _abrirRegistroNino(BuildContext context) async {
    if (!EstadoFirebase.listo) {
      _mostrarMensaje(context, mensajeFirebaseNoConfigurado());
      return;
    }

    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      await showDialog<void>(
        context: context,
        builder: (contexto) {
          return AlertDialog(
            title: const Text('Se necesita un apoderado'),
            content: const Text(
              'Un niño o alumno no crea su propia cuenta. '
              'Primero ingresa o registra un apoderado y luego registra al niño.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(contexto),
                child: const Text('Entendido'),
              ),
            ],
          );
        },
      );
      if (!context.mounted) {
        return;
      }
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const PantallaLogin()),
      );
      return;
    }

    try {
      final usuario = await ServicioUsuarios().obtenerUsuario(uid);
      if (!context.mounted) {
        return;
      }
      if (!usuario.esApoderado) {
        _mostrarMensaje(
          context,
          'Solo un apoderado autenticado puede registrar a un niño.',
        );
        return;
      }
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PantallaRegistroNino(apoderado: usuario),
        ),
      );
    } on ErrorAplicacion catch (error) {
      if (context.mounted) {
        _mostrarMensaje(context, error.mensaje);
      }
    }
  }

  void _mostrarMensaje(BuildContext context, String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(mensaje)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tipo de usuario')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                '¿Quién se va a registrar?',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PantallaRegistroApoderado(),
                    ),
                  );
                },
                child: const Text('Apoderado'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => _abrirRegistroNino(context),
                child: const Text('Niño / Alumno'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PantallaRegistroDentista(),
                    ),
                  );
                },
                child: const Text('Dentista'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PantallaRegistroApoderado extends StatefulWidget {
  const PantallaRegistroApoderado({super.key});

  @override
  State<PantallaRegistroApoderado> createState() => _PantallaRegistroApoderadoState();
}

class _PantallaRegistroApoderadoState extends State<PantallaRegistroApoderado> {
  final _claveFormulario = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _apellido = TextEditingController();
  final _rut = TextEditingController();
  final _correo = TextEditingController();
  final _telefono = TextEditingController();
  final _contrasena = TextEditingController();
  final _confirmacion = TextEditingController();
  final _servicioAuth = ServicioAuth();

  bool _enviando = false;
  String? _error;

  @override
  void dispose() {
    _nombre.dispose();
    _apellido.dispose();
    _rut.dispose();
    _correo.dispose();
    _telefono.dispose();
    _contrasena.dispose();
    _confirmacion.dispose();
    super.dispose();
  }

  Future<void> _registrar() async {
    setState(() => _error = null);
    if (!_claveFormulario.currentState!.validate()) {
      return;
    }

    setState(() => _enviando = true);
    try {
      final usuario = await _servicioAuth.registrarApoderado(
        nombre: _nombre.text,
        apellido: _apellido.text,
        rut: _rut.text,
        correo: _correo.text,
        telefono: _telefono.text,
        contrasena: _contrasena.text,
      );
      if (!mounted) {
        return;
      }
      await showDialog<void>(
        context: context,
        builder: (contexto) {
          return AlertDialog(
            title: const Text('Registro exitoso'),
            content: Text('Bienvenido o bienvenida, ${usuario.nombre}. Ya puedes usar HappyBee.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(contexto),
                child: const Text('Continuar'),
              ),
            ],
          );
        },
      );
      if (!mounted) {
        return;
      }
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => PantallaPrincipal(usuario: usuario)),
        (ruta) => false,
      );
    } on ErrorAplicacion catch (error) {
      setState(() => _error = error.mensaje);
    } finally {
      if (mounted) {
        setState(() => _enviando = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro de apoderado')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _claveFormulario,
            child: Column(
              children: [
                const Text(
                  'Completa tus datos para crear la cuenta',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 20),
                CampoTexto(
                  controlador: _nombre,
                  etiqueta: 'Nombre',
                  icono: Icons.person_outline,
                  validador: (valor) => Validaciones.obligatorio(valor, 'nombre'),
                ),
                CampoTexto(
                  controlador: _apellido,
                  etiqueta: 'Apellido',
                  validador: (valor) => Validaciones.obligatorio(valor, 'apellido'),
                ),
                CampoTexto(
                  controlador: _rut,
                  etiqueta: 'RUT',
                  textoAyuda: '12.345.678-9',
                  teclado: TextInputType.text,
                  validador: Validaciones.rut,
                ),
                CampoTexto(
                  controlador: _correo,
                  etiqueta: 'Correo electrónico',
                  teclado: TextInputType.emailAddress,
                  validador: Validaciones.correo,
                ),
                CampoTexto(
                  controlador: _telefono,
                  etiqueta: 'Teléfono',
                  teclado: TextInputType.phone,
                  validador: Validaciones.telefono,
                ),
                CampoTexto(
                  controlador: _contrasena,
                  etiqueta: 'Contraseña',
                  esContrasena: true,
                  validador: Validaciones.contrasena,
                ),
                CampoTexto(
                  controlador: _confirmacion,
                  etiqueta: 'Confirmación de contraseña',
                  esContrasena: true,
                  validador: (valor) =>
                      Validaciones.confirmacionContrasena(valor, _contrasena.text),
                ),
                if (_error != null) ...[
                  Text(_error!, style: const TextStyle(color: Colors.red, fontSize: 16)),
                  const SizedBox(height: 12),
                ],
                if (_enviando) const CircularProgressIndicator(),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: _enviando ? null : _registrar,
                  child: const Text('Registrarse'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PantallaRegistroDentista extends StatefulWidget {
  const PantallaRegistroDentista({super.key});

  @override
  State<PantallaRegistroDentista> createState() => _PantallaRegistroDentistaState();
}

class _PantallaRegistroDentistaState extends State<PantallaRegistroDentista> {
  final _claveFormulario = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _apellido = TextEditingController();
  final _rut = TextEditingController();
  final _correo = TextEditingController();
  final _telefono = TextEditingController();
  final _especialidad = TextEditingController();
  final _registro = TextEditingController();
  final _contrasena = TextEditingController();
  final _confirmacion = TextEditingController();
  final _servicioAuth = ServicioAuth();

  bool _enviando = false;
  String? _error;

  @override
  void dispose() {
    _nombre.dispose();
    _apellido.dispose();
    _rut.dispose();
    _correo.dispose();
    _telefono.dispose();
    _especialidad.dispose();
    _registro.dispose();
    _contrasena.dispose();
    _confirmacion.dispose();
    super.dispose();
  }

  Future<void> _registrar() async {
    setState(() => _error = null);
    if (!_claveFormulario.currentState!.validate()) {
      return;
    }

    setState(() => _enviando = true);
    try {
      final usuario = await _servicioAuth.registrarDentista(
        nombre: _nombre.text,
        apellido: _apellido.text,
        rut: _rut.text,
        correo: _correo.text,
        telefono: _telefono.text,
        especialidad: _especialidad.text,
        numeroRegistroProfesional: _registro.text,
        contrasena: _contrasena.text,
      );
      if (!mounted) {
        return;
      }
      await showDialog<void>(
        context: context,
        builder: (contexto) {
          return AlertDialog(
            title: const Text('Registro exitoso'),
            content: Text('Cuenta de dentista creada para ${usuario.nombreCompleto}.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(contexto),
                child: const Text('Continuar'),
              ),
            ],
          );
        },
      );
      if (!mounted) {
        return;
      }
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => PantallaPrincipal(usuario: usuario)),
        (ruta) => false,
      );
    } on ErrorAplicacion catch (error) {
      setState(() => _error = error.mensaje);
    } finally {
      if (mounted) {
        setState(() => _enviando = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro de dentista')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _claveFormulario,
            child: Column(
              children: [
                CampoTexto(
                  controlador: _nombre,
                  etiqueta: 'Nombre',
                  validador: (valor) => Validaciones.obligatorio(valor, 'nombre'),
                ),
                CampoTexto(
                  controlador: _apellido,
                  etiqueta: 'Apellido',
                  validador: (valor) => Validaciones.obligatorio(valor, 'apellido'),
                ),
                CampoTexto(
                  controlador: _rut,
                  etiqueta: 'RUT',
                  validador: Validaciones.rut,
                ),
                CampoTexto(
                  controlador: _correo,
                  etiqueta: 'Correo electrónico',
                  teclado: TextInputType.emailAddress,
                  validador: Validaciones.correo,
                ),
                CampoTexto(
                  controlador: _telefono,
                  etiqueta: 'Teléfono',
                  teclado: TextInputType.phone,
                  validador: Validaciones.telefono,
                ),
                CampoTexto(
                  controlador: _especialidad,
                  etiqueta: 'Especialidad',
                  validador: (valor) => Validaciones.obligatorio(valor, 'especialidad'),
                ),
                CampoTexto(
                  controlador: _registro,
                  etiqueta: 'Número de registro profesional',
                  validador: (valor) =>
                      Validaciones.obligatorio(valor, 'número de registro profesional'),
                ),
                CampoTexto(
                  controlador: _contrasena,
                  etiqueta: 'Contraseña',
                  esContrasena: true,
                  validador: Validaciones.contrasena,
                ),
                CampoTexto(
                  controlador: _confirmacion,
                  etiqueta: 'Confirmación de contraseña',
                  esContrasena: true,
                  validador: (valor) =>
                      Validaciones.confirmacionContrasena(valor, _contrasena.text),
                ),
                if (_error != null) ...[
                  Text(_error!, style: const TextStyle(color: Colors.red, fontSize: 16)),
                  const SizedBox(height: 12),
                ],
                if (_enviando) const CircularProgressIndicator(),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: _enviando ? null : _registrar,
                  child: const Text('Registrarse'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
