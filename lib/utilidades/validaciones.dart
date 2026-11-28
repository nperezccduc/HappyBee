class Validaciones {
  static String? obligatorio(String? valor, String nombreCampo) {
    if (valor == null || valor.trim().isEmpty) {
      return 'El campo $nombreCampo es obligatorio.';
    }
    return null;
  }

  static String? correo(String? valor) {
    final obligatorioCorreo = obligatorio(valor, 'correo electrónico');
    if (obligatorioCorreo != null) {
      return obligatorioCorreo;
    }

    final correo = valor!.trim();
    final expresion = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!expresion.hasMatch(correo)) {
      return 'El correo no tiene un formato válido.';
    }
    return null;
  }

  static String? contrasena(String? valor) {
    final obligatorioContrasena = obligatorio(valor, 'contraseña');
    if (obligatorioContrasena != null) {
      return obligatorioContrasena;
    }

    final texto = valor!.trim();
    if (texto.length < 8) {
      return 'La contraseña debe tener al menos 8 caracteres.';
    }
    if (!RegExp(r'[A-Za-z]').hasMatch(texto)) {
      return 'La contraseña debe incluir al menos una letra.';
    }
    if (!RegExp(r'[0-9]').hasMatch(texto)) {
      return 'La contraseña debe incluir al menos un número.';
    }
    return null;
  }

  static String? confirmacionContrasena(String? valor, String contrasena) {
    final obligatorioConfirmacion = obligatorio(valor, 'confirmación de contraseña');
    if (obligatorioConfirmacion != null) {
      return obligatorioConfirmacion;
    }
    if (valor!.trim() != contrasena.trim()) {
      return 'Las contraseñas no coinciden.';
    }
    return null;
  }

  static String? telefono(String? valor) {
    final obligatorioTelefono = obligatorio(valor, 'teléfono');
    if (obligatorioTelefono != null) {
      return obligatorioTelefono;
    }
    final digitos = valor!.replaceAll(RegExp(r'[^0-9]'), '');
    if (digitos.length < 8) {
      return 'Ingresa un teléfono válido.';
    }
    return null;
  }

  static String? rut(String? valor) {
    final obligatorioRut = obligatorio(valor, 'RUT');
    if (obligatorioRut != null) {
      return obligatorioRut;
    }

    final limpio = valor!.replaceAll(RegExp(r'[^0-9kK]'), '').toUpperCase();
    if (limpio.length < 8 || limpio.length > 9) {
      return 'Ingresa un RUT válido.';
    }

    final cuerpo = limpio.substring(0, limpio.length - 1);
    final dvIngresado = limpio[limpio.length - 1];
    if (int.tryParse(cuerpo) == null) {
      return 'Ingresa un RUT válido.';
    }

    var suma = 0;
    var multiplicador = 2;
    for (var i = cuerpo.length - 1; i >= 0; i--) {
      suma += int.parse(cuerpo[i]) * multiplicador;
      multiplicador = multiplicador == 7 ? 2 : multiplicador + 1;
    }

    final resto = 11 - (suma % 11);
    final dvCalculado = resto == 11
        ? '0'
        : resto == 10
            ? 'K'
            : resto.toString();

    if (dvCalculado != dvIngresado) {
      return 'El RUT ingresado no es válido.';
    }
    return null;
  }

  static int calcularEdad(DateTime fechaNacimiento) {
    final hoy = DateTime.now();
    var edad = hoy.year - fechaNacimiento.year;
    final aunNoCumple = hoy.month < fechaNacimiento.month ||
        (hoy.month == fechaNacimiento.month && hoy.day < fechaNacimiento.day);
    if (aunNoCumple) {
      edad--;
    }
    return edad;
  }

  static String? edadNino(int edad) {
    if (edad < 7 || edad > 12) {
      return 'Solo se pueden registrar niños de 7 a 12 años.';
    }
    return null;
  }
}

class ErrorAplicacion implements Exception {
  ErrorAplicacion(this.mensaje);

  final String mensaje;

  @override
  String toString() => mensaje;
}
