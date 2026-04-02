import 'package:flutter/material.dart';
import 'package:solar_energy_app/widgets/energy_card_widget.dart';
import '../widgets/navbar_widget.dart';
import '../widgets/light_card_widget.dart';
import '../widgets/light_chart_widget.dart';
import '../widgets/energy_chart_widget.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: NavBarWidget(),
        body: SingleChildScrollView(
            child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 40, left: 20, bottom: 16),
                  child: LightCardWidget(),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 40, right: 20, bottom: 16),
                  child: EnergyCardWidget(),
                )
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: LightChartWidget(),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: EnergyChartWidget(),
            ),
          ],
        )));
  }
}
