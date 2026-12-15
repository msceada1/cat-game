import 'package:flutter/material.dart';

import 'data/avatar.dart';

class Winner extends StatelessWidget {
  final String nombre;
  final String apellido;
  final Avatar avatarElegido;

  const Winner(
      {Key? key,
      required this.nombre,
      required this.apellido,
      required this.avatarElegido})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(176, 32, 77, 1),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text("Winner"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              avatarElegido.image!,
              width: 150,
            ),
            const SizedBox(height: 20),
            Text(
              "¡Has ganado $nombre $apellido!",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromRGBO(239, 56, 103, 1),
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                //vuelve a la primera pantalla
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text("Volver a jugar"),
            ),
          ],
        ),
      ),
    );
  }
}
