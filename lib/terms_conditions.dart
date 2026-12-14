/*
[] TODO: Añadir elementos y estilos de la cabecera. 
[] TODO: Añadir elementos y estilos para que la interfaz sea identica a la reflejada en la
    documentación.
[] TODO: Incluir flutter_lorem (paquete) para generar el texto. 10 parrafos y 1000 palabras. 
[] TODO: El botón aparece cuando el usuario lee el contenido completo del texto. 
[] TOOD: Funcionalidad del slider. 
[] TODO: Mi código es legible y está bien comentando.
 */

import 'package:flutter/material.dart';
import 'data/data_avatar.dart';
import 'select_avatar.dart';

class TermsConditions extends StatefulWidget {
  final String nombre;
  final String apellido;
  final int edad;

  const TermsConditions({
    super.key,
    required this.nombre,
    required this.apellido,
    required this.edad,
  });

  @override
  State<TermsConditions> createState() => _TermsConditionsState();
}

class _TermsConditionsState extends State<TermsConditions> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
