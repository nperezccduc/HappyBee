
# Requerimientos - HappyBee

## 1. Descripción
HappyBee es una aplicación móvil desarrollada en Flutter que busca ayudar a niños de 7 a 12 años a mantener hábitos de higiene bucal, con seguimiento de sus apoderados.

## 2. Objetivo
Desarrollar una aplicación Android que permita registrar perfiles infantiles, realizar sesiones de cepillado guiadas y guardar los resultados en Firebase.

## 3. Requerimientos funcionales

### RF-01 / RF-02: Autenticación
El apoderado podrá registrarse, iniciar sesión y cerrar sesión mediante Firebase Authentication.

### RF-03: Perfil infantil
El apoderado podrá crear, consultar y modificar al menos un perfil infantil asociado a su cuenta.

### RF-05: Registro de cepillado
La aplicación guardará la fecha, duración, estado y perfil infantil de cada sesión.

### RF-06: Guía interactiva
La aplicación contará con un temporizador de aproximadamente 2 minutos para guiar el cepillado.

### RF-07: Técnica de cepillado
La aplicación mostrará instrucciones visuales de cepillado por zonas y movimiento de barrido.

### RF-08: Evidencia con cámara
Durante una sesión activa se podrá solicitar una fotografía aleatoriamente utilizando la cámara real del dispositivo, previa autorización.

### RF-26: Panel del apoderado
El apoderado podrá revisar los perfiles infantiles y el historial de sesiones.

## 4. Tecnologías
- Flutter y Dart
- Firebase Authentication
- Cloud Firestore
- Firebase Storage
- Git y GitHub

## 5. Restricciones
- La aplicación estará orientada a Android.
- Los datos deben mantenerse después de cerrar la aplicación.
- Cada apoderado solo podrá acceder a sus propios datos.
- Las fotografías se almacenarán de forma restringida.
- Se utilizarán datos ficticios para las pruebas.
