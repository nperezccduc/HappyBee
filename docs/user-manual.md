
# Manual de usuario - HappyBee

## 1. Introducción

HappyBee es una aplicación móvil orientada a apoyar a niños de 7 a 12 años en la formación de hábitos de higiene bucal.

La aplicación permite que un apoderado gestione los perfiles infantiles y supervise las sesiones de cepillado.

## 2. Requisitos para utilizar HappyBee

- Un dispositivo Android compatible.
- Conexión a Internet.
- Una cuenta de apoderado.
- Tener instalada la aplicación HappyBee.

## 3. Registro de apoderado

1. Abrir HappyBee.
2. Seleccionar la opción Crear cuenta.
3. Elegir el tipo de usuario Apoderado.
4. Completar los datos solicitados.
5. Ingresar correo electrónico y contraseña.
6. Confirmar la contraseña.
7. Presionar el botón de registro.

Si los datos son correctos, la aplicación registra la cuenta mediante Firebase Authentication.

## 4. Inicio de sesión

1. Abrir la aplicación.
2. Ingresar el correo electrónico registrado.
3. Escribir la contraseña.
4. Presionar Iniciar sesión.

Si las credenciales son correctas, se mostrará la pantalla principal del apoderado.

## 5. Registro de perfil infantil

1. Iniciar sesión como apoderado.
2. Ingresar a la sección Mis hijos.
3. Seleccionar la opción para agregar un niño.
4. Completar nombre, apellido, fecha de nacimiento y sexo.
5. Comprobar que la edad esté entre 7 y 12 años.
6. Guardar el perfil.

El perfil infantil queda asociado a la cuenta del apoderado.

## 6. Consultar y modificar perfil infantil

1. Ingresar a Mis hijos.
2. Seleccionar el perfil infantil.
3. Consultar sus datos.
4. Para modificarlo, utilizar la opción de edición.
5. Guardar los cambios realizados.

Nota: la función de edición debe verificarse durante la implementación de la Evaluación 3.

## 7. Sesión de cepillado

Funcionalidad pendiente de implementación.

Funcionamiento previsto:

1. El apoderado selecciona un perfil infantil.
2. Presiona Iniciar cepillado.
3. La aplicación muestra una guía visual.
4. Comienza un temporizador de 120 segundos.
5. El niño sigue las instrucciones de cepillado por zonas.
6. Al finalizar, se muestra un mensaje de sesión completada.

La sesión podrá finalizar anticipadamente y quedará registrada como interrumpida.

## 8. Evidencia fotográfica

Funcionalidad pendiente de implementación.

Durante una sesión activa, HappyBee podrá solicitar una fotografía en un momento aleatorio.

1. La aplicación informa que solicitará una fotografía.
2. Se solicita el permiso correspondiente.
3. Si el usuario acepta, se abre la cámara real.
4. Se toma una fotografía.
5. La imagen se guarda en Firebase Storage.
6. La sesión queda asociada a la evidencia.

Si el permiso es denegado o la cámara falla, se podrá finalizar la sesión sin fotografía.

Para las pruebas se utilizarán fotografías de objetos y datos ficticios, evitando recopilar imágenes reales de menores.

## 9. Historial de cepillado

Funcionalidad pendiente de implementación.

El apoderado podrá consultar:
- Fecha y hora de cada sesión.
- Duración del cepillado.
- Estado de la sesión.
- Perfil infantil asociado.
- Estado de la evidencia fotográfica.

Los registros se obtendrán desde Cloud Firestore.

## 10. Cerrar sesión

1. Ingresar a la pantalla principal o al perfil.
2. Seleccionar Cerrar sesión.
3. La aplicación finalizará la sesión del usuario.

Para volver a acceder, será necesario iniciar sesión nuevamente.

## 11. Problemas frecuentes

### No puedo iniciar sesión
Verificar el correo, contraseña y conexión a Internet.

### No puedo registrar un niño
Comprobar que los campos estén completos y que su edad esté entre 7 y 12 años.

### No se puede utilizar la cámara
Revisar los permisos de Android. La sesión podrá finalizar sin fotografía.

### No aparecen registros
Comprobar la conexión a Internet y verificar que existan sesiones guardadas.

## 12. Privacidad

HappyBee utilizará Firebase para almacenar perfiles y sesiones.

Cada apoderado deberá acceder únicamente a la información de los perfiles infantiles que le pertenecen.

Las fotografías estarán protegidas mediante reglas de Firebase Storage.

Durante las demostraciones se utilizarán datos ficticios.

## 13. Estado del manual

Este manual corresponde al funcionamiento previsto del MVP de la Evaluación 3.

Las funcionalidades pendientes se actualizarán cuando estén implementadas y probadas.

Antes de la entrega final se agregarán capturas reales de la aplicación Android.
