import 'package:flutter/material.dart';

import '../modelos/nino.dart';
import '../modelos/usuario.dart';
import '../servicios/servicio_usuarios.dart';
import '../utilidades/validaciones.dart';

class PantallaPerfil extends StatefulWidget {
  const PantallaPerfil({super.key, required this.usuario, this.nino});

  final Usuario usuario;
  final Nino? nino;

  @override
  State<PantallaPerfil> createState() => _PantallaPerfilState();
}

class _PantallaPerfilState extends State<PantallaPerfil> {
  final _servicioUsuarios = ServicioUsuarios();
  bool _cargando = true;
  String? _error;
  Usuario? _usuario;
  Nino? _nino;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    setState(() {
      _cargando = true;
      _error = null;
    });
    try {
      if (widget.nino != null) {
        final nino = await _servicioUsuarios.obtenerNinoDelApoderado(
          ninoId: widget.nino!.id,
          apoderadoId: widget.usuario.id,
        );
        setState(() {
          _nino = nino;
          _usuario = widget.usuario;
          _cargando = false;
        });
        return;
      }

      final usuario = await _servicioUsuarios.obtenerUsuario(widget.usuario.id);
      setState(() {
        _usuario = usuario;
        _cargando = false;
      });
    } on ErrorAplicacion catch (error) {
      setState(() {
        _error = error.mensaje;
        _cargando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mi perfil')),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text(_error!, textAlign: TextAlign.center))
              : _nino != null
                  ? _PerfilNino(nino: _nino!, apoderado: _usuario!)
                  : _PerfilUsuario(usuario: _usuario!),
    );
  }
}

class _PerfilUsuario extends StatelessWidget {
  const _PerfilUsuario({required this.usuario});

  final Usuario usuario;

  @override
  Widget build(BuildContext context) {
    final filas = <MapEntry<String, String>>[
      MapEntry('Nombre', usuario.nombre),
      MapEntry('Apellido', usuario.apellido),
      MapEntry('Correo', usuario.correo),
      MapEntry('Rol', usuario.rol),
      if (usuario.rut != null && usuario.rut!.isNotEmpty) MapEntry('RUT', usuario.rut!),
      if (usuario.telefono != null && usuario.telefono!.isNotEmpty)
        MapEntry('Teléfono', usuario.telefono!),
      if (usuario.esDentista && usuario.especialidad != null)
        MapEntry('Especialidad', usuario.especialidad!),
      if (usuario.esDentista && usuario.numeroRegistroProfesional != null)
        MapEntry('N.° de registro profesional', usuario.numeroRegistroProfesional!),
    ];

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text('🐝', textAlign: TextAlign.center, style: TextStyle(fontSize: 48)),
        const SizedBox(height: 12),
        ...filas.map((fila) => _FilaDato(titulo: fila.key, valor: fila.value)),
      ],
    );
  }
}

class _PerfilNino extends StatelessWidget {
  const _PerfilNino({required this.nino, required this.apoderado});

  final Nino nino;
  final Usuario apoderado;

  @override
  Widget build(BuildContext context) {
    final nacimiento =
        '${nino.fechaNacimiento.day}/${nino.fechaNacimiento.month}/${nino.fechaNacimiento.year}';
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text('🐝', textAlign: TextAlign.center, style: TextStyle(fontSize: 48)),
        const SizedBox(height: 12),
        _FilaDato(titulo: 'Nombre', valor: nino.nombre),
        _FilaDato(titulo: 'Apellido', valor: nino.apellido),
        _FilaDato(titulo: 'Fecha de nacimiento', valor: nacimiento),
        _FilaDato(titulo: 'Edad', valor: '${nino.edadActual} años'),
        _FilaDato(titulo: 'Sexo', valor: nino.sexo),
        _FilaDato(titulo: 'Apoderado asociado', valor: apoderado.nombreCompleto),
      ],
    );
  }
}

class _FilaDato extends StatelessWidget {
  const _FilaDato({required this.titulo, required this.valor});

  final String titulo;
  final String valor;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(valor, style: const TextStyle(fontSize: 16, color: Colors.black87)),
      ),
    );
  }
}
