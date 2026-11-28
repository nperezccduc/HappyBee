import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'modelos/usuario.dart';
import 'pantallas/pantalla_bienvenida.dart';
import 'pantallas/pantalla_principal.dart';
import 'servicios/estado_firebase.dart';
import 'servicios/servicio_usuarios.dart';
import 'utilidades/validaciones.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await inicializarFirebase();
  runApp(const AplicacionHappyBee());
}

class AplicacionHappyBee extends StatelessWidget {
  const AplicacionHappyBee({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HappyBee',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFE082),
          primary: const Color(0xFFFFD54F),
          secondary: const Color(0xFF81D4FA),
          surface: const Color(0xFFFFF8E1),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF8E1),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFD54F),
          foregroundColor: Colors.black87,
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
            backgroundColor: const Color(0xFF81D4FA),
            foregroundColor: Colors.black87,
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
            foregroundColor: Colors.black87,
            side: const BorderSide(color: Colors.black87, width: 1.4),
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF81D4FA),
          foregroundColor: Colors.black87,
        ),
        useMaterial3: true,
      ),
      home: const GestorSesion(),
    );
  }
}

class GestorSesion extends StatelessWidget {
  const GestorSesion({super.key});

  @override
  Widget build(BuildContext context) {
    if (!EstadoFirebase.listo) {
      return const PantallaBienvenida();
    }

    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final usuarioAuth = snapshot.data;
        if (usuarioAuth == null) {
          return const PantallaBienvenida();
        }

        return FutureBuilder<Usuario>(
          future: ServicioUsuarios().obtenerUsuario(usuarioAuth.uid),
          builder: (context, perfil) {
            if (perfil.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
            if (perfil.hasError || !perfil.hasData) {
              final mensaje = perfil.error is ErrorAplicacion
                  ? (perfil.error as ErrorAplicacion).mensaje
                  : 'No se encontró el perfil del usuario.';
              return Scaffold(
                body: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(mensaje, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18)),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () async {
                          await FirebaseAuth.instance.signOut();
                        },
                        child: const Text('Volver al inicio'),
                      ),
                    ],
                  ),
                ),
              );
            }
            return PantallaPrincipal(usuario: perfil.data!);
          },
        );
      },
    );
  }
}
