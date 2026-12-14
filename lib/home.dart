/*
[] TODO: Añadir los elementos para desarrollar la interfaz sin estilos.
[] TODO: Añadir estilos para que la interfaz sea identica a la reflejada en la
    documentación.
[] TODO: Estilo de los campos de entrada cambian cuando tienen el foco. 
[] TODO: Añadir para el primer campo de entrada la validación. Su valor debe tener entre 
    3 y 8 caracteres. El teclado a mostrar es acorde con los datos de entrada.
[] TODO: Añadir para el segundo campo de entrada la validación. Su valor debe tener entre 
    3 y 8 caracteres. El teclado a mostrar es acorde con los datos de entrada.
[] TODO: Añadir para el tercer campo de entrada la validación. La edad introducida
    debe estar comprendida entre 18 y 100 ambos inclusive. 
    El teclado a mostrar es acorde con los datos de entrada.
[] TODO: Añadir funcionalidad al botón.
[] TODO: Mi código es legible y está bien comentando.
 */

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_cat_game/terms_conditions.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  //clave para controlar las validaciones del formulario
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  //controladores para leer lo que escribe el usuario
  TextEditingController nombreController = TextEditingController();
  TextEditingController apellidoController = TextEditingController();
  TextEditingController edadController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logo.png',
                width: 250,
              ),

              //conjunto de campos y botón con margen de cincuenta pixeles por todos los lados
              Padding(
                padding: const EdgeInsets.all(50),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [

                      //validador de firstName
                      TextFormField(
                        controller: nombreController,
                        keyboardType: TextInputType.text,
                        decoration: const InputDecoration(
                          labelText: "First Name",
                          labelStyle: TextStyle(color: Colors.black),
                          enabledBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: Colors.black, width: 1.5),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide:
                                BorderSide(color: Colors.black, width: 1.5),
                          ),
                        ),
                        validator: (value) {
                          if (value == null ||
                              value.length < 3 ||
                              value.length > 8) {
                            return "Debe tener entre 3 y 8 caracteres";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 10),

                      //validador de lastName
                      TextFormField(
                        controller: apellidoController,
                        keyboardType: TextInputType.text,
                        decoration: const InputDecoration(
                          labelText: "Last Name",
                          labelStyle: TextStyle(color: Colors.black),
                          enabledBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: Colors.black, width: 1.5),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide:
                                BorderSide(color: Colors.black, width: 1.5),
                          ),
                        ),
                        validator: (value) {
                          if (value == null ||
                              value.length < 3 ||
                              value.length > 8) {
                            return "Debe tener entre 3 y 8 caracteres";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 10),
                      //validador de la edad
                      TextFormField(
                        controller: edadController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: "Age",
                          labelStyle: TextStyle(color: Colors.black),
                          enabledBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: Colors.black, width: 1.5),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide:
                                BorderSide(color: Colors.black, width: 1.5),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Introduce una edad";
                          }
                          //lo que el usuario introduce por consola
                          //lo casteo con parse
                          int? edad = int.parse(value);
                          if (edad == null || edad < 18 || edad > 100) {
                            return "La edad debe estar entre 18 y 100";
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      //botón Go!!
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromRGBO(239, 56, 103, 1),
                        ),
                        icon: const Icon(
                          Icons.gamepad,
                          color: Colors.blue,
                        ),
                        label: const Text(
                          "Go!!",
                          style: TextStyle(color: Colors.black),
                        ),
                        onPressed: () {
                          //si todos los campos son válidos pasamos a la siguiente pantalla
                          if (_formKey.currentState!.validate()) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TermsConditions(
                                  nombre: nombreController.text,
                                  apellido: apellidoController.text,
                                  edad: int.parse(edadController.text),
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
