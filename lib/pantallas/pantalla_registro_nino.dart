import 'package:flutter/material.dart';

import '../modelos/usuario.dart';
import '../servicios/servicio_auth.dart';
import '../utilidades/validaciones.dart';
import '../widgets/campo_texto.dart';
import 'pantalla_principal.dart';

class PantallaRegistroNino extends StatefulWidget {
  const PantallaRegistroNino({super.key, required this.apoderado});

  final Usuario apoderado;

  @override
  State<PantallaRegistroNino> createState() => _PantallaRegistroNinoState();
}

class _PantallaRegistroNinoState extends State<PantallaRegistroNino> {
  final _claveFormulario = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _apellido = TextEditingController();
  final _edad = TextEditingController();
  final _apoderadoId = TextEditingController();
  final _servicioAuth = ServicioAuth();

  DateTime? _fechaNacimiento;
  String? _sexo;
  bool _enviando = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _apoderadoId.text = widget.apoderado.id;
  }

  @override
  void dispose() {
    _nombre.dispose();
    _apellido.dispose();
    _edad.dispose();
    _apoderadoId.dispose();
    super.dispose();
  }

  Future<void> _elegirFecha() async {
    final hoy = DateTime.now();
    final seleccion = await showDatePicker(
      context: context,
      initialDate: DateTime(hoy.year - 8, hoy.month, hoy.day),
      firstDate: DateTime(hoy.year - 16),
      lastDate: hoy,
      helpText: 'Fecha de nacimiento',
    );
    if (seleccion == null) {
      return;
    }
    setState(() {
      _fechaNacimiento = seleccion;
      _edad.text = Validaciones.calcularEdad(seleccion).toString();
    });
  }

  Future<void> _registrar() async {
    setState(() => _error = null);
    if (!_claveFormulario.currentState!.validate()) {
      return;
    }
    if (_fechaNacimiento == null) {
      setState(() => _error = 'La fecha de nacimiento es obligatoria.');
      return;
    }
    if (_sexo == null || _sexo!.isEmpty) {
      setState(() => _error = 'Selecciona el sexo.');
      return;
    }

    setState(() => _enviando = true);
    try {
      final nino = await _servicioAuth.registrarNino(
        nombre: _nombre.text,
        apellido: _apellido.text,
        fechaNacimiento: _fechaNacimiento!,
        sexo: _sexo!,
      );
      if (!mounted) {
        return;
      }
      await showDialog<void>(
        context: context,
        builder: (contexto) {
          return AlertDialog(
            title: const Text('Niño registrado'),
            content: Text('${nino.nombreCompleto} quedó asociado a tu cuenta de apoderado.'),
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
        MaterialPageRoute(
          builder: (_) => PantallaPrincipal(usuario: widget.apoderado),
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
      appBar: AppBar(title: const Text('Registro de niño / alumno')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _claveFormulario,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'El niño queda asociado al apoderado que inició sesión. '
                  'Solo se aceptan edades entre 7 y 12 años.',
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 20),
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
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: OutlinedButton.icon(
                    onPressed: _enviando ? null : _elegirFecha,
                    icon: const Icon(Icons.cake_outlined),
                    label: Text(
                      _fechaNacimiento == null
                          ? 'Elegir fecha de nacimiento'
                          : 'Nacimiento: ${_fechaNacimiento!.day}/${_fechaNacimiento!.month}/${_fechaNacimiento!.year}',
                    ),
                  ),
                ),
                CampoTexto(
                  controlador: _edad,
                  etiqueta: 'Edad (calculada automáticamente)',
                  soloLectura: true,
                  validador: (valor) {
                    final obligatorio = Validaciones.obligatorio(valor, 'edad');
                    if (obligatorio != null) {
                      return obligatorio;
                    }
                    return Validaciones.edadNino(int.parse(valor!));
                  },
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: DropdownButtonFormField<String>(
                    initialValue: _sexo,
                    decoration: InputDecoration(
                      labelText: 'Sexo',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'Femenino', child: Text('Femenino')),
                      DropdownMenuItem(value: 'Masculino', child: Text('Masculino')),
                    ],
                    onChanged: _enviando
                        ? null
                        : (valor) {
                            setState(() => _sexo = valor);
                          },
                    validator: (valor) =>
                        valor == null || valor.isEmpty ? 'El campo sexo es obligatorio.' : null,
                  ),
                ),
                CampoTexto(
                  controlador: _apoderadoId,
                  etiqueta: 'Identificador del apoderado asociado',
                  soloLectura: true,
                ),
                if (_error != null) ...[
                  Text(_error!, style: const TextStyle(color: Colors.red, fontSize: 16)),
                  const SizedBox(height: 12),
                ],
                if (_enviando) const Center(child: CircularProgressIndicator()),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: _enviando ? null : _registrar,
                  child: const Text('Guardar perfil del niño'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
