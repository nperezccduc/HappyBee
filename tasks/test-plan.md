
# Plan de pruebas - HappyBee

## 1. Objetivo
Comprobar que las funcionalidades principales de HappyBee funcionan correctamente y cumplen los requerimientos de la Evaluación 3.

## 2. Entorno de pruebas
- Aplicación desarrollada con Flutter y Dart.
- Dispositivo Android físico.
- Firebase Authentication.
- Cloud Firestore.
- Firebase Storage.
- Conexión a Internet.

## 3. Casos de prueba

### P-01: Registro con datos válidos
Requerimiento: RF-01 / RF-02

Procedimiento:
1. Abrir HappyBee.
2. Seleccionar Crear cuenta.
3. Completar el formulario del apoderado.
4. Presionar Registrarse.

Resultado esperado:
La cuenta se crea en Firebase Authentication.

Estado: Aprobada.
Evidencia: screenshots/P-01-registro.png

### P-02: Inicio de sesión correcto
Requerimiento: RF-01 / RF-02

Procedimiento:
1. Abrir HappyBee.
2. Ingresar correo y contraseña válidos.
3. Presionar Iniciar sesión.

Resultado esperado:
El apoderado accede a su pantalla principal.

Estado: Aprobado.
Evidencia: screenshots/P-02-login.png

### P-03: Credenciales incorrectas
Requerimiento: RF-01 / RF-02

Procedimiento:
1. Ingresar un correo válido.
2. Escribir una contraseña incorrecta.
3. Intentar iniciar sesión.

Resultado esperado:
El acceso es rechazado y aparece un mensaje comprensible.

Estado: Aprobado.
Evidencia: screenshots/P-03-error-login.png

### P-04: Crear y editar perfil infantil
Requerimiento: RF-03

Procedimiento:
1. Iniciar sesión como apoderado.
2. Registrar un perfil infantil.
3. Guardar los datos.
4. Abrir el perfil registrado.
5. Modificar algún dato.
6. Guardar los cambios.

Resultado esperado:
El perfil se crea, modifica y recupera desde Firestore.

Estado: Aprobado.
Evidencia: screenshots/P-04-edicion.png
           screenshots/P-04-actualizado.png        

### P-05: Persistencia de datos
Requerimientos: RF-01 / RF-02, RF-03 y RF-05

Procedimiento:
1. Registrar un perfil infantil.
2. Cerrar la aplicación.
3. Abrir HappyBee nuevamente.
4. Iniciar sesión si es necesario.
5. Consultar el perfil y sus registros.

Resultado esperado:
Los datos permanecen guardados y la sesión se gestiona correctamente.

Estado: Aprovado.
Evidencia: screenshots/P-05-datos-guardados.png

### P-06: Iniciar sesión de cepillado
Requerimientos: RF-06 y RF-07

Procedimiento:
1. Seleccionar un perfil infantil.
2. Presionar Iniciar cepillado.
3. Observar el temporizador y las instrucciones.

Resultado esperado:
Comienza el temporizador y se muestra la guía visual.

Estado: Aprobada.
Evidencia: screenshots/P-06-inicio.png 
           screenshots/P06-progreso.png 
           screenshots/P06-finalizado.png.

### P-07: Captura aleatoria durante el cepillado
Requerimiento: RF-08

Procedimiento:
1. Iniciar una sesión de cepillado.
2. Esperar la solicitud aleatoria de fotografía.
3. Autorizar el uso de la cámara.
4. Capturar una fotografía con la cámara real.

Resultado esperado:
Se obtiene una fotografía real durante una sesión activa.

Estado: Aprobada.
Evidencia: screenshots/P-07-solicitud.png 
           screenshots/P-07-camara_emulada.png.

### P-08: Permiso de cámara denegado
Requerimiento: RF-08

Procedimiento:
1. Iniciar una sesión de cepillado.
2. Denegar el permiso de cámara cuando se solicite.
3. Continuar o finalizar la sesión.

Resultado esperado:
La aplicación permite finalizar y guardar la sesión sin evidencia fotográfica.

