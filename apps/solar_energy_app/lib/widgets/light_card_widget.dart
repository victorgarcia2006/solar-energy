import 'package:flutter/material.dart';
import 'package:tabler_icons/tabler_icons.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:async';

class LightCardWidget extends StatefulWidget {
  @override
  _LightCardWidgetState createState() => _LightCardWidgetState();
}

class _LightCardWidgetState extends State<LightCardWidget> {
  Map<String, dynamic>? data;
  Timer? _timer; //Variable para el temporizador

  @override
  void initState() {
    super.initState();
    fetchData();
    _startAutoRefresh(); //Inicio el temporizador
  }

  @override
  void dispose() {
    _timer?.cancel(); //Cancelo el temporizador
    super.dispose();
  }

  //Funcion para obtener los datos
  Future<void> fetchData() async {
    //Guardo en una variable la respuesta
    final response = await http
        .get(Uri.parse('https://solarenergyapi.onrender.com/solar-data/last'));

    //Si la respuesta es correcta
    if (response.statusCode == 200) {
      setState(() {
        //Guardo en la variable data la respuesta en formato JSON
        data = json.decode(response.body);
      });
    } else {
      throw Exception(
          'Failed to load data'); //Si no es correcta, muestro un mensaje de error
    }
  }

  //Funcion para refrescar los datos
  void _startAutoRefresh() {
    _timer = Timer.periodic(Duration(seconds: 5), (timer) {
      fetchData(); //Cada 5 segundos refresco los datos
    });
  }


  @override
  //Construyo el widget
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      height: 132,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        elevation: 4,
        color: Color.fromRGBO(249, 244, 234, 1),
        child: Column(
          children: [
            Row(children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: 40, // Ajusta el tamaño según lo necesites
                  height: 40, // Ajusta el tamaño según lo necesites
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 4,
                        offset: Offset(0, 4), // changes position of shadow
                      ),
                    ],
                    gradient: LinearGradient(
                      colors: [
                        Color.fromRGBO(144, 207, 178, 1),
                        Color.fromRGBO(87, 165, 128, 1)
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(
                        100), // Opcional: para bordes redondeados
                  ),
                  child: Center(
                    child: Icon(
                      TablerIcons.bulb_filled,
                      size: 32, // Tamaño del icono
                      color: Colors.white, // Color del icono
                    ),
                  ),
                ),
              ),
              Text('Luz',
                  style: TextStyle(
                      fontSize: 24,
                      color: Color.fromRGBO(64, 63, 60, 1),
                      fontWeight: FontWeight.bold)),
            ]),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                data == null //Si no hay datos
                    ? CircularProgressIndicator(
                        color: Color.fromRGBO(250, 210, 132, 1)
                    ) //Muestro un indicador de carga
                    : Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          '${(data!['luz'] as double).toStringAsFixed(2)} W/m²', //Muestro el valor de la luz
                          style: TextStyle(
                              fontSize: 32,
                              color: Color.fromRGBO(64, 63, 60, 1),
                              fontWeight: FontWeight.bold),
                        ),
                      ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
