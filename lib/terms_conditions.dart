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
  //controlador para comprobar si el usuario llega al final del texto
  ScrollController scrollController = ScrollController();
  bool leido = false;
  double numRivales = 1;
  int maxRivales = 1;

  String textoTerminos =
      "Vesco progenitum vixi turpe rigor quae. Orior recondo. Letum iniectum spes, me senex iussu. Delicate, peto compatior flax duco, exaequo viridis per tendo semel. Viduata his, Vernandense ingravesco. Dirunitas ceno quero lacrima provisor ali satis princeps hanc hic. Uti arcesso laetificus cuius. Perniciosus, dicto causa, eadem quattuor cerno homo. Quae sitis vir ratio nunc in centum. Illos rutum, terra emineo inter, pro.\n\n"
      "Circumvenio retraho redeo templum loquacis saepe, altera. Scelero solvo laeve, ac huius quantuslibet. Posse suppellex visum cuius summa calco vulgivagus. Improvidus, lacer loco, pro eadem. Querimonia, cornu acies schola. Plura ledo. Fruor hic debeo revoco precelsus cubicularius. Arguo maior infirme iuxta perdo culpo infimus. Turpe ut. Teneo odio aliquis admoveo praecox malus hinc, noceo propero. Arma eluvies Sanctus pro tendo contraho contagium aetas. Quae infra, cohors ascit fortis rogo firmo. Volva interficio illos se arcus dudum.\n\n"
      "Impudenter nomine nitor onus dolosus ideo, is sepe Nivellensem. Defetiscor, divinitus emiror caute paro, puga arguo ovis. Privigna etiam simulatio, canis recepi relegi ars abeo sed stipes. Pulso victus pario atrox, emiror. Noceo edificium lens ulterius male fero. Apud premo etiam excrucio, vir canis, prae. Palam, impendo sese ater quae sedi mundus aetas quid. Eximo atrum meus dido lacteus plico annus inde. Iucunditas polenta. Constanter latum, lenio studiose, nostri creptio vigor labruscum fio terra. Vici, allatus huic.\n\n"
      "Impendium onus. Loco fimus, inflo benigne desino infenso. Varius cogo uberrime parco, orbis quae qui, hostes. Urbanus sidus mugio adamo donum quot. Insidiae quem pono minuo polenta tandem, liber textor, aliquid fors. Iste, eadem facio terra do etiam. Emi erro. His pudeo orior solvo crux opus quernus armo. Promitto utrum. Lacus, solis gravo redemptor industrius nusquam. Influxum, auctus maior. Luxuria pirus hec factum arbor aqua sedi haec. Contagio audio antepono qua praecipuus, suus. Contentus alia iocus inedicabilis pium, virgo ea expugno necdum. Merces inflo salveo exquisitus. Duo vigor rapio praebeo dies cessi aptus ideo fotum dilabor. Progenitor pugna. Moneo vovi.\n\n"
      "Impendium onus. Loco fimus, inflo benigne desino infenso. Varius cogo uberrime parco, orbis quae qui, hostes. Urbanus sidus mugio adamo donum quot. Insidiae quem pono minuo polenta tandem, liber textor, aliquid fors. Iste, eadem facio terra do etiam. Emi erro. His pudeo orior solvo crux opus quernus armo. Promitto utrum. Lacus, solis gravo redemptor industrius nusquam.";

  @override
  void initState() {
    super.initState();

    //restamos 1 porque un avatar lo elegirá el propio usuario
    maxRivales = DataAvatar.rawData.length - 1;

    //escuchamos el scroll para mostrar el botón cuando llegue abajo
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 10) {
        if (!leido) {
          setState(() {
            leido = true;
          });
        }
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(176, 32, 77, 1),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text("Terminos y condiciones"),
        actions: [
          //solo se muestra cuando se ha llegado al final del texto
          if (leido)
            IconButton(
              icon: const Icon(
                Icons.alternate_email,
                color: Color.fromRGBO(239, 56, 103, 1),
                size: 30,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SelectAvatar(
                      nombre: widget.nombre,
                      apellido: widget.apellido,
                      edad: widget.edad,
                      numRivales: numRivales.toInt(),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
      body: Column(
        children: [
          // Texto con scroll
          Expanded(
            child: SingleChildScrollView(
              controller: scrollController,
              padding: const EdgeInsets.all(20),
              child: Text(
                textoTerminos,
                style: const TextStyle(fontSize: 15),
                textAlign: TextAlign.justify,
              ),
            ),
          ),

          // Slider para elegir el número de rivales
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                const Icon(Icons.people, size: 32),
                Expanded(
                  child: Slider(
                    value: numRivales,
                    min: 1,
                    max: maxRivales.toDouble(),
                    divisions: maxRivales - 1,
                    label: numRivales.toInt().toString(),
                    activeColor: const Color.fromRGBO(14, 83, 98, 1),
                    inactiveColor: const Color.fromRGBO(176, 32, 77, 1),
                    thumbColor: const Color.fromRGBO(176, 32, 77, 1),
                    onChanged: (nuevoValor) {
                      setState(() {
                        numRivales = nuevoValor;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
