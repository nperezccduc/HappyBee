import 'package:flutter/material.dart';

import '../modelos/nino.dart';
import '../modelos/usuario.dart';
import '../servicios/servicio_usuarios.dart';
import '../utilidades/validaciones.dart';
import 'pantalla_principal.dart';
import 'pantalla_registro_nino.dart';
import 'pantalla_editar_nino.dart';

class PantallaMisHijos extends StatefulWidget {
  const PantallaMisHijos({super.key, required this.apoderado});

  final Usuario apoderado;

  @override
  State<PantallaMisHijos> createState() => _PantallaMisHijosState();
}

class _PantallaMisHijosState extends State<PantallaMisHijos> {
  final _servicioUsuarios = ServicioUsuarios();
  bool _cargando = true;
  String? _error;
  List<Nino> _ninos = [];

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
      final ninos = await _servicioUsuarios.obtenerNinosDelApoderado(widget.apoderado.id);
      setState(() {
        _ninos = ninos;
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
      appBar: AppBar(title: const Text('Mis hijos')),
      body: _construirCuerpo(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PantallaRegistroNino(apoderado: widget.apoderado),
            ),
          );
          if (mounted) {
            _cargar();
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('Registrar hijo'),
      ),
    );
  }

  Widget _construirCuerpo() {
    if (_cargando) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(_error!, textAlign: TextAlign.center),
        ),
      );
    }
    if (_ninos.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Todavía no existen perfiles de niños asociados a esta cuenta.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
      itemCount: _ninos.length,
      itemBuilder: (context, indice) {
        final nino = _ninos[indice];
        return Card(
          child: ListTile(
            leading: const Text('🐝', style: TextStyle(fontSize: 28)),
            title: Text(nino.nombreCompleto),
            subtitle: Text('Edad: ${nino.edadActual} años'),
            trailing: IconButton(icon: const Icon(Icons.edit),
            tooltip: 'Editar perfil del niño',
            onPressed: () async {
              final actualizado = await Navigator.push<bool>(
                context,
                MaterialPageRoute(
                  builder: (context) => PantallaEditarNino(nino: nino),
                ),
                
              );

              if (actualizado == true) {
                _cargar();
              }
            },
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PantallaPrincipal(
                    usuario: widget.apoderado,
                    nino: nino,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
