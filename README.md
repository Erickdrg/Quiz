# QUIZ (JUEGO)

Este es un proyecto educativo desarrollado en Flutter para la asignatura de Desarrollo de Aplicaciones Móviles. Esta aplicación
es sobre una serie de quiz, la cual pone a prueba tus conocimientos en diversos temas tecnológicos y económicos.

<br>

# Pantallas Principales

Se mostraran las 3 interfaces más importantes de la aplicación.

## Menú de temas

Es la pantalla de inicio donde el usuario puede observar los 5 temas disponibles (Haskell, Python, Java, Flutter, Mercados). Cada 
tema está presentado con una tarjeta con colores diferentes.

<p align="center">
  <img src="https://github.com/user-attachments/assets/19f31c28-b226-4be5-a9d6-066b547f7547" width="500"/>
</p>



  
<br>

## Pantalla de Quiz (Juego)

Interfaz dinámica donde se presentan las preguntas:


<p align="center">
  <img src="https://github.com/user-attachments/assets/89a9b285-007c-4e02-b99d-013a59c39b77" width="500"/>
</p>


<br>

## Diálogo de resultados

Al terminar las 10 preguntas de un tema, se despliega un cuadro de diálogo (AlertDialog) que muestra el puntaje final y un
botón de navegación para volver al menú principal y poder elegir un nuevo tema.


<p align="center">
  <img src="https://github.com/user-attachments/assets/31c1bb31-5ce7-47c7-b42e-11c468d7c8bd" width="500"/>
</p>


<br>

# Tecnolgías Usadas

## Widgets de Flutter

- *StatefulWidget*: Fundamental para manejar el estado del juego, el reloj y los cambios de color en tiempo real.
- *OrientationBuilder*: Se utilizó para implementar responsividad. La aplicación adapta su diseño de manera automática si
- el dispositivo está en vertical u horizontal.
- *ListView.map*: Para generar el menú de temas de forma dinámica a partir de un Mapa de datos.
- *Timer.periodic*: Motor de la cuenta regresiva de 10 segundos por pregunta.
- *Navigator & MaterialPageRoute*: Gestión de la pila de navegación y paso de parámetros entre pantallas.



