
# 002 - Perfil infantil

## Versión y estado
Versión: 1.0
Estado: En revisión

## Objetivo
Permitir que un apoderado registre, consulte y actualice el perfil de un niño en HappyBee.

## Requerimiento relacionado
RF-03: Perfil infantil.

## Actor
Apoderado autenticado.

## Precondiciones
- El apoderado debe iniciar sesión.
- Firebase debe estar configurado.
- La aplicación debe tener acceso a Cloud Firestore.

## Flujo principal
1. El apoderado inicia sesión.
2. Ingresa a la sección Mis hijos.
3. Selecciona la opción para registrar un niño.
4. Completa los datos del formulario.
5. La aplicación valida que el niño tenga entre 7 y 12 años.
6. Los datos se guardan en Firestore asociados al apoderado.
7. El apoderado puede consultar el perfil registrado.

## Actualización del perfil
1. El apoderado selecciona un niño registrado.
2. Ingresa a la opción de edición.
3. Modifica los datos necesarios.
4. Guarda los cambios.
5. La aplicación actualiza el documento en Firestore.

## Flujos alternativos
- Si hay campos vacíos, se muestra un mensaje.
- Si la edad está fuera del rango permitido, no se registra.
- Si falla la conexión con Firebase, se informa del problema.
- Si el niño no pertenece al apoderado, se debe bloquear el acceso.

## Reglas de negocio
- Solo se registran niños de 7 a 12 años.
- Cada niño debe estar asociado a un apoderado.
- Solo el apoderado autorizado puede consultar o modificar sus perfiles.

## Criterios de aceptación
- El apoderado puede registrar un niño.
- El perfil se almacena en Firestore.
- El apoderado puede consultar los datos.
- El apoderado puede modificar el perfil.
- Los datos se mantienen al cerrar y abrir la aplicación.
- Las reglas de Firebase impiden acceder a perfiles ajenos.

## Casos de prueba
- P-04: Crear y editar perfil infantil.
- P-05: Comprobar persistencia de datos.
- P-10: Bloquear acceso a datos de otro apoderado.
