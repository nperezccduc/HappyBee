
# Plan de implementación - HappyBee

## 1. Objetivo
Organizar las tareas necesarias para desarrollar el MVP de HappyBee, reutilizando las funcionalidades de la Evaluación 2 y agregando los requerimientos de la Evaluación 3.

## 2. Tecnologías
- Flutter y Dart
- Firebase Authentication
- Cloud Firestore
- Firebase Storage
- Cámara del dispositivo Android
- Git y GitHub

## 3. Tareas de implementación

### Tarea 1: Autenticación
Requerimientos: RF-01 y RF-02

- [ ] Revisar el registro de apoderados.
- [ ] Verificar el inicio de sesión.
- [ ] Comprobar el cierre de sesión.
- [ ] Probar credenciales válidas e inválidas.
- [ ] Guardar evidencias de funcionamiento.

Especificación: specs/001-authentication.md

### Tarea 2: Perfil infantil
Requerimiento: RF-03

- [ ] Revisar el formulario de registro infantil.
- [ ] Comprobar que los datos se guarden en Firestore.
- [ ] Implementar la edición del perfil si todavía no existe.
- [ ] Verificar que los datos se mantengan al reiniciar.
- [ ] Comprobar las reglas de acceso del apoderado.

Especificación: specs/002-child-profile.md

### Tarea 3: Cepillado guiado
Requerimientos: RF-06 y RF-07

- [ ] Crear la pantalla de cepillado.
- [ ] Programar un temporizador de 120 segundos.
- [ ] Mostrar las zonas de cepillado.
- [ ] Incorporar instrucciones de movimiento de barrido.
- [ ] Mostrar un mensaje al terminar.
- [ ] Manejar la interrupción de la sesión.

Especificación: specs/003-brushing-experience.md

### Tarea 4: Evidencia con cámara
Requerimiento: RF-08

- [ ] Agregar la dependencia para usar la cámara.
- [ ] Configurar los permisos de Android.
- [ ] Informar sobre el uso de la cámara.
- [ ] Seleccionar un momento aleatorio durante la sesión.
- [ ] Abrir la cámara real y permitir tomar una fotografía.
- [ ] Subir la fotografía a Firebase Storage.
- [ ] Guardar la referencia en Firestore.
- [ ] Manejar permisos denegados y errores de cámara.

Especificación: specs/004-camera-evidence.md

### Tarea 5: Registro e historial
Requerimientos: RF-05 y RF-26

- [ ] Crear el modelo de sesión de cepillado.
- [ ] Guardar fecha, duración, estado y perfil infantil.
- [ ] Evitar registros duplicados.
- [ ] Crear una pantalla de historial.
- [ ] Mostrar las sesiones del niño seleccionado.
- [ ] Mostrar el estado de la evidencia fotográfica.
- [ ] Implementar el panel básico del apoderado.

Especificación: specs/005-brushing-history.md

### Tarea 6: Seguridad
- [ ] Revisar las reglas de Cloud Firestore.
- [ ] Configurar las reglas de Firebase Storage.
- [ ] Comprobar que un apoderado no acceda a datos ajenos.
- [ ] Utilizar datos ficticios en las pruebas.

### Tarea 7: Pruebas
- [ ] Ejecutar los 12 casos de prueba de la pauta.
- [ ] Probar la aplicación en Android.
- [ ] Corregir los errores encontrados.
- [ ] Guardar capturas y videos reales.

Documento relacionado: tasks/test-plan.md

### Tarea 8: Distribución
- [ ] Generar APK release.
- [ ] Instalar y probar el APK en Android.
- [ ] Generar AAB firmado.
- [ ] Crear una versión etiquetada en Git.
- [ ] Publicar el APK en GitHub Releases.

### Tarea 9: Documentación y marca
- [ ] Completar README.md.
- [ ] Documentar arquitectura y modelo de datos.
- [ ] Preparar manual de usuario.
- [ ] Incorporar identidad visual HappyBee.
- [ ] Preparar icono de 512 x 512 px.
- [ ] Preparar imagen promocional de 1024 x 500 px.
- [ ] Obtener seis capturas reales.
- [ ] Completar ficha comercial y política de privacidad.

## 4. Orden de trabajo

1. Revisar autenticación y perfil infantil existentes.
2. Completar la edición del perfil infantil.
3. Implementar el temporizador y la guía visual.
4. Integrar la cámara y Firebase Storage.
5. Guardar las sesiones y crear el historial.
6. Revisar reglas de seguridad y ejecutar pruebas.
7. Generar APK, AAB y evidencias.
8. Completar documentación y preparar la defensa.

## 5. Criterio para terminar una tarea
Una tarea se considerará terminada cuando:
- Su funcionalidad esté implementada.
- Funcione correctamente en Android.
- Cumpla sus criterios de aceptación.
- Se haya probado.
- Se haya guardado evidencia real.
- Su cambio esté registrado en Git.
