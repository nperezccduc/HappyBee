
import 'dart:async';
import 'package:flutter/material.dart';
import 'dart:math';
import 'pantalla_camara.dart';

class PantallaCepillado extends StatefulWidget {
  const PantallaCepillado({super.key});

  @override
  State<PantallaCepillado> createState() => _PantallaCepilladoState();
  
}

class _PantallaCepilladoState extends State<PantallaCepillado> {
  final int momentoFoto = 30 + Random().nextInt(61);

bool fotoSolicitada = false;
String? rutaFoto;
  int segundos = 120;
  Timer? temporizador;
  bool iniciado = false;
  bool terminado = false;

  final List<String> zonas = [
  'Zona 1: Dientes superiores',
  'Zona 2: Dientes inferiores',
  'Zona 3: Parte interna',
  'Zona 4: Superficies de masticación',
];

  final List<String> instrucciones = [
  'Cepilla desde la encía hacia abajo con movimientos suaves.',
  'Cepilla desde la encía hacia arriba con movimientos suaves.',
  'Limpia suavemente la cara interna de los dientes.',
  'Realiza movimientos cortos sobre las superficies de masticación.',
];

  String obtenerInstruccion(){
    int transcurridos = 120 - segundos;
    int indice = transcurridos ~/ 30;

    if (indice > 3) indice = 3;

    return instrucciones[indice];
  }

  
void iniciarCepillado() {
  if (iniciado || terminado) return;

  setState(() {
    iniciado = true;
  });

  arrancarTemporizador();
}

Future<void> solicitarFoto() async {
  final aceptar = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      title: const Text('¡Momento de una fotografía!'),
      content: const Text(
        'HappyBee quiere utilizar la cámara para '
        'registrar una evidencia del cepillado. '
        'Puedes continuar sin tomarla.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Omitir'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Usar cámara'),
        ),
      ],
    ),
  );

  if (!mounted || !iniciado) return;

  if (aceptar == true) {
    try {
      final resultado = await Navigator.push<String>(
        context,
        MaterialPageRoute(
          builder: (context) => const PantallaCamara(),
        ),
      );

      if (!mounted || !iniciado) return;

      if (resultado != null) {
        setState(() {
          rutaFoto = resultado;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Fotografía capturada correctamente'),
          ),
        );
      }
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo utilizar la cámara'),
        ),
      );
    }
  }

  if (mounted && iniciado && !terminado) {
    arrancarTemporizador();
  }
}


void arrancarTemporizador() {
  temporizador?.cancel();

  temporizador = Timer.periodic(
    const Duration(seconds: 1),
    (timer) {
      if (!mounted || !iniciado) {
        timer.cancel();
        return;
      }

      setState(() {
        segundos--;
      });

      if (segundos <= 0) {
        timer.cancel();

        setState(() {
          segundos = 0;
          iniciado = false;
          terminado = true;
        });
        return;
      }

      final transcurridos = 120 - segundos;

      if (!fotoSolicitada && transcurridos >= momentoFoto) {
        fotoSolicitada = true;
        timer.cancel();
        solicitarFoto();
      }
    },
  );
}

  void finalizarCepillado() {
    temporizador?.cancel();

    setState(() {
      iniciado = false;
      terminado = true;
    });
  }

  String obtenerZona() {
    int transcurridos = 120 - segundos;
    int indice = transcurridos ~/ 30;

    if (indice > 3) indice = 3;

    return zonas[indice];
  }

  String formatoTiempo() {
    int minutos = segundos ~/ 60;
    int resto = segundos % 60;

    return '${minutos.toString().padLeft(2, '0')}:'
        '${resto.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    temporizador?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cepillado HappyBee'),
        backgroundColor: Colors.amber,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '¡Hora de cepillarse!',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 200,
                  height: 200,
                  child: CircularProgressIndicator(
                    value: segundos / 120,
                    strokeWidth: 12,
                    color: Colors.amber,
                    backgroundColor: Colors.amber.shade100,
                  ),
                ),

                Text(
                  formatoTiempo(),
                  style: const TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            Text(
              obtenerZona(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

             Text(
              obtenerInstruccion(),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
              
            ),

            const SizedBox(height: 35),

            if (!iniciado && !terminado)
              ElevatedButton(
                onPressed: iniciarCepillado,
                child: const Text('Iniciar cepillado'),
              ),

            if (iniciado)
              ElevatedButton(
                onPressed: finalizarCepillado,
                child: const Text('Finalizar antes'),
              ),

            if (terminado) ...[
              Text(
                segundos == 0
                    ? '¡Cepillado completado!'
                    : 'Cepillado interrumpido',
                style: const TextStyle(fontSize: 20),
              ),

              const SizedBox(height: 15),

              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Volver'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

