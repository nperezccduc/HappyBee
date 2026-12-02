
# Guía de instalación - HappyBee

## 1. Descripción

Este documento explica los pasos necesarios para preparar el entorno de desarrollo, configurar Firebase y ejecutar HappyBee.

HappyBee es una aplicación móvil desarrollada en Flutter y Dart, orientada a dispositivos Android.

## 2. Requisitos

Para ejecutar el proyecto se necesita:

- Flutter SDK instalado.
- Dart SDK (incluido con Flutter).
- Visual Studio Code o Android Studio.
- Android SDK.
- Un emulador o dispositivo Android.
- Conexión a Internet.
- Acceso al proyecto Firebase autorizado.

## 3. Descargar el proyecto

El código fuente se encuentra en GitHub:

https://github.com/nperezccduc/HappyBee

Para descargarlo mediante Git:

```bash
git clone https://github.com/nperezccduc/HappyBee.git
```

Entrar a la carpeta del proyecto:

```bash
cd HappyBee
```

## 4. Instalar dependencias

Abrir una terminal dentro del proyecto y ejecutar:

```bash
flutter pub get
```

Este comando descarga las dependencias declaradas en pubspec.yaml.

## 5. Configuración de Firebase

HappyBee utiliza:

- Firebase Authentication para registrar apoderados e iniciar sesión.
- Cloud Firestore para almacenar perfiles y sesiones.
- Firebase Storage para almacenar fotografías.

Para configurar el proyecto:

1. Acceder a Firebase Console.
2. Seleccionar un proyecto Firebase autorizado.
3. Habilitar Authentication con correo y contraseña.
4. Crear la base de datos Cloud Firestore.
5. Habilitar Firebase Storage.
6. Configurar las reglas de seguridad correspondientes.
7. Vincular la aplicación Android con Firebase.

El identificador Android de HappyBee es:

com.happybeeev2.app

Para generar la configuración mediante FlutterFire CLI:

```bash
flutterfire configure --platforms=android
```

Este procedimiento genera el archivo:

lib/firebase_options.dart

También debe comprobarse la configuración Android de Firebase.

La aplicación requiere una configuración Firebase válida para iniciar correctamente.

## 6. Ejecutar la aplicación

Conectar un dispositivo Android o iniciar un emulador.

Comprobar los dispositivos disponibles:

```bash
flutter devices
```

Ejecutar la aplicación:

```bash
flutter run
```

Si existen varios dispositivos, seleccionar el dispositivo Android correspondiente.

## 7. Comprobar errores

Para revisar el proyecto:

```bash
flutter analyze
```

Si aparecen problemas de dependencias:

```bash
flutter clean
flutter pub get
```

Después se puede intentar ejecutar nuevamente la aplicación.

## 8. Generar APK

Una vez finalizada y probada la aplicación, generar el APK de distribución:

```bash
flutter build apk --release
```

El archivo generado se encontrará normalmente en:

build/app/outputs/flutter-apk/app-release.apk

## 9. Generar Android App Bundle

Para generar el AAB:

```bash
flutter build appbundle --release
```

El archivo se encontrará normalmente en:

build/app/outputs/bundle/release/app-release.aab

Antes de generar los paquetes definitivos será necesario configurar y comprobar la firma release.

Las claves de firma y sus contraseñas no deben subirse a GitHub.

## 10. Problemas frecuentes

### Firebase no está configurado
Comprobar firebase_options.dart y la inicialización de Firebase.

### No se encuentran las dependencias
Ejecutar flutter pub get.

### No aparece un dispositivo
Verificar que el emulador esté iniciado o que el teléfono tenga habilitada la depuración USB.

### Error al compilar
Ejecutar flutter analyze y revisar los mensajes de la terminal.

## 11. Estado del documento

Esta guía describe el procedimiento previsto para instalar y ejecutar HappyBee.

La configuración definitiva de Firebase, la firma release y la instalación del APK deberán comprobarse durante las pruebas finales de la Evaluación 3.
