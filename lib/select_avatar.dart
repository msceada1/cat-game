/*
[] TODO: Añadir elementos y estilos de la cabecera. 
[] TODO: Crear y añadir elementos y estilos de un personaje. 
[] TODO: Crear el layout correspondiente para mostrar todos los personajes disponibles. 
[] TODO: Funcionalidad para seleccionar y quitar la selección de un personaje. 
[] TODO: Mostrar el mensaje cuando se selecciona un personaje. 
[] TODO: Funcionalidad del botón de la parte superior derecha.
[] TODO: Mi código es legible y está bien comentando.
 */


import 'package:flutter/material.dart';
import 'data/avatar.dart';
import 'data/data_avatar.dart';
import 'opponents.dart';

class SelectAvatar extends StatefulWidget {
  final String nombre;
  final String apellido;
  final int edad;
  final int numRivales;

  const SelectAvatar({
    super.key,
    required this.nombre,
    required this.apellido,
    required this.edad,
    required this.numRivales,
  });

  @override
  State<SelectAvatar> createState() => _SelectAvatarState();
}

class _SelectAvatarState extends State<SelectAvatar> {
  List<Avatar> listaAvatares = [];
  int? posicionSeleccionada; //guarda el índice del avatar seleccionado

  @override
  void initState() {
    super.initState();
    listaAvatares = DataAvatar.obtenerAvatars();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(176, 32, 77, 1),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text("Choose your avatar"),
        actions: [
          IconButton(
            icon: const Icon(Icons.sports_mma, size: 35),
            onPressed: () {
              //solo se avanza si el usuario ha elegido un avatar
              if (posicionSeleccionada != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Opponents(
                      nombre: widget.nombre,
                      apellido: widget.apellido,
                      edad: widget.edad,
                      numRivales: widget.numRivales,
                      avatarElegido: listaAvatares[posicionSeleccionada!],
                    ),
                  ),
                );
              }
            },
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: listaAvatares.length,
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 128,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          Avatar avatar = listaAvatares[index];
          bool estaSeleccionado = (posicionSeleccionada == index);

          Color colorCirculo;
          if (estaSeleccionado) {
            colorCirculo = const Color.fromRGBO(176, 32, 77, 1);
          } else {
            colorCirculo = const Color.fromRGBO(14, 83, 98, 1);
          }

          return GestureDetector(
            //presionado largo para seleccionar
            onLongPress: () {
              setState(() {
                posicionSeleccionada = index;
              });
            },
            //doble toque para quitar la selección
            onDoubleTap: () {
              if (estaSeleccionado) {
                setState(() {
                  posicionSeleccionada = null;
                });
              }
            },
            child: Container(
              decoration: BoxDecoration(
                color: colorCirculo,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Image.asset(
                  avatar.image!,
                  width: 64,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}