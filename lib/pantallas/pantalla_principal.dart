import 'package:flutter/material.dart';
import 'pantalla_historial.dart';
import '../modelos/nino.dart';
import '../modelos/usuario.dart';
import '../servicios/servicio_auth.dart';
import 'pantalla_login.dart';
import 'pantalla_mis_hijos.dart';
import 'pantalla_perfil.dart';
import 'pantalla_cepillado.dart';

class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key, required this.usuario, this.nino});

  final Usuario usuario;
  final Nino? nino;

  Future<void> _cerrarSesion(BuildContext context) async {
    await ServicioAuth().cerrarSesion();
    if (!context.mounted) {
      return;
    }
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const PantallaLogin()),
      (ruta) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (nino != null) {
      return _InicioNino(
        nino: nino!,
        apoderado: usuario,
        alCerrarSesion: () => _cerrarSesion(context),
      );
    }
    if (usuario.esDentista) {
      return _InicioDentista(
        usuario: usuario,
        alCerrarSesion: () => _cerrarSesion(context),
      );
    }
    return _InicioApoderado(
      usuario: usuario,
      alCerrarSesion: () => _cerrarSesion(context),
    );
  }
}

class _InicioApoderado extends StatelessWidget {
  const _InicioApoderado({
    required this.usuario,
    required this.alCerrarSesion,
  });

  final Usuario usuario;
  final VoidCallback alCerrarSesion;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inicio apoderado')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Hola, ${usuario.nombre} 🐝',
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Desde aquí puedes ver a tus hijos y tu perfil.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PantallaMisHijos(apoderado: usuario),
                  ),
                );
              },
              child: const Text('Mis hijos'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PantallaPerfil(usuario: usuario),
                  ),
                );
              },
              child: const Text('Mi perfil'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: alCerrarSesion,
              child: const Text('Cerrar sesión'),
            ),
          ],
        ),
      ),
    );
  }
}

class _InicioNino extends StatelessWidget {
  const _InicioNino({
    required this.nino,
    required this.apoderado,
    required this.alCerrarSesion,
  });

  final Nino nino;
  final Usuario apoderado;
  final VoidCallback alCerrarSesion;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inicio niño')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('🐝', textAlign: TextAlign.center, style: TextStyle(fontSize: 72)),
            const SizedBox(height: 8),
            Text(
              'Hola, ${nino.nombre}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PantallaPerfil(
                      usuario: apoderado,
                      nino: nino,
                    ),
                  ),
                );
              },
              child: const Text('Mi perfil'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PantallaActividades()),
                );
              },  
              child: const Text('Actividades'),
            ),
            const SizedBox(height: 12),

            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PantallaCepillado(
                      childId: nino.id,
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.timer),
              label: const Text('Iniciar cepillado'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PantallaHistorial(
                      childId: nino.id,
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.history),
              label: const Text('Ver historial'),
            ),

            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: alCerrarSesion,
              child: const Text('Cerrar sesión'),
            ),
          ],
        ),
      ),
    );
  }
}

class _InicioDentista extends StatelessWidget {
  const _InicioDentista({
    required this.usuario,
    required this.alCerrarSesion,
  });

  final Usuario usuario;
  final VoidCallback alCerrarSesion;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inicio dentista')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Hola, ${usuario.nombre}',
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PantallaPerfil(usuario: usuario),
                  ),
                );
              },
              child: const Text('Mi perfil'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PantallaPacientes()),
                );
              },
              child: const Text('Pacientes'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: alCerrarSesion,
              child: const Text('Cerrar sesión'),
            ),
          ],
        ),
      ),
    );
  }
}

class PantallaActividades extends StatelessWidget {
  const PantallaActividades({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Actividades')),
      body: const Padding(
        padding: EdgeInsets.all(24),
        child: Center(
          child: Text(
            'Las actividades estarán disponibles en una próxima versión.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}

class PantallaPacientes extends StatelessWidget {
  const PantallaPacientes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pacientes')),
      body: const Padding(
        padding: EdgeInsets.all(24),
        child: Center(
          child: Text(
            'El módulo de pacientes estará disponible en una próxima versión.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
