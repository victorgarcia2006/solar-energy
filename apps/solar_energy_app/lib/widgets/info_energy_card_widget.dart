import 'package:flutter/material.dart';
import 'package:tabler_icons/tabler_icons.dart';
import 'package:intl/intl.dart';

class InfoEnergyCardWidget extends StatelessWidget {
  final double energy;
  final String date;

  const InfoEnergyCardWidget(
      {Key? key, required this.energy, required this.date});

  String formatDate(String isoDate) {
    DateTime dateTime = DateTime.parse(isoDate);
    String formattedDate = DateFormat('dd/MM/yyyy HH:mm').format(dateTime);
    return formattedDate;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 80,
        child: Card(
          elevation: 4, // Sombra de la tarjeta
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          color: Color.fromRGBO(249, 244, 234, 1), // Color de la tarjeta
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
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
                        Color.fromRGBO(250, 210, 132, 1),
                        Color.fromRGBO(250, 174, 132, 1)
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(
                        100), // Opcional: para bordes redondeados
                  ),
                  child: Center(
                    child: Icon(
                      TablerIcons.sun_filled, // Icono
                      size: 32, // Tamaño del icono
                      color: Colors.white, // Color del icono
                    ),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4.0),
                    child: Text('Energía: $energy J/m²',
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 20,
                          color: Color.fromRGBO(64, 63, 60, 1),
                          fontWeight: FontWeight.bold,
                        )),
                  ),
                  Row(
                    children: [
                      Text('Fecha: ',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              fontSize: 16,
                              color: Color.fromRGBO(64, 63, 60, 1),
                              fontWeight: FontWeight.bold)),
                      Text(formatDate(date),
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              fontSize: 16,
                              color: Color.fromRGBO(64, 63, 60, 1),
                              fontWeight: FontWeight.normal)),
                    ],
                  )
                ],
              ),
            ],
          ),
        ));
  }
}
