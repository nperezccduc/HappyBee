
import 'package:flutter/material.dart';

import '../modelos/nino.dart';
import '../servicios/servicio_usuarios.dart';
import '../utilidades/validaciones.dart';

class PantallaEditarNino extends StatefulWidget {
  const PantallaEditarNino({
    super.key,
    required this.nino
  });

  final Nino nino;

  @override
  State<PantallaEditarNino> createState() => _PantallaEditarNinoState();
    
}

class _PantallaEditarNinoState extends State<PantallaEditarNino> {
  final _formulario = GlobalKey<FormState>();
  final _servicio = ServicioUsuarios();

  final _nombre = TextEditingController();
  final _apellido = TextEditingController();

  late DateTime _fechaNacimiento;
  late String _sexo;
  bool _guardando = false;

  @override
  void initState() {
    super.initState();

    _nombre.text = widget.nino.nombre;
    _apellido.text = widget.nino.apellido;
    _fechaNacimiento = widget.nino.fechaNacimiento;
    _sexo = widget.nino.sexo;
  }

  @override
  void dispose() {
    _nombre.dispose();
    _apellido.dispose();
    super.dispose();
  }

  Future<void> _elegirFecha() async {
    final hoy = DateTime.now();

    final fecha = await showDatePicker(
      context: context,
      initialDate: _fechaNacimiento,
      firstDate: DateTime(hoy.year - 16),
      lastDate: hoy,
    );

    if (fecha != null) {
      setState(() {
        _fechaNacimiento = fecha;
      });
    }
  }

  Future<void> _guardar() async {
    if (!_formulario.currentState!.validate()) {
      return;
    }

    final edad = Validaciones.calcularEdad(_fechaNacimiento);

    if (Validaciones.edadNino(edad) != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('La edad debe estar entre 7 y 12 años.'),
        ),
      );
      return;
    }

    setState(() {
      _guardando = true;
    });

    try {
      final ninoActualizado = Nino(
        id: widget.nino.id,
        nombre: _nombre.text.trim(),
        apellido: _apellido.text.trim(),
        fechaNacimiento: _fechaNacimiento,
        edad: edad,
        sexo: _sexo,
        apoderadoId: widget.nino.apoderadoId,
        fechaCreacion: widget.nino.fechaCreacion,
      );

      await _servicio.actualizarNino(ninoActualizado);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Perfil actualizado correctamente')),
      );

      Navigator.pop(context, true);
    } catch (error) {
      if (!mounted) return;

      final mensaje = error is ErrorAplicacion
          ? error.mensaje
          : 'No se pudo actualizar el perfil.';

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(mensaje)),
      );
    } finally {
      if (mounted) {
        setState(() {
          _guardando = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Editar perfil infantil'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formulario,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nombre,
                decoration: const InputDecoration(
                  labelText: 'Nombre',
                ),
                validator: (valor) =>
                    Validaciones.obligatorio(valor, 'nombre'),
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _apellido,
                decoration: const InputDecoration(
                  labelText: 'Apellido',
                ),
                validator: (valor) =>
                    Validaciones.obligatorio(valor, 'apellido'),
              ),

              const SizedBox(height: 16),

              OutlinedButton(
                onPressed: _guardando ? null : _elegirFecha,
                child: Text(
                  'Nacimiento: ${_fechaNacimiento.day}/'
                  '${_fechaNacimiento.month}/'
                  '${_fechaNacimiento.year}',
                ),
              ),

              Text(
                'Edad: ${Validaciones.calcularEdad(_fechaNacimiento)} años',
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                initialValue: _sexo,
                decoration: const InputDecoration(
                  labelText: 'Sexo',
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Femenino',
                    child: Text('Femenino'),
                  ),
                  DropdownMenuItem(
                    value: 'Masculino',
                    child: Text('Masculino'),
                  ),
                ],
                onChanged: _guardando
                    ? null
                    : (valor) {
                        if (valor != null) {
                          setState(() => _sexo = valor);
                        }
                      },
              ),

              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: _guardando ? null : _guardar,
                child: Text(
                  _guardando ? 'Guardando...' : 'Guardar cambios',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
