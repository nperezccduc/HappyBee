import 'package:flutter/material.dart';

import '../servicios/servicio_auth.dart';
import '../utilidades/validaciones.dart';
import '../widgets/campo_texto.dart';
import 'pantalla_principal.dart';
import 'pantalla_registro.dart';

class PantallaLogin extends StatefulWidget {
  const PantallaLogin({super.key});

  @override
  State<PantallaLogin> createState() => _PantallaLoginState();
}

class _PantallaLoginState extends State<PantallaLogin> {
  final _claveFormulario = GlobalKey<FormState>();
  final _correo = TextEditingController();
  final _contrasena = TextEditingController();
  final _servicioAuth = ServicioAuth();

  bool _enviando = false;
  String? _error;

  @override
  void dispose() {
    _correo.dispose();
    _contrasena.dispose();
    super.dispose();
  }

  Future<void> _ingresar() async {
    setState(() => _error = null);
    if (!_claveFormulario.currentState!.validate()) {
      return;
    }

    setState(() => _enviando = true);
    try {
      final usuario = await _servicioAuth.iniciarSesion(
        correo: _correo.text,
        contrasena: _contrasena.text,
      );
      if (!mounted) {
        return;
      }
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => PantallaPrincipal(usuario: usuario),
        ),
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
      appBar: AppBar(title: const Text('Iniciar sesión')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _claveFormulario,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('🐝', textAlign: TextAlign.center, style: TextStyle(fontSize: 56)),
                const SizedBox(height: 8),
                const Text(
                  'Ingresa con tu correo y contraseña',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.black87),
                ),
                const SizedBox(height: 24),
                CampoTexto(
                  controlador: _correo,
                  etiqueta: 'Correo electrónico',
                  icono: Icons.email_outlined,
                  teclado: TextInputType.emailAddress,
                  validador: Validaciones.correo,
                ),
                CampoTexto(
                  controlador: _contrasena,
                  etiqueta: 'Contraseña',
                  icono: Icons.lock_outline,
                  esContrasena: true,
                  validador: (valor) => Validaciones.obligatorio(valor, 'contraseña'),
                ),
                if (_error != null) ...[
                  Text(
                    _error!,
                    style: const TextStyle(color: Colors.red, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                ],
                if (_enviando)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                ElevatedButton(
                  onPressed: _enviando ? null : _ingresar,
                  child: const Text('Ingresar'),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: _enviando
                      ? null
                      : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const PantallaSeleccionTipoUsuario(),
                            ),
                          );
                        },
                  child: const Text('¿No tienes cuenta? Regístrate'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
