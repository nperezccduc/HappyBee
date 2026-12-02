
# 005 - Registro e historial de cepillado

## Versión y estado
Versión: 1.0
Estado: Pendiente de implementación

## Objetivo
Permitir que HappyBee guarde las sesiones de cepillado de cada niño y que el apoderado pueda consultar los registros desde su panel principal.

## Requerimientos relacionados
- RF-05: Registro de cepillado.
- RF-26: Panel del apoderado.

## Actor
Apoderado autenticado.

## Precondiciones
- El apoderado debe haber iniciado sesión.
- Debe existir un perfil infantil asociado al apoderado.
- Firebase Firestore debe estar disponible.

## Flujo principal
1. El apoderado selecciona el perfil infantil.
2. El niño realiza una sesión de cepillado.
3. Al terminar, la aplicación registra los datos de la sesión.
4. Los datos se guardan en Cloud Firestore.
5. El apoderado puede ingresar al historial de cepillado.
6. La aplicación consulta las sesiones asociadas al niño.
7. Se muestran los registros ordenados por fecha.

## Datos de cada sesión
- Identificador de la sesión.
- Identificador del niño.
- Identificador del apoderado.
- Fecha y hora.
- Duración del cepillado.
- Estado de la sesión.
- Referencia de la fotografía, si existe.
- Estado de la evidencia fotográfica.

## Estados de la sesión
- Completada: el niño terminó los 120 segundos.
- Interrumpida: la sesión terminó antes del tiempo establecido.

## Estados de la evidencia
- Con evidencia: fotografía guardada correctamente.
- Sin evidencia: no se obtuvo fotografía.

## Flujos alternativos
- Si no existen sesiones, se muestra un mensaje indicando que todavía no hay registros.
- Si falla la conexión con Firestore, se informa al usuario.
- Si no se pudo capturar una fotografía, se guarda la sesión sin evidencia.
- Si el usuario intenta guardar dos veces la misma sesión, se evita la duplicación.

## Reglas de negocio
- Cada sesión debe estar asociada a un niño.
- Cada sesión debe indicar el apoderado responsable.
- Solo el apoderado autorizado puede consultar los registros.
- Los datos deben mantenerse al cerrar y abrir la aplicación.
- Una sesión no debe guardarse dos veces por la misma finalización.
- El historial debe mostrar primero las sesiones más recientes.

## Panel del apoderado
El panel permitirá:
- Consultar los datos básicos del perfil infantil.
- Ver las sesiones realizadas.
- Revisar la fecha y duración de cada sesión.
- Comprobar si el cepillado fue completado.
- Identificar si existe evidencia fotográfica.

## Criterios de aceptación
- Las sesiones se guardan correctamente en Firestore.
- Cada registro contiene fecha, duración y estado.
- Los registros están asociados al perfil infantil.
- El apoderado puede consultar el historial.
- Los datos persisten después de cerrar la aplicación.
- No se generan registros duplicados al finalizar.
- Las reglas de Firestore bloquean el acceso de otros usuarios.

## Casos de prueba
- P-05: Comprobar persistencia de datos.
- P-09: Finalizar y guardar una sesión.
- P-10: Bloquear acceso a datos de otro apoderado.
- P-11: Consultar panel e historial.
