
# Arquitectura del sistema - HappyBee

## 1. Descripción general

HappyBee es una aplicación móvil desarrollada con Flutter y Dart, orientada a niños de 7 a 12 años y sus apoderados.

La aplicación permite registrar usuarios, gestionar perfiles infantiles y realizar sesiones de cepillado guiadas. También permitirá almacenar el historial y las evidencias fotográficas mediante Firebase.

## 2. Arquitectura utilizada

El proyecto utiliza una arquitectura sencilla, separando el código en diferentes carpetas según su función.

- Pantallas: muestran la interfaz de usuario.
- Modelos: representan los datos de la aplicación.
- Servicios: realizan las operaciones con Firebase.
- Widgets: contienen componentes visuales reutilizables.
- Utilidades: contienen validaciones y funciones de apoyo.

Esta separación permite mantener el código organizado y facilita agregar nuevas funcionalidades.

## 3. Tecnologías

### Flutter y Dart
Se utilizan para desarrollar la interfaz y la lógica de la aplicación.

### Firebase Authentication
Permite registrar apoderados, iniciar sesión y cerrar sesión mediante correo electrónico y contraseña.

### Cloud Firestore
Almacena los perfiles de usuarios, perfiles infantiles y registros de cepillado.

### Firebase Storage
Almacenará las fotografías obtenidas durante las sesiones de cepillado.

### Cámara Android
Permitirá capturar fotografías reales durante una sesión activa, previa autorización.

### Git y GitHub
Se utilizan para guardar el historial de cambios y mantener el repositorio del proyecto.

## 4. Organización del código

La aplicación se organiza principalmente dentro de la carpeta lib.

### main.dart
Es el punto de entrada de la aplicación. Inicializa Firebase y carga la interfaz principal.

### modelos/
Contiene las clases que representan los datos, como usuarios y perfiles infantiles.

También se agregará un modelo para representar los registros de cepillado.

### pantallas/
Contiene las pantallas de bienvenida, inicio de sesión, registro, perfil infantil y panel principal.

Se agregarán las pantallas de cepillado guiado e historial.

### servicios/
Contiene las funciones para comunicarse con Firebase Authentication y Cloud Firestore.

Se agregarán los servicios necesarios para guardar sesiones y fotografías en Firebase Storage.

### widgets/
Contiene componentes visuales que pueden utilizarse en distintas pantallas.

### utilidades/
Contiene funciones para validar formularios y realizar operaciones de apoyo.

## 5. Funcionamiento general

1. El apoderado abre HappyBee.
2. La aplicación verifica si existe una sesión iniciada.
3. Si no existe, muestra la pantalla de autenticación.
4. El apoderado inicia sesión mediante Firebase Authentication.
5. La aplicación obtiene su perfil desde Firestore.
6. El apoderado puede registrar o seleccionar un perfil infantil.
7. El niño inicia una sesión de cepillado guiada.
8. Durante la sesión se puede solicitar una fotografía con la cámara.
9. La fotografía se almacena en Firebase Storage, si fue obtenida.
10. Los datos de la sesión se guardan en Firestore.
11. El apoderado puede consultar el historial de cepillado.

## 6. Manejo de datos

Firebase Authentication se encarga de identificar al usuario.

Cloud Firestore almacena la información de los apoderados, niños y sesiones.

Firebase Storage almacena las fotografías.

Los registros utilizan identificadores para relacionar cada niño y sus sesiones con el apoderado correspondiente.

## 7. Seguridad

La aplicación utilizará Firebase Security Rules para restringir el acceso a los datos.

Cada apoderado solamente podrá consultar y modificar sus propios perfiles infantiles y registros.

Las fotografías estarán protegidas mediante reglas de Firebase Storage.

No se almacenarán contraseñas directamente en Firestore.

## 8. Manejo de errores

La aplicación deberá mostrar mensajes cuando ocurra un problema, por ejemplo:

- Credenciales incorrectas.
- Fallo de conexión con Firebase.
- Error al guardar información.
- Permiso de cámara denegado.
- Cámara no disponible.
- Error al guardar una fotografía.

Si falla la cámara, el usuario podrá finalizar la sesión sin evidencia fotográfica.

## 9. Plataformas

El MVP está orientado a dispositivos Android.

No se contempla desarrollar una versión web ni iOS para esta evaluación.

## 10. Estado del proyecto

La aplicación cuenta con una base desarrollada durante la Evaluación 2.

En la Evaluación 3 se revisarán las funcionalidades existentes y se agregarán las sesiones de cepillado, la cámara, Firebase Storage y el historial.

Las funcionalidades pendientes se comprobarán mediante el plan de pruebas antes de considerarse terminadas.
