
import 'package:cloud_firestore/cloud_firestore.dart';

class SesionCepillado {
  final String id;
  final String childId;
  final String apoderadoUid;
  final DateTime fecha;
  final int duracion;
  final String estado;
  final String estadoEvidencia;

  SesionCepillado({
    required this.id,
    required this.childId,
    required this.apoderadoUid,
    required this.fecha,
    required this.duracion,
    required this.estado,
    this.estadoEvidencia = 'sin_evidencia',
  });

  Map<String, dynamic> aMapa() {
    return {
      'childId': childId,
      'apoderadoUid': apoderadoUid,
      'fecha': Timestamp.fromDate(fecha),
      'duracion': duracion,
      'estado': estado,
      'evidenciaUrl': null,
      'estadoEvidencia': estadoEvidencia,
    };
  }

  factory SesionCepillado.desdeMapa(
    String id,
    Map<String, dynamic> datos,
  ) {
    return SesionCepillado(
      id: id,
      childId: datos['childId'] as String,
      apoderadoUid: datos['apoderadoUid'] as String,
      fecha: (datos['fecha'] as Timestamp).toDate(),
      duracion: (datos['duracion'] as num).toInt(),
      estado: datos['estado'] as String,
      estadoEvidencia:
          datos['estadoEvidencia'] as String? ?? 'sin_evidencia',
    );
  }
}
