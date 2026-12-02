
# 004 - Evidencia mediante cámara

## Versión y estado
Versión: 1.0
Estado: Pendiente de implementación

## Objetivo
Utilizar la cámara real de un dispositivo Android para obtener una fotografía durante una sesión activa de cepillado y guardar la evidencia en Firebase Storage.

## Requerimiento relacionado
RF-08: Evidencia mediante cámara.

## Actor
Niño de 7 a 12 años, supervisado por su apoderado.

## Precondiciones
- El apoderado debe haber iniciado sesión.
- Debe existir un perfil infantil registrado.
- La sesión de cepillado debe estar activa.
- El dispositivo debe contar con una cámara.
- Se debe informar al usuario y obtener su autorización.

## Flujo principal
1. El apoderado selecciona el perfil infantil.
2. Se inicia una sesión de cepillado.
3. La aplicación informa que podrá solicitar una fotografía.
4. Durante la sesión se selecciona un momento aleatorio para solicitar la captura.
5. La aplicación solicita permiso para utilizar la cámara.
6. Si el permiso es concedido, se abre la cámara del dispositivo.
7. El usuario realiza la captura de la fotografía.
8. La aplicación guarda la fotografía en Firebase Storage.
9. Firestore almacena la referencia de la imagen asociada a la sesión.
10. La sesión continúa o finaliza normalmente.

## Flujos alternativos

### Permiso denegado
Si el usuario no concede el permiso, la aplicación continúa funcionando y permite finalizar la sesión sin fotografía.

### Cámara no disponible
Si el dispositivo no tiene cámara o se produce un error, se muestra un mensaje y la sesión puede finalizar sin evidencia.

### Error al guardar la fotografía
Si falla la subida a Firebase Storage, se registra la sesión indicando que no se obtuvo evidencia.

### Sesión interrumpida
Si el usuario abandona la sesión, no se debe solicitar una fotografía posteriormente.

## Reglas de negocio
- La captura solo se solicita durante una sesión activa.
- El momento de solicitud debe ser aleatorio.
- No se permite utilizar imágenes precargadas como evidencia.
- El usuario debe recibir información y autorizar el uso de la cámara.
- La fotografía se almacena en Firebase Storage.
- Firestore guarda la referencia de la fotografía y su estado.
- Solo el apoderado autorizado puede consultar la evidencia.
- No se utilizarán fotografías reales de menores para las pruebas.

## Criterios de aceptación
- La aplicación solicita autorización antes de usar la cámara.
- Se utiliza la cámara real de Android.
- La captura se solicita en un momento aleatorio de la sesión.
- La fotografía puede guardarse en Firebase Storage.
- La sesión queda asociada a la referencia de la fotografía.
- Si el permiso es denegado, se puede finalizar sin fotografía.
- Si ocurre un error de cámara, la sesión puede guardarse.
- Las reglas de Firebase protegen el acceso a las evidencias.

## Casos de prueba
- P-07: Captura aleatoria con cámara real.
- P-08: Permiso denegado y sesión guardada sin evidencia.
- P-09: Finalizar y guardar la sesión correctamente.
- P-10: Bloquear el acceso de usuarios no autorizados.
