import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';
import 'package:flutter/foundation.dart';


class EstadoFirebase {
  static bool listo = false;
  static String? detalleError;
}

Future<void> inicializarFirebase() async {
  try {
    await Firebase.initializeApp(
    
      options: DefaultFirebaseOptions.currentPlatform,
    );
    EstadoFirebase.listo = true;
    EstadoFirebase.detalleError = null;
  } catch (error) {
    EstadoFirebase.listo = false;
    EstadoFirebase.detalleError = error.toString();
    debugPrint(
      'HappyBee: Firebase no está configurado todavía. '
      'Ejecuta FlutterFire CLI. Detalle: $error',
    );
  }
}

String mensajeFirebaseNoConfigurado() {
  return 'Firebase todavía no está configurado. '
      'Sigue las instrucciones del archivo README.md para conectar el proyecto '
      'con FlutterFire CLI.';
}
