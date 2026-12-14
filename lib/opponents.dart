/*
[] TODO: Añadir elementos y estilos de la cabecera. 
[] TODO: Crear y añadir elementos y estilos de un personaje. 
[] TODO: Crear el layout correspondiente para mostrar todos los personajes disponibles. 
[] TODO: Funcionalidad para seleccionar y quitar la selección de un personaje. 
[] TODO: Actualizar contador situado en la parte superior derecha. 
[] TODO: Mostrar el mensaje cuando se intenta seleccionar más de los personajes admitidos. 
[] TODO: Mostrar el boton para pasar a la siguiente pantalla. 
[] TODO: Se mantienen los estilos de los elementos seleccionados cuando hacemos scroll. 
[] TODO: Mi código es legible y está bien comentando.
 */

import 'package:flutter/material.dart';
import 'data/avatar.dart';
import 'data/data_avatar.dart';
import 'glass_tile_game.dart';

class Opponents extends StatefulWidget {
  final String nombre;
  final String apellido;
  final int edad;
  final int numRivales;
  final Avatar avatarElegido;

  const Opponents({
    super.key,
    required this.nombre,
    required this.apellido,
    required this.edad,
    required this.numRivales,
    required this.avatarElegido,
  });

  @override
  State<Opponents> createState() => _OpponentsState();
}

class _OpponentsState extends State<Opponents> {
  List<Avatar> rivalesDisponibles = [];
  List<int> rivalesSeleccionados = [];

  @override
  void initState() {
    super.initState();

    //cargamos todos los personajes menos el avatar que elegimos antes
    List<Avatar> todos = DataAvatar.obtenerAvatars();
    for (int i = 0; i < todos.length; i++) {
      if (todos[i].id != widget.avatarElegido.id) {
        rivalesDisponibles.add(todos[i]);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(176, 32, 77, 1),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text("Choose yours opponents"),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 15),
              child: Text(
                "${rivalesSeleccionados.length}/${widget.numRivales}",
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //lista horizontal de tarjetas de 300x300
          SizedBox(
            height: 300,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: rivalesDisponibles.length,
              itemBuilder: (context, index) {
                Avatar rival = rivalesDisponibles[index];
                bool seleccionado = rivalesSeleccionados.contains(index);

                Color colorTarjeta;
                if (seleccionado) {
                  colorTarjeta = const Color.fromRGBO(176, 32, 77, 1);
                } else {
                  colorTarjeta = const Color.fromRGBO(14, 83, 98, 1);
                }

                return GestureDetector(
                  //un toque selecciona si no hemos alcanzado el máximo
                  onTap: () {
                    if (!seleccionado &&
                        rivalesSeleccionados.length < widget.numRivales) {
                      setState(() {
                        rivalesSeleccionados.add(index);
                      });
                    }
                  },
                  //doble toque descarta el personaje
                  onDoubleTap: () {
                    if (seleccionado) {
                      setState(() {
                        rivalesSeleccionados.remove(index);
                      });
                    }
                  },
                  child: Container(
                    width: 300,
                    height: 300,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: colorTarjeta,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 15),
                        Text(
                          "I'm ${rival.firstName}",
                          style: TextStyle(
                            color: Colors.grey[300],
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "${rival.lastName}",
                          style: TextStyle(
                            color: Colors.teal[500],
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Image.asset(
                                rival.image!,
                                width: 160,
                                height: 160,
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    right: 5,
                                    bottom: 10,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${rival.jobTitle}",
                                        style: TextStyle(
                                          color: Colors.grey[300],
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        "${rival.age}",
                                        style: TextStyle(
                                          color: Colors.grey[300],
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          //boton por defecto cuando se han elegido todos los rivales
          if (rivalesSeleccionados.length == widget.numRivales)
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => GlassTileGame(
                      nombre: widget.nombre,
                      apellido: widget.apellido,
                      avatarElegido: widget.avatarElegido,
                      numRivales: widget.numRivales,
                    ),
                  ),
                );
              },
              child: const Text("Play"),
            ),
        ],
      ),
    );
  }
}