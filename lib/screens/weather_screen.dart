import 'package:flutter/material.dart';
import 'package:globo_fitness/models/weather.dart';
import 'package:globo_fitness/shared/menu_bottom.dart';
import 'package:globo_fitness/shared/menu_drawer.dart';
import '../helpers/http_helper.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({Key? key}) : super(key: key);
  @override
  _WeatherScreenState createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  Weather result = Weather('', '', 0, 0, 0, 0);
  final TextEditingController txtPlace = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weather')),
      bottomNavigationBar: const MenuBottom(),
      drawer: const MenuDrawer(),
      body: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(children: [
            Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                    controller: txtPlace,
                    onSubmitted: (value) {
                      // ignore: avoid_print
                      print(value);
                      getData();
                    },
                    decoration: InputDecoration(
                        hintText: 'Enter A City',
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.search),
                          onPressed: getData,
                        )))),
            weatherRow('Place: ', result.name),
            weatherRow('Description: ', result.description),
            weatherRow('Temperature: ', result.temperature.toStringAsFixed(2)),
            weatherRow('Percieved: ', result.percieved.toStringAsFixed(2)),
            weatherRow('Pressure: ', result.pressure.toString()),
            weatherRow('Humidity: ', result.humidity.toString()),
          ])),
    );
  }

  Future getData() async {
    HttpHelper helper = HttpHelper();
    result = await helper.getWeather(txtPlace.text);
    setState(() {});
  }

  Widget weatherRow(String label, String value) {
    Widget row = Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(children: [
          Expanded(
              flex: 3,
              child: Text(label,
                  style: TextStyle(
                      fontSize: 20, color: Theme.of(context).hintColor))),
          Expanded(
              flex: 4,
              child: Text(value,
                  style: TextStyle(
                      fontSize: 20, color: Theme.of(context).primaryColor)))
        ]));
    return row;
  }
}
