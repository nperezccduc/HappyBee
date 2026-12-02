
# 001 - Autenticación

## Versión y estado
Versión: 1.0
Estado: En revisión

## Objetivo
Permitir que el apoderado se registre, inicie sesión y cierre sesión en HappyBee.

## Actor
Apoderado.

## Precondiciones
- La aplicación debe tener conexión a Firebase.
- Firebase Authentication debe estar habilitado.

## Flujo principal
1. El apoderado abre HappyBee.
2. Ingresa su correo y contraseña.
3. La aplicación valida los datos.
4. Firebase Authentication comprueba las credenciales.
5. Si son correctas, el apoderado accede a su pantalla principal.

## Flujos alternativos
- Si el correo es inválido, se muestra un mensaje de error.
- Si la contraseña es incorrecta, se informa al usuario.
- Si no existe una cuenta, el usuario puede registrarse.

## Reglas de negocio
- Cada apoderado debe tener una cuenta única.
- Las contraseñas no se guardan directamente en Firestore.
- Solo los usuarios autenticados pueden consultar sus perfiles.

## Criterios de aceptación
- Se puede registrar un apoderado con datos válidos.
- El usuario puede iniciar sesión correctamente.
- Las credenciales incorrectas son rechazadas.
- El usuario puede cerrar sesión.

## Casos de prueba
- P-01: Registro con datos válidos.
- P-02: Inicio de sesión correcto.
- P-03: Inicio de sesión incorrecto.
- P-05: Cerrar y volver a abrir la aplicación.
