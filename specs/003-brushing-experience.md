
# 003 - Experiencia de cepillado

## Versión y estado
Versión: 1.0
Estado: Pendiente de implementación

## Objetivo
Guiar a un niño durante una sesión de cepillado dental de aproximadamente dos minutos, mostrando instrucciones visuales de la técnica de barrido y las zonas que debe cepillar.

## Requerimientos relacionados
- RF-06: Guía interactiva.
- RF-07: Técnica de cepillado.

## Actor
Niño de 7 a 12 años, supervisado por su apoderado.

## Precondiciones
- El apoderado debe haber iniciado sesión.
- Debe existir un perfil infantil registrado.
- El apoderado debe seleccionar el perfil del niño.

## Flujo principal
1. El apoderado selecciona el perfil del niño.
2. Ingresa a la opción de cepillado.
3. La aplicación muestra las instrucciones iniciales.
4. Se inicia un temporizador de 120 segundos.
5. Durante la sesión se muestran las zonas de cepillado.
6. La aplicación indica cómo realizar los movimientos de barrido.
7. Al finalizar el tiempo se muestra un mensaje de sesión completada.
8. La aplicación permite guardar el resultado de la sesión.

## Zonas de cepillado
Se dividirá la sesión en cuatro etapas de 30 segundos:

1. Dientes superiores por fuera.
2. Dientes inferiores por fuera.
3. Superficies internas.
4. Superficies de masticación.

## Flujos alternativos
- Si el usuario abandona la sesión, esta se considera interrumpida.
- Si ocurre un problema durante la sesión, el programa debe permitir salir de forma controlada.
- Si la cámara no está disponible, la sesión podrá continuar sin fotografía.

## Reglas de negocio
- La duración configurada será de 120 segundos.
- La guía debe mostrar instrucciones durante el cepillado.
- La sesión debe estar asociada al perfil infantil seleccionado.
- No se debe guardar dos veces una misma sesión.

## Criterios de aceptación
- El usuario puede iniciar una sesión de cepillado.
- El temporizador comienza en 120 segundos.
- Las instrucciones cambian según la zona.
- La sesión finaliza cuando el tiempo llega a cero.
- Se muestra un mensaje al completar la sesión.
- Se puede finalizar una sesión sin evidencia fotográfica si la cámara falla.

## Casos de prueba
- P-06: Iniciar sesión de cepillado.
- P-08: Continuar o finalizar sin evidencia de cámara.
- P-09: Finalizar y guardar sesión.
