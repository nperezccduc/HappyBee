import 'package:flutter/material.dart';

class CampoTexto extends StatelessWidget {
  const CampoTexto({
    super.key,
    required this.controlador,
    required this.etiqueta,
    this.textoAyuda,
    this.icono,
    this.teclado = TextInputType.text,
    this.esContrasena = false,
    this.soloLectura = false,
    this.habilitado = true,
    this.validador,
    this.maxLineas = 1,
  });

  final TextEditingController controlador;
  final String etiqueta;
  final String? textoAyuda;
  final IconData? icono;
  final TextInputType teclado;
  final bool esContrasena;
  final bool soloLectura;
  final bool habilitado;
  final String? Function(String?)? validador;
  final int maxLineas;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controlador,
        keyboardType: teclado,
        obscureText: esContrasena,
        readOnly: soloLectura,
        enabled: habilitado,
        maxLines: maxLineas,
        validator: validador,
        style: const TextStyle(color: Colors.black87, fontSize: 16),
        decoration: InputDecoration(
          labelText: etiqueta,
          hintText: textoAyuda,
          prefixIcon: icono == null ? null : Icon(icono, color: Colors.black87),
          filled: true,
          fillColor: Colors.white,
          labelStyle: const TextStyle(color: Colors.black87),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFF81D4FA), width: 1.4),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFFBC02D), width: 2),
          ),
        ),
      ),
    );
  }
}
