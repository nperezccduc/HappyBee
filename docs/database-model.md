
# Modelo de datos - HappyBee

## 1. Objetivo

Definir cómo se organizará la información de HappyBee en Cloud Firestore y Firebase Storage.

El sistema permitirá guardar apoderados, perfiles infantiles, sesiones de cepillado y evidencias fotográficas.

## 2. Base de datos

Se utilizará Cloud Firestore, una base de datos NoSQL de Firebase.

La información se organizará en colecciones y documentos.

Las principales colecciones serán:
- usuarios
- ninos
- brushing_sessions

## 3. Colección usuarios

Ruta: usuarios/{uid}

Almacena la información de los apoderados registrados.

Campos principales:
- id: identificador único del usuario.
- nombre: nombre del apoderado.
- apellido: apellido del apoderado.
- correo: correo electrónico.
- rol: tipo de usuario, en este caso apoderado.
- rut: RUT del apoderado.
- telefono: número de contacto.

El identificador del documento corresponde al UID generado por Firebase Authentication.

Las contraseñas se administran mediante Firebase Authentication y no se guardan en Firestore.

## 4. Colección ninos

Ruta: ninos/{childId}

Almacena los perfiles infantiles.

Campos principales:
- id: identificador único del niño.
- nombre: nombre del niño.
- apellido: apellido del niño.
- fechaNacimiento: fecha de nacimiento.
- edad: edad del niño.
- sexo: sexo del niño.
- apoderadoId: identificador del apoderado responsable.

El campo apoderadoId permite relacionar cada niño con su apoderado.

## 5. Colección brushing_sessions

Ruta: brushing_sessions/{sessionId}

Almacena los registros de cepillado.

Campos principales:
- id: identificador único de la sesión.
- childId: identificador del niño.
- apoderadoUid: identificador del apoderado.
- fecha: fecha y hora de la sesión.
- duracion: tiempo de cepillado en segundos.
- estado: completada o interrumpida.
- evidenciaUrl: referencia de la fotografía.
- estadoEvidencia: con_evidencia o sin_evidencia.

Cada sesión debe estar relacionada con un perfil infantil y con el apoderado responsable.

## 6. Relaciones entre colecciones

Un apoderado puede tener varios perfiles infantiles.

Cada niño pertenece a un apoderado y puede tener varias sesiones de cepillado.

Las relaciones se realizan mediante identificadores almacenados en los documentos.

## 7. Firebase Storage

Las fotografías se almacenarán en Firebase Storage.

Estructura propuesta:

evidencias/{apoderadoUid}/{childId}/{sessionId}.jpg

Firestore almacenará la referencia correspondiente a la imagen.

De esta manera las fotografías no se guardarán directamente dentro de los documentos de Firestore.

## 8. Seguridad

Se utilizarán Firebase Security Rules para proteger los datos.

Las reglas deberán permitir que:
- Un apoderado consulte su propio perfil.
- Un apoderado cree y modifique los perfiles infantiles que le pertenecen.
- Un apoderado consulte sus propias sesiones de cepillado.
- Un apoderado acceda únicamente a sus fotografías autorizadas.
- Se bloqueen las solicitudes de usuarios no autenticados o sin autorización.

No será suficiente ocultar información en las pantallas; las restricciones también deben aplicarse desde Firebase.

## 9. Persistencia

Los datos permanecerán almacenados en Firebase después de cerrar la aplicación.

Al volver a iniciar HappyBee, el programa consultará los perfiles y registros existentes.

## 10. Estado de implementación

Las colecciones usuarios y ninos corresponden a la base desarrollada en la Evaluación 2.

La colección brushing_sessions y el almacenamiento de fotografías se incorporarán durante la Evaluación 3.

Los nombres y campos definitivos se revisarán durante la implementación para mantener compatibilidad con el código existente.
