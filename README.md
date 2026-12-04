# 🐝 HappyBee

**HappyBee** es una aplicación móvil desarrollada en Flutter que busca fomentar buenos hábitos de higiene dental en niños de 7 a 12 años mediante sesiones guiadas de cepillado y seguimiento por parte de sus apoderados.

Proyecto académico desarrollado para la **Evaluación 3 de Desarrollo de Aplicaciones Móviles**.

## Funcionalidades

- Registro, inicio y cierre de sesión de apoderados mediante Firebase Authentication.
- Creación, consulta y edición de perfiles infantiles.
- Almacenamiento de usuarios y perfiles en Cloud Firestore.
- Temporizador de cepillado de 120 segundos.
- Instrucciones de cepillado divididas en cuatro zonas dentales.
- Solicitud aleatoria de fotografía durante la sesión.
- Posibilidad de omitir la fotografía o continuar cuando se deniega el permiso de cámara.
- Registro de sesiones con fecha, duración, estado y perfil infantil asociado.
- Historial de cepillados y resumen de sesiones completadas e interrumpidas.

## Tecnologías utilizadas

| Tecnología | Función |
|---|---|
| Flutter | Desarrollo de la aplicación móvil |
| Dart | Lenguaje de programación |
| Firebase Authentication | Autenticación de apoderados |
| Cloud Firestore | Almacenamiento de perfiles y sesiones |
| Camera | Captura de fotografías |
| Git y GitHub | Control de versiones y distribución |
| Android Studio | Emulador para pruebas |

## Instalación y ejecución

### Requisitos

- Flutter SDK instalado.
- Android Studio y un emulador Android.
- Conexión a Internet.
- Configuración del proyecto Firebase.

### Clonar el proyecto

```bash
git clone https://github.com/nperezccduc/HappyBee.git
cd HappyBee
```

### Instalar dependencias

```bash
flutter pub get
```

### Ejecutar la aplicación

```bash
flutter run
```

Para ejecutar el proyecto con otro entorno Firebase, es necesario configurar `firebase_options.dart`, registrar la aplicación Android, habilitar Firebase Authentication y Cloud Firestore, y aplicar las reglas de seguridad correspondientes.

## Estructura del proyecto

```text
lib/
├── main.dart
├── modelos/
│   ├── nino.dart
│   └── sesion_cepillado.dart
├── pantallas/
│   ├── pantalla_login.dart
│   ├── pantalla_registro.dart
│   ├── pantalla_principal.dart
│   ├── pantalla_cepillado.dart
│   ├── pantalla_camara.dart
│   └── pantalla_historial.dart
├── servicios/
│   ├── servicio_auth.dart
│   ├── servicio_usuarios.dart
│   └── servicio_cepillado.dart
├── utilidades/
└── widgets/
```

El proyecto separa la interfaz de usuario, los modelos de datos y los servicios encargados de comunicarse con Firebase.

## Base de datos

HappyBee utiliza Cloud Firestore con las siguientes colecciones principales:

**usuarios:** almacena la información de los apoderados.

**ninos:** almacena los perfiles infantiles asociados a cada apoderado.

**brushing_sessions:** almacena las sesiones de cepillado, incluyendo:

- `childId`: identificador del niño.
- `apoderadoUid`: identificador del apoderado.
- `fecha`: fecha y hora.
- `duracion`: duración del cepillado en segundos.
- `estado`: completada o interrumpida.
- `evidenciaUrl`: referencia de fotografía, cuando existe.
- `estadoEvidencia`: estado de la evidencia fotográfica.

## Pruebas realizadas

Se realizaron pruebas funcionales utilizando el emulador Android, incluyendo:

- Registro e inicio de sesión.
- Creación y edición de perfiles infantiles.
- Persistencia de información en Firestore.
- Inicio y finalización del temporizador.
- Captura mediante cámara virtual.
- Manejo de permiso de cámara denegado.
- Almacenamiento de sesiones completadas e interrumpidas.
- Consulta de historial por perfil infantil.
- Generación e instalación del APK release.

Las pruebas se documentan en `tasks/test-plan.md` y las capturas disponibles se encuentran en `screenshots/`.

La prueba específica de acceso no autorizado entre distintos apoderados requiere validación mediante reglas de Firestore.

## APK release — v1.0.0

La aplicación cuenta con una versión release preparada para Android.

**[Descargar HappyBee v1.0.0](https://github.com/nperezccduc/HappyBee/releases/tag/v1.0.0)**

Archivo: `app-release.apk`

Tamaño aproximado: 51,9 MB.

Para generar nuevamente el APK:

```bash
flutter clean
flutter pub get
flutter build apk --release
```

Archivo generado:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Android App Bundle (AAB)

Se configuró una firma release para generar el paquete Android App Bundle.

Comando:

```bash
flutter build appbundle --release
```

Ubicación:

```text
build/app/outputs/bundle/release/app-release.aab
```

El AAB generado tiene un tamaño aproximado de 53,4 MB.

Las claves privadas, el archivo keystore y las contraseñas de firma no deben publicarse en el repositorio.

## Limitaciones conocidas

- Firebase Storage no se habilitó porque el proyecto solicitaba configurar facturación mediante el plan Blaze.
- Las fotografías capturadas no se almacenan en Firebase Storage en esta versión.
- Las sesiones sin evidencia remota se registran con `evidenciaUrl: null` y `estadoEvidencia: sin_evidencia`.
- La cámara se probó utilizando VirtualScene del emulador Android.
- La validación de cámara e instalación en un dispositivo Android físico está pendiente.
- Se trata de un prototipo académico que requiere validaciones adicionales antes de utilizar datos reales de menores.

## Documentación SDD

El proyecto utiliza documentación basada en **Spec-Driven Development (SDD)**.

Los principales archivos son:

- `requirements.md`: requerimientos del sistema.
- `specs/`: especificaciones de funcionalidades.
- `tasks/implementation-plan.md`: planificación de implementación.
- `tasks/test-plan.md`: plan y matriz de pruebas.
- `docs/architecture.md`: arquitectura de la aplicación.
- `docs/database-model.md`: modelo de datos.
- `docs/installation.md`: guía de instalación.
- `docs/user-manual.md`: manual de usuario.

## Repositorio y versiones

**Repositorio:** https://github.com/nperezccduc/HappyBee

**Historial de commits:** https://github.com/nperezccduc/HappyBee/commits/master/

**Versión publicada:** https://github.com/nperezccduc/HappyBee/releases/tag/v1.0.0

## Objetivo del proyecto

HappyBee busca que el cepillado dental infantil sea una actividad más sencilla, entretenida y organizada, ofreciendo una experiencia guiada para los niños y herramientas de seguimiento para sus apoderados.

**Proyecto desarrollado con fines académicos — 2026.**