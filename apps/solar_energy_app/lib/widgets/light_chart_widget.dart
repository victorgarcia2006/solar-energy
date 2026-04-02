import 'dart:async';
import 'package:flutter/material.dart';
import 'package:solar_energy_app/screens/light_screen.dart';
import './button_icon_widget.dart';
import 'package:tabler_icons/tabler_icons.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LightChartWidget extends StatefulWidget {
  @override
  _LightChartWidgetState createState() => _LightChartWidgetState();
}

class _LightChartWidgetState extends State<LightChartWidget> {
  //Declaro una variable para los datos que vengan de la api
  List<FlSpot> _dataPoints = [];
  Timer? _timer; //Declaro un timer

  @override
  void initState() {
    super.initState();
    fetchData();
    _startAutoRefresh();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  //Funcion para obtener los datos de la api
  Future<void> fetchData() async {
    //Guardo la respuesta en una variable
    final response = await http
        .get(Uri.parse('https://solarenergyapi.onrender.com/solar-data'));

    //Si la respuesta es correcta
    if (response.statusCode == 200) {
      List<dynamic> jsonData = json.decode(response.body);

      //Pongo los datos en orden descendente
      jsonData = jsonData.reversed.toList();

      //Convierte los datos a puntos
      List<FlSpot> newDataPoints = jsonData.asMap().entries.map((entry) {
        int index = entry.key; // Posición en la lista
        double lightValue =
            (entry.value['luz'] as num).toDouble(); // Valor de luz

        return FlSpot(index.toDouble(), lightValue);
      }).toList();

      setState(() {
        _dataPoints = newDataPoints;
      });
    }
  }

  //Funcion para refrescar los datos
  void _startAutoRefresh() {
    _timer = Timer.periodic(Duration(seconds: 5), (timer) {
      fetchData(); //Cada 5 segundos refresco los datos
    });
  }

  //Construye el widget
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: 380,
        height: 280,
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          elevation: 4,
          color: Color.fromRGBO(249, 244, 234, 1),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 16, top: 4),
                    child: Text(
                      'Lecturas de luz',
                      style: TextStyle(
                          fontSize: 24,
                          color: Color.fromRGBO(64, 63, 60, 1),
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                      padding: EdgeInsets.only(right: 16, top: 4),
                      child: ButtonIconWidget(
                          backgroundColor: MaterialStatePropertyAll<Color>(
                              Color.fromRGBO(250, 210, 132, 1)),
                          icon: Icon(TablerIcons.chevron_right),
                          color: Color.fromRGBO(255, 255, 255, 1),
                          onPressed: () => {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => LightScreen()))
                              }))
                ],
              ),
              Padding(
                padding: EdgeInsets.only(top: 40, left: 12, right: 12),
                child: AspectRatio(
                    aspectRatio: 2.5,
                    //Construimos el grafico
                    child: LineChart(LineChartData(
                        gridData: FlGridData(show: false),
                        titlesData: FlTitlesData(
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                interval: 1,
                                reservedSize: 40,
                                getTitlesWidget: (value, meta) {
                                  return Text('${value.toStringAsFixed(2)} W/m²',
                                      style: TextStyle(fontSize: 10));
                                },
                              ),
                            ),
                            rightTitles: AxisTitles(
                                sideTitles: SideTitles(showTitles: false)),
                            topTitles: AxisTitles(
                                sideTitles: SideTitles(showTitles: false)),
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 20,
                                getTitlesWidget: (value, meta) {
                                  return Text(value.toInt().toString(),
                                      style: TextStyle(fontSize: 12));
                                },
                              ),
                            )),
                        borderData: FlBorderData(show: false),
                        lineBarsData: [
                          LineChartBarData(
                              spots: _dataPoints,
                              //isCurved: true,
                              barWidth: 3,
                              isStrokeCapRound: true,
                              dotData: FlDotData(show: true),
                              color: Color.fromRGBO(87, 165, 128, 1),
                              //Agregamos la sombra
                              belowBarData: BarAreaData(
                                  show: true,
                                  gradient: LinearGradient(
                                    colors: [
                                      Color.fromRGBO(87, 165, 128, 0.5),
                                      Color.fromRGBO(87, 165, 128, 0.1)
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  )))
                        ]))),
              ),
            ],
          ),
        ));
  }
}
