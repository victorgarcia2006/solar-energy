import 'package:flutter/material.dart';
import '../widgets/navbar_widget.dart';
import '../widgets/info_light_card_widget.dart';
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class LightScreen extends StatefulWidget {
  @override
  _LightScreenState createState() => _LightScreenState();
}

class _LightScreenState extends State<LightScreen> {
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
        future: futureData, // Usamos la variable que ya tiene los datos
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
                child: CircularProgressIndicator(
                    color: Color.fromRGBO(250, 210, 132, 1)));
          } else if (snapshot.hasError) {
            return Center(child: Text('Error al cargar los datos'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No hay datos disponibles'));
          }

          return ListView.builder(
            padding: EdgeInsets.only(top: 40, left: 12, right: 12, bottom: 16),
            itemCount: snapshot.data!.length,
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 20.0),
                child: InfoLightCardWidget(
                  light: snapshot.data![index]['luz'],
                  date: snapshot.data![index]['timestamp'],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
