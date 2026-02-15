class Pregunta {
  final String texto; // Lo que vamos a preguntar
  final List<String> opciones; // Las 4 posibles respuestas
  final int respuestaCorrecta; // El número de la opción que sí es (0, 1, 2 o 3)

  // Constructor para crear cada pregunta fácil
  Pregunta(this.texto, this.opciones, this.respuestaCorrecta);
}

