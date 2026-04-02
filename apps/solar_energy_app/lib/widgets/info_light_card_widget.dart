import 'package:flutter/material.dart';
import 'package:tabler_icons/tabler_icons.dart';
import 'package:intl/intl.dart';

class InfoLightCardWidget extends StatelessWidget {
  final double light;
  final String date;

  const InfoLightCardWidget(
      {Key? key, required this.light, required this.date});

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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4.0),
                    child: Text('Luz: $light W/m²',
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
