import 'package:flutter/material.dart';
import '../widgets/navbar_widget.dart';
import '../widgets/info_energy_card_widget.dart';
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class EnergyScreen extends StatefulWidget {
  @override
  _EnergyScreenState createState() => _EnergyScreenState();
}

class _EnergyScreenState extends State<EnergyScreen> {
  late Future<List<dynamic>> futureData; // Se cambia el tipo de variable
  Timer? _timer; //Variable para el temporizador

  @override
  void initState() {
    super.initState(); //Inicio el temporizador
    futureData = fetchData(); //Obtengo los datos
    _startAutoRefresh(); //Inicio el temporizador
  }

  @override
  void dispose() {
    _timer?.cancel(); //Cancelo el temporizador
    super.dispose();
  }

  //Funcion para obtener los datos
  Future<List<dynamic>> fetchData() async {
    //Guardo en una variable la respuesta
    final response = await http
        .get(Uri.parse('https://solarenergyapi.onrender.com/solar-data'));
    //Si la respuesta es correcta
    if (response.statusCode == 200) {
      //Guardo en la variable data la respuesta en formato JSON
      List<dynamic> jsonData = json.decode(response.body);
      setState(() {
        futureData = Future.value(jsonData); // Se actualiza futureData
      });
      return jsonData;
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: NavBarWidget(backButton: true),
      body: FutureBuilder<List<dynamic>>(
        future: futureData,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              padding: EdgeInsets.only(top: 40, left: 12, right: 12, bottom: 16),
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                return Padding(
                    padding: const EdgeInsets.only(bottom: 20.0),
                    child: InfoEnergyCardWidget(
                      energy: snapshot.data![index]['energia'],
                      date: snapshot.data![index]['timestamp'],
                    ));
              },
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text('Error al cargar los datos'),
            );
          }
          return Center(
            child: CircularProgressIndicator(
                color: Color.fromRGBO(250, 210, 132, 1)),
          );
        },
      ),
    );
  }
}
