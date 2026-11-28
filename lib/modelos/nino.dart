import 'package:cloud_firestore/cloud_firestore.dart';

import '../utilidades/validaciones.dart';

class Nino {
  Nino({
    required this.id,
    required this.nombre,
    required this.apellido,
    required this.fechaNacimiento,
    required this.edad,
    required this.sexo,
    required this.apoderadoId,
    this.fechaCreacion,
  });

  final String id;
  final String nombre;
  final String apellido;
  final DateTime fechaNacimiento;
  final int edad;
  final String sexo;
  final String apoderadoId;
  final DateTime? fechaCreacion;

  String get nombreCompleto => '$nombre $apellido';

  int get edadActual => Validaciones.calcularEdad(fechaNacimiento);

  Map<String, dynamic> aMapa() {
    return {
      'nombre': nombre,
      'apellido': apellido,
      'fechaNacimiento': Timestamp.fromDate(fechaNacimiento),
      'edad': edad,
      'sexo': sexo,
      'apoderadoId': apoderadoId,
      'fechaCreacion': fechaCreacion != null
          ? Timestamp.fromDate(fechaCreacion!)
          : FieldValue.serverTimestamp(),
    };
  }

  factory Nino.desdeMapa(String id, Map<String, dynamic> datos) {
    final fechaNacimiento = _leerFecha(datos['fechaNacimiento']) ?? DateTime.now();
    return Nino(
      id: id,
      nombre: (datos['nombre'] ?? '') as String,
      apellido: (datos['apellido'] ?? '') as String,
      fechaNacimiento: fechaNacimiento,
      edad: (datos['edad'] as num?)?.toInt() ?? Validaciones.calcularEdad(fechaNacimiento),
      sexo: (datos['sexo'] ?? '') as String,
      apoderadoId: (datos['apoderadoId'] ?? '') as String,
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
