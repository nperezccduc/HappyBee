
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';

class PantallaCamara extends StatefulWidget {
  const PantallaCamara({super.key});

  @override
  State<PantallaCamara> createState() => _PantallaCamaraState();
}

class _PantallaCamaraState extends State<PantallaCamara> {
  CameraController? controlador;
  bool cargando = true;
  bool tomandoFoto = false;
  String? error;

  @override
  void initState() {
    super.initState();
    iniciarCamara();
  }

  Future<void> iniciarCamara() async {
    try {
      final camaras = await availableCameras();

      if (camaras.isEmpty) {
        throw Exception('No se encontraron cámaras.');
      }

      controlador = CameraController(
        camaras.first,
        ResolutionPreset.medium,
        enableAudio: false,
      );

      await controlador!.initialize();

      if (!mounted) return;

      setState(() {
        cargando = false;
      });
    } on CameraException catch (e) {
      if (!mounted) return;

      setState(() {
        error = 'Error de cámara: ${e.code}';
        cargando = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        error = 'No se pudo abrir la cámara.';
        cargando = false;
      });
    }
  }

  Future<void> tomarFoto() async {
    if (controlador == null || tomandoFoto) return;

    try {
      setState(() {
        tomandoFoto = true;
      });

      final foto = await controlador!.takePicture();

      if (!mounted) return;

      Navigator.pop(context, foto.path);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo tomar la fotografía.'),
        ),
      );

      setState(() {
        tomandoFoto = false;
      });
    }
  }

  @override
  void dispose() {
    controlador?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cámara HappyBee'),
      ),
      body: Center(
        child: cargando
            ? const CircularProgressIndicator()
            : error != null
                ? Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      error!,
                      textAlign: TextAlign.center,
                    ),
                  )
                : Column(
                    children: [
                      Expanded(
                        child: CameraPreview(controlador!),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed:
                            tomandoFoto ? null : tomarFoto,
                        icon: const Icon(Icons.camera_alt),
                        label: const Text('Tomar fotografía'),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
      ),
    );
  }
}
