
import 'package:flutter/material.dart';

import '../modelos/sesion_cepillado.dart';
import '../servicios/servicio_cepillado.dart';

class PantallaHistorial extends StatefulWidget {
  final String childId;

  const PantallaHistorial({
    super.key,
    required this.childId,
  });

  @override
  State<PantallaHistorial> createState() =>
      _PantallaHistorialState();
}

class _PantallaHistorialState extends State<PantallaHistorial> {
  final ServicioCepillado servicio = ServicioCepillado();

  late Future<List<SesionCepillado>> historial;

  @override
  void initState() {
    super.initState();
    cargarHistorial();
  }

  void cargarHistorial() {
    historial = servicio.obtenerHistorial(widget.childId);
  }

  void actualizarHistorial() {
    setState(() {
      cargarHistorial();
    });
  }

  String formatoFecha(DateTime fecha) {
    String dia = fecha.day.toString().padLeft(2, '0');
    String mes = fecha.month.toString().padLeft(2, '0');
    String hora = fecha.hour.toString().padLeft(2, '0');
    String minuto = fecha.minute.toString().padLeft(2, '0');

    return '$dia/$mes/${fecha.year} - $hora:$minuto';
  }

  String formatoDuracion(int segundos) {
    int minutos = segundos ~/ 60;
    int restantes = segundos % 60;

    return '${minutos.toString().padLeft(2, '0')}:'
        '${restantes.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E1),
      appBar: AppBar(
        title: const Text('Historial de cepillado'),
        backgroundColor: Colors.amber,
      ),
      body: FutureBuilder<List<SesionCepillado>>(
        future: historial,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('No se pudo cargar el historial'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: actualizarHistorial,
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          final sesiones = snapshot.data ?? [];

          if (sesiones.isEmpty) {
            return const Center(
              child: Text(
                'Todavía no hay sesiones registradas.',
                textAlign: TextAlign.center,
              ),
            );
          }

          int completadas = sesiones
              .where((s) => s.estado == 'completada')
              .length;

          return RefreshIndicator(
            onRefresh: () async {
              actualizarHistorial();
              await historial;
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  color: Colors.amber.shade100,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        const Text(
                          'Resumen de cepillados',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Total de sesiones: ${sesiones.length}',
                        ),
                        Text(
                          'Sesiones completadas: $completadas',
                        ),
                        Text(
                          'Sesiones interrumpidas: '
                          '${sesiones.length - completadas}',
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Sesiones registradas',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                ...sesiones.map((sesion) {
                  bool completada =
                      sesion.estado == 'completada';

                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: Icon(
                        completada
                            ? Icons.check_circle
                            : Icons.info,
                        color: completada
                            ? Colors.green
                            : Colors.orange,
                        size: 32,
                      ),
                      title: Text(
                        completada
                            ? 'Cepillado completado'
                            : 'Cepillado interrumpido',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        'Fecha: ${formatoFecha(sesion.fecha)}\n'
                        'Duración: ${formatoDuracion(sesion.duracion)}',
                      ),
                      isThreeLine: true,
                    ),
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }
}
