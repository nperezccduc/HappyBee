import 'package:cloud_firestore/cloud_firestore.dart';

class Usuario {
  Usuario({
    required this.id,
    required this.nombre,
    required this.apellido,
    required this.correo,
    required this.rol,
    this.rut,
    this.telefono,
    this.especialidad,
    this.numeroRegistroProfesional,
    this.fechaCreacion,
  });

  final String id;
  final String nombre;
  final String apellido;
  final String correo;
  final String rol;
  final String? rut;
  final String? telefono;
  final String? especialidad;
  final String? numeroRegistroProfesional;
  final DateTime? fechaCreacion;

  String get nombreCompleto => '$nombre $apellido';

  bool get esApoderado => rol == 'apoderado';
  bool get esDentista => rol == 'dentista';

  Map<String, dynamic> aMapa() {
    return {
      'nombre': nombre,
      'apellido': apellido,
      'correo': correo,
      'rol': rol,
      'rut': rut,
      'telefono': telefono,
      'especialidad': especialidad,
      'numeroRegistroProfesional': numeroRegistroProfesional,
      'fechaCreacion': fechaCreacion != null
          ? Timestamp.fromDate(fechaCreacion!)
          : FieldValue.serverTimestamp(),
    };
  }

  factory Usuario.desdeMapa(String id, Map<String, dynamic> datos) {
    return Usuario(
      id: id,
      nombre: (datos['nombre'] ?? '') as String,
      apellido: (datos['apellido'] ?? '') as String,
      correo: (datos['correo'] ?? '') as String,
      rol: (datos['rol'] ?? '') as String,
      rut: datos['rut'] as String?,
      telefono: datos['telefono'] as String?,
      especialidad: datos['especialidad'] as String?,
      numeroRegistroProfesional: datos['numeroRegistroProfesional'] as String?,
      fechaCreacion: _leerFecha(datos['fechaCreacion']),
    );
  }

  static DateTime? _leerFecha(dynamic valor) {
    if (valor is Timestamp) {
      return valor.toDate();
    }
    if (valor is DateTime) {
      return valor;
    }
    return null;
  }
}
