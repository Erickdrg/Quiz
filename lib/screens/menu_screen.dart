import 'package:flutter/material.dart';
import '../models/pregunta.dart';
import 'quiz_screen.dart';

class MenuTemas extends StatelessWidget {
  const MenuTemas({super.key});

  // Paleta de colores para cada tema
  static const Map<String, Color> coloresTemas = {
    'Haskell': Color(0xFFE1BEE7),
    'Python': Color(0xFFC8E6C9),
    'Java': Color(0xFFFFCCBC),
    'Flutter': Color(0xFFB3E5FC),
    'Mercados': Color(0xFFFFF9C4),
  };

  // Banco de Datos
  // Map, porque es mas facil buscar las preguntas usando el nombre del tema como llave.
  static final Map<String, List<Pregunta>> bancoPreguntas = {
    'Haskell': [
      Pregunta('¿Qué tipo de lenguaje es Haskell?', [
        'Imperativo',
        'Funcional',
        'Lógico',
        'OOP',
      ], 1),
      Pregunta('¿Cómo se define una lista vacía?', [
        '[]',
        '{}',
        '()',
        'None',
      ], 0),
      Pregunta('¿Es un lenguaje puro?', [
        'No',
        'A veces',
        'Sí',
        'Solo en Linux',
      ], 2),
      Pregunta('¿Cómo se comenta una línea?', ['//', '#', '--', '/*'], 2),
      Pregunta('¿Quién creó Haskell?', [
        'Google',
        'Microsoft',
        'Un comité',
        'Apple',
      ], 2),
      Pregunta('¿Qué significa que sea "Lazy"?', [
        'Es lento',
        'Evaluación perezosa',
        'No compila',
        'Usa mucha RAM',
      ], 1),
      Pregunta('¿Haskell tiene tipado...?', [
        'Dinámico',
        'Débil',
        'Estático fuerte',
        'No tiene',
      ], 2),
      Pregunta('¿Cómo se llama el compilador estándar?', [
        'GHC',
        'GCC',
        'JDK',
        'DartVM',
      ], 0),
      Pregunta('¿Qué es un "Functor"?', [
        'Una variable',
        'Una estructura mapeable',
        'Un error',
        'Un bucle',
      ], 1),
      Pregunta('¿Cuál es la función para sumar una lista?', [
        'sum',
        'add',
        'total',
        'plus',
      ], 0),
    ],
    'Python': [
      Pregunta('¿Qué usa Python para los bloques?', [
        'Llaves',
        'Puntos',
        'Identación',
        'Tabs',
      ], 2),
      Pregunta('¿Cómo se declara una función?', [
        'func',
        'define',
        'def',
        'function',
      ], 2),
      Pregunta('¿Extensión de archivo?', ['.py', '.pt', '.python', '.pyth'], 0),
      Pregunta('¿Cómo se agrega a una lista?', [
        'add()',
        'append()',
        'insert()',
        'push()',
      ], 1),
      Pregunta('¿Qué es un diccionario?', [
        'Lista',
        'Clave-Valor',
        'Un set',
        'Un error',
      ], 1),
      Pregunta('¿Cómo se imprime?', [
        'log()',
        'echo()',
        'print()',
        'write()',
      ], 2),
      Pregunta('¿Creador de Python?', [
        'Guido van Rossum',
        'Ritchie',
        'Bjarne',
        'Gates',
      ], 0),
      Pregunta('¿Para qué sirve "pip"?', [
        'Dibujar',
        'Librerías',
        'Correr tests',
        'Compilar',
      ], 1),
      Pregunta('¿Qué es una tupla?', [
        'Inmutable',
        'Bucle',
        'Variable',
        'Clase',
      ], 0),
      Pregunta('¿Es interpretado?', ['No', 'Sí', 'A veces', 'Solo en Mac'], 1),
    ],
    'Java': [
      Pregunta('¿Punto de entrada?', [
        'start()',
        'main()',
        'init()',
        'run()',
      ], 1),
      Pregunta('¿Qué significa JDK?', [
        'Data Kit',
        'Development Kit',
        'Dual Kit',
        'Just Do it',
      ], 1),
      Pregunta('¿Cómo se hereda?', [
        'implements',
        'extends',
        'inherit',
        'using',
      ], 1),
      Pregunta('¿Qué es JVM?', [
        'Editor',
        'Máquina Virtual',
        'Servidor',
        'Lenguaje',
      ], 1),
      Pregunta('¿Cómo se declara constante?', [
        'const',
        'final',
        'static',
        'let',
      ], 1),
      Pregunta('¿No es un primitivo?', ['int', 'boolean', 'String', 'char'], 2),
      Pregunta('¿Función del constructor?', [
        'Borrar',
        'Crear objetos',
        'Dibujar',
        'Sumar',
      ], 1),
      Pregunta('¿Manejo de memoria?', [
        'Virus',
        'Garbage Collector',
        'Compilador',
        'Error',
      ], 1),
      Pregunta('¿Manejo de errores?', [
        'if/else',
        'try/catch',
        'error/stop',
        'fix/it',
      ], 1),
      Pregunta('¿Es multiplataforma?', [
        'No',
        'Solo Windows',
        'Sí',
        'No sé',
      ], 2),
    ],
    'Flutter': [
      Pregunta('¿Empresa creadora?', [
        'Facebook',
        'Apple',
        'Google',
        'Amazon',
      ], 2),
      Pregunta('¿Lenguaje base?', ['Java', 'Swift', 'Dart', 'C++'], 2),
      Pregunta('¿Todo es un...?', ['Objeto', 'Widget', 'Plugin', 'Módulo'], 1),
      Pregunta('¿Comando para crear?', [
        'flutter create',
        'flutter new',
        'init',
        'start',
      ], 0),
      Pregunta('¿Widget sin estado?', [
        'Stateful',
        'Stateless',
        'Dynamic',
        'Constant',
      ], 1),
      Pregunta('¿Archivo de dependencias?', [
        'main.dart',
        'pubspec.yaml',
        'icon.png',
        'style.css',
      ], 1),
      Pregunta('¿Hot Reload?', [
        'Reiniciar PC',
        'Ver cambios rápido',
        'Lento',
        'Error',
      ], 1),
      Pregunta('¿Alineación vertical?', [
        'Row',
        'Stack',
        'Column',
        'ListView',
      ], 2),
      Pregunta('¿Motor gráfico?', [
        'Unity',
        'Skia/Impeller',
        'Unreal',
        'DirectX',
      ], 1),
      Pregunta('¿Tipo de compilación?', [
        'Interpretado',
        'Nativo',
        'Web solo',
        'Haskell',
      ], 1),
    ],
    'Mercados': [
      Pregunta('¿Un solo vendedor?', [
        'Monopolio',
        'Oligopolio',
        'Competencia',
        'Dúo',
      ], 0),
      Pregunta('¿Pocos vendedores?', [
        'Monopolio',
        'Oligopolio',
        'Libre',
        'Muchos',
      ], 1),
      Pregunta('¿Ley de precios?', [
        'Newton',
        'Oferta y Demanda',
        'Moore',
        'Murphy',
      ], 1),
      Pregunta('¿Qué es PIB?', [
        'Precio',
        'Producto Interno Bruto',
        'Pago',
        'Plan',
      ], 1),
      Pregunta('¿Sube nivel de precios?', [
        'Deflación',
        'Empleo',
        'Inflación',
        'Nada',
      ], 2),
      Pregunta('¿Un solo comprador?', [
        'Monopsonio',
        'Monopolio',
        'Impuesto',
        'Export',
      ], 0),
      Pregunta('¿Bien sustituto?', [
        'Pan/Sal',
        'Café/Té',
        'Coche/Gas',
        'Lápiz/Papel',
      ], 1),
      Pregunta('¿Satisfacción extra?', [
        'Pérdida',
        'Utilidad marginal',
        'Impuesto',
        'Fijo',
      ], 1),
      Pregunta('¿Fuera del control legal?', [
        'Blanco',
        'Negro',
        'Gris',
        'Rojo',
      ], 1),
      Pregunta('¿Muchos compradores/vendedores?', [
        'Competencia Perfecta',
        'Solo uno',
        'Gobierno',
        'Ilegal',
      ], 0),
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Quiz de Erick"),
        centerTitle: true,
      ), //// Título
      /// ListView para que si agrego más temas, el usuario pueda hacer scroll
      body: ListView(
        padding: const EdgeInsets.all(15),

        ///convierto las llaves de mi mapa en una lista de widgets
        children: bancoPreguntas.keys.map((tema) {
          //// Busco el color que le toca a este tema, si no hay, le ponemos gris
          final colorFondo = coloresTemas[tema] ?? Colors.grey[200]!;
          return Card(
            color: colorFondo,
            elevation: 4, //// Le da una sombrita para que resalte
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15), //// Bordes redondeados
            ),
            child: ListTile(
              leading: const Icon(
                Icons.psychology,
                color: Colors.black87,
              ), //// Icono de cerebro
              title: Text(
                tema,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              trailing: const Icon(
                Icons.play_circle_fill,
                color: Colors.black54,
              ),

              //// Al tocar la tarjeta, mandamos al usuario a la pantalla del Quiz
              // Pasándole el nombre del tema, su lista de preguntas y su color
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (c) => PantallaQuiz(
                    tema: tema,
                    preguntas: bancoPreguntas[tema]!,
                    colorTema: colorFondo,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