Estado: Aprobado.
Evidencia: screenshots/P08-error-acceso-denegado.png.

### P-09: Finalizar y guardar sesión
Requerimiento: RF-05

Procedimiento:
1. Iniciar una sesión de cepillado.
2. Completar o interrumpir la sesión.
3. Finalizar y guardar.
4. Revisar Cloud Firestore.

Resultado esperado:
Se registra la fecha, duración, estado y perfil infantil asociado, sin duplicar la sesión.

Estado: Aprobado.
Evidencia: screenshots/P-09-sesion-firestore.png

### P-10: Acceso no autorizado
Requerimientos: RF-03, RF-05 y RF-08

Procedimiento:
1. Crear dos cuentas de apoderado de prueba.
2. Registrar un perfil infantil con la primera cuenta.
3. Intentar consultar o modificar los datos de ese perfil utilizando la segunda cuenta.
4. Comprobar las reglas de Firebase.

Resultado esperado:
Las reglas de seguridad bloquean el acceso no autorizado.

Estado: Aprobada.
Evidencia: screenshots/P10-nino-pedro.png
           screenshots/P10-nino-nico.png

### P-11: Consultar panel e historial
Requerimiento: RF-26

Procedimiento:
1. Iniciar sesión como apoderado.
2. Seleccionar un perfil infantil.
3. Abrir el historial de cepillado.
4. Revisar las sesiones guardadas.

Resultado esperado:
Se muestran los registros correspondientes al apoderado autenticado.

Estado: Aprobado.
Evidencia: screenshots/P-11-historial.png 
           screenshots/P-11-cepillado-completo.

### P-12: Instalar APK release
Requerimiento: Distribución Android

Procedimiento:
1. Generar el APK release.
2. Instalarlo en un dispositivo Android.
3. Abrir HappyBee.
4. Probar las funcionalidades principales.

Resultado esperado:
La aplicación se instala y funciona correctamente en Android.

Estado: Aprobado.
Evidencia: screenshots/P-12-apk-abierto.png 
           screenshots/P-12-apk-en-emulador.png 
           screenshots/P-12-apk-instalado-terminal.png

## 4. Registro de resultados

| Prueba | Estado | Evidencia |
|---|---|---|
| P-01 | Aprobada | screenshots/P-01-registro.png |
| P-02 | Aprobada | screenshots/P-02-login.png |
| P-03 | Aprobada | screenshots/P-03-error-login.png |
| P-04 | Aprobada | screenshots/P-04-edicion.png / screenshots/P-04-actualizado.png  |
| P-05 | Aprobada | screenshots/P-05-datos-guardados.png |
| P-06 | Aprobada | screenshots/P-06-inicio.png / screenshots/P06-progreso.png / screenshots/P06-finalizado.png |
| P-07 | aprobada | screenshots/P-07-solicitud.png / screenshots/P-07-camara_emulada.png  |
| P-08 | Aprobada | screenshots/P08-error-acceso-denegado.png |
| P-09 | Aprobado | screenshots/P-09-sesion-firestore.png |
| P-10 | Aprobada | screenshots/P10-nino-pedro.png / screenshots/P10-nino-nico.png |
| P-11 | Aprobada | screenshots/P-11-historial.png / screenshots/P-11-cepillado-completo |
| P-12 | Aprobada | screenshots/P-12-apk-abierto.png / screenshots/P-12-apk-en-emulador.png / screenshots/P-12-apk-instalado-terminal.png |

## 5. Criterios de aprobación
Una prueba se considera aprobada cuando:
- El resultado coincide con lo esperado.
- No presenta errores que impidan completar la funcionalidad.
- Se cuenta con evidencia real del resultado.

Los resultados posibles serán:
- Aprobada.
- Fallida.
- Pendiente.

## 6. Evidencias
Las evidencias se guardarán en la carpeta screenshots/ y podrán incluir:
- Capturas de pantalla de HappyBee.
- Capturas de Firebase Authentication.
- Capturas de documentos de Firestore.
- Capturas de Firebase Storage.
- Videos de funcionamiento.
- Resultados de compilación y pruebas.
