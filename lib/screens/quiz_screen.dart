import 'package:flutter/material.dart';
import 'dart:async'; //// libreria para el Timer
import '../models/pregunta.dart';

class PantallaQuiz extends StatefulWidget {
  final String tema;
  final List<Pregunta> preguntas;
  final Color colorTema; // Recibimos el color desde el menú

  const PantallaQuiz({
    super.key,
    required this.tema,
    required this.preguntas,
    required this.colorTema,
  });

  @override
  State<PantallaQuiz> createState() => _PantallaQuizState();
}

class _PantallaQuizState extends State<PantallaQuiz> {
  //// Variables de control: aquí guardamos en qué pregunta vamos, los puntos y tiempo
  int indexActual = 0;
  int puntaje = 0;
  int segundos = 10;
  Timer? timer; //// El objeto que llevará la cuenta regresiva
  bool respondido =
      false; // Para bloquear los botones después de elegir una opción
  int? seleccion; //// Para saber cuál botón pintaremos de rojo o verde

  @override
  void initState() {
    super.initState();
    //// En cuanto cargue la pantalla, arrancamos el reloj
    iniciarTimer();
  }

  // Lógica para el cronómetro: baja 1 segundo cada vez
  void iniciarTimer() {
    segundos = 10;
    timer?.cancel(); // Si había un timer lo matamos para que no se encimen
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (segundos > 0) {
        setState(() => segundos--); // Actualizamos la pantalla cada segundo
      } else {
        finalizarPregunta(
          -1,
        ); // Si llega a 0, mandamos -1 para indicar que nadie picó nada
      }
    });
  }

  // Función para procesar la respuesta
  void finalizarPregunta(int i) {
    if (respondido) return; // Si ya le pico un botón, ignoro los demás toques
    timer?.cancel(); // Paro el reloj

    setState(() {
      respondido = true;
      seleccion = i;
      // Si la que respuesta que le di coincide con la correcta del banco de datos, sumo punto
      if (i == widget.preguntas[indexActual].respuestaCorrecta) {
        puntaje++;
      }
    });
    // Damos 1.5 segundos para que se vea si esta bien o mal (verde/rojo)
    Future.delayed(const Duration(milliseconds: 1500), siguiente);
  }

  // Lógica para saltar a la siguiente pregunta o acabar el juego
  void siguiente() {
    if (!mounted) return; // Seguridad por si cierran la app mientras el timer corre
    if (indexActual < widget.preguntas.length - 1) {
      setState(() {
        indexActual++;
        respondido = false;
        seleccion = null;
        iniciarTimer(); // Reinicio el reloj para la siguiente pregunta
      });
    } else {
      mostrarResultados(); // Si ya no hay más preguntas, mando al resumen
    }
  }

  // Cuadro de diálogo final
  void mostrarResultados() {
    showDialog(
      context: context,
      barrierDismissible:
          false, // Obligamos al usuario a picar el botón para salir
      builder: (c) => AlertDialog(
        title: const Text("¡Quiz Terminado!", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.emoji_events, color: Colors.amber, size: 50),
            const SizedBox(height: 10),
            Text("Puntaje en ${widget.tema}:"),
            Text(
              "$puntaje / ${widget.preguntas.length}",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(c); // Cerramos el diálogo
              Navigator.pop(context); // Me regreso al menú principal
            },
            child: const Text("VOLVER AL MENÚ"),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    //si sale a la mitad, matamos el timer para no gastar memoria
    timer?.cancel();
    //limpiamos el resto de la pantalla
    super.dispose();
  }

  // El widget visual del tiempo (barra + texto)
  Widget buildTimerDisplay() {
    return Column(
      children: [
        LinearProgressIndicator(
          value: segundos / 10, // La barra se va haciendo pequeña
          backgroundColor: Colors.grey[200],
          // Se pone roja cuando quedan menos de 4 segundos
          color: segundos < 4 ? Colors.red : Colors.blueGrey,
        ),
        Container(
          width: double.infinity,
          // Uso el color del tema que le toca en el menú pero con transparencia
          color: widget.colorTema.withValues(alpha: 0.4),
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Text(
            "Tiempo: $segundos s",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: segundos < 4 ? Colors.red : Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.tema,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: widget.colorTema,  // Identidad visual del tema elegido
        centerTitle: true,
      ),

      //Para el manejo la orientación (vertical u horizontal)
      body: OrientationBuilder(        
        builder: (context, orientation) {
          // Si el celular está en horizontal, esH se vuelve verdadero
          bool esH = orientation == Orientation.landscape;
          // Si esH es verdadero, usamos el diseño horizontal; si no, el vertical
          return esH ? buildHorizontal() : buildVertical();
        },
      ),
    );
  }

  // Diseño para el celular vertical
  Widget buildVertical() {
    final p = widget.preguntas[indexActual];
    return Column(
      children: [
        buildTimerDisplay(),
        Expanded(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                p.texto,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
        // Generamos los 4 botones de opciones de manera dinámica
        ...List.generate(p.opciones.length, (i) => buildBoton(i, p)),
        const SizedBox(height: 30),
      ],
    );
  }

// Diseño para el celular horizontal (se divide en 2 columnas)
  Widget buildHorizontal() {
    final p = widget.preguntas[indexActual];
    return Row(
      children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              buildTimerDisplay(),
              Padding(
                padding: const EdgeInsets.all(15),
                child: Text(
                  p.texto,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: List.generate(
                p.opciones.length,
                (i) => buildBoton(i, p),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Molde de los botones de respuesta
  Widget buildBoton(int i, Pregunta p) {
    Color colorBtn = const Color.fromARGB(255, 230, 230, 230);  //// Color gris por defecto

    if (respondido) {
      if (i == p.respuestaCorrecta) {
        colorBtn = Colors.green;  // Si es la correcta, se pone verde
      } else if (i == seleccion) {
        colorBtn = Colors.red;  // Si esta mal, se pone roja
      }
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: SizedBox(
        width: double.infinity, // Para que el botón ocupe todo el ancho disponible
        height: 55, // Le da una altura fija al botón
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: colorBtn,  // Cambia el color (gris, verde o rojo)
            foregroundColor: Colors.black,  //color de los elementos que van encima del botón.
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),  // Redondea las esquinas
            ),
          ),
          // Se ejecuta la lógica para validar si la respuesta 'i' es correcta
          onPressed: () => finalizarPregunta(i),
          // Mostramos el texto de la opción según el número de botón
          child: Text(p.opciones[i], style: const TextStyle(fontSize: 18)),
        ),
      ),
    );
  }
}
