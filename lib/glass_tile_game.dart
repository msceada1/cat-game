/*
[] TODO: Añadir elementos y estilos de la cabecera. 
[] TODO: Crear el layout correspondiente para mostrar todos los elementos que se observan sin funcionalidad.
[] TODO: Añadir funcionalidad para que un cristal por fila sea fragil o resistente.
[] TODO: Actualizar el foco y resaltar la siguiente fila a saltar.
[] TODO: Calcular el número de intentos. 
[] TODO: Actualizar el número de intentos según vayamos errando. 
[] TODO: Mostrar mensaje cuando perdemos. 
[] TODO: Navegar a la pantalla winner.dart si ganamos. 
[] TODO: Mi código es legible y está bien comentando.
 */

import 'dart:math';
import 'package:flutter/material.dart';
import 'data/avatar.dart';
import 'winner.dart';

class GlassTileGame extends StatefulWidget {
  final String nombre;
  final String apellido;
  final Avatar avatarElegido;
  final int numRivales;

  const GlassTileGame({
    super.key,
    required this.nombre,
    required this.apellido,
    required this.avatarElegido,
    required this.numRivales,
  });

  @override
  State<GlassTileGame> createState() => _GlassTileGameState();
}

class _GlassTileGameState extends State<GlassTileGame> {
  //en cada fila guardamos 0 a la izquierda o 1 a la derecha para saber cuál es el sólido
  List<int> cristalSolidoPorFila = [];

  //matriz de 8x2 para saber qué cristales ya se rompieron
  List<List<bool>> cristalesRotos = [];

  int filaActual = 0;
  int vidas = 1;
  bool haPerdido = false;

  @override
  void initState() {
    super.initState();

    Random random = Random();

    //generamos las 8 filas con un cristal sólido al azar en cada fila
    for (int i = 0; i < 8; i++) {
      cristalSolidoPorFila.add(random.nextInt(2));
      cristalesRotos.add([false, false]);
    }

    //vidas aleatorias entre 1 y el número de rivales
    vidas = random.nextInt(widget.numRivales) + 1;
  }

  //comprueba el cristal pulsado
  void saltarCristal(int fila, int columna) {
    if (haPerdido || fila != filaActual) {
      return;
    }

    if (columna == cristalSolidoPorFila[fila]) {
      //en el cristal sólido avanzamos o ganamos si era la última fila
      if (filaActual == 7) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Winner(
              nombre: widget.nombre,
              apellido: widget.apellido,
              avatarElegido: widget.avatarElegido,
            ),
          ),
        );
      } else {
        setState(() {
          filaActual++;
        });
      }
    } else {
      //el cristal frágil se rompe, resta vida y volvemos arriba
      setState(() {
        cristalesRotos[fila][columna] = true;
        vidas--;

        if (vidas <= 0) {
          haPerdido = true;
        } else {
          filaActual = 0;
        }
      });
    }
  }

  //construye cada botón de cristal
  Widget crearCristal(int fila, int columna) {
    bool esFilaActiva = (fila == filaActual && !haPerdido);
    bool estaRoto = cristalesRotos[fila][columna];

    Color colorFondo;
    if (estaRoto) {
      colorFondo = Colors.grey[200]!;
    } else {
      colorFondo = Colors.grey[500]!;
    }

    Color colorBorde;
    if (esFilaActiva) {
      colorBorde = Colors.red;
    } else {
      colorBorde = Colors.black;
    }

    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: colorFondo,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
            side: BorderSide(color: colorBorde, width: 2),
          ),
        ),
        onPressed: () {
          saltarCristal(fila, columna);
        },
        child: const Text(""),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(176, 32, 77, 1),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text("Glass Tile games"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
        child: Column(
          children: [
            //ocho filas de dos columnas adaptables a la pantalla
            Expanded(
              child: Column(
                children: [
                  for (int fila = 0; fila < 8; fila++)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            crearCristal(fila, 0),
                            const SizedBox(width: 20),
                            crearCristal(fila, 1),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            //avatar y sus vidas o texto al perder
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  widget.avatarElegido.image!,
                  height: 32,
                ),
                const SizedBox(width: 10),
                Text(
                  haPerdido ? "Looser" : "$vidas",
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}