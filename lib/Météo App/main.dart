import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CityProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Météo",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class City {
  String name;
  double lat;
  double lon;

  City(this.name, this.lat, this.lon);
}

class Weather {
  double temperature;
  double wind;
  int code;

  Weather(this.temperature, this.wind, this.code);
}

class CityProvider extends ChangeNotifier {
  List<City> cities = [
    City("Paris", 48.8566, 2.3522)
  ];

  int selected = 0;

  City get currentCity => cities[selected];

  void addCity(String name, double lat, double lon) {
    cities.add(City(name, lat, lon));
    notifyListeners();
  }

  void removeCity(int index) {
    cities.removeAt(index);
    if (selected >= cities.length) selected = cities.length - 1;
    notifyListeners();
  }

  void selectCity(int index) {
    selected = index;
    notifyListeners();
  }
}

Future<Weather> fetchWeather(double lat, double lon) async {
  final url =
      "https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&current_weather=true&wind_speed_unit=kmh&timezone=Europe%2FParis";

  final response = await http.get(Uri.parse(url));
  final data = jsonDecode(response.body);

  final w = data["current_weather"];

  return Weather(
    w["temperature"].toDouble(),
    w["windspeed"].toDouble(),
    w["weathercode"],
  );
}

String weatherDescription(int code) {
  if (code == 0) return "Ciel dégagé";
  if (code >= 1 && code <= 3) return "Nuageux";
  if (code == 45 || code == 48) return "Brouillard";
  if (code >= 51 && code <= 67) return "Pluie";
  if (code >= 71 && code <= 77) return "Neige";
  if (code >= 80 && code <= 82) return "Averses";
  if (code == 95) return "Orage";
  return "Inconnu";
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  Future<Weather>? weather;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final city = context.read<CityProvider>().currentCity;
    weather = fetchWeather(city.lat, city.lon);
  }

  void refreshWeather() {
    final city = context.read<CityProvider>().currentCity;
    setState(() {
      weather = fetchWeather(city.lat, city.lon);
    });
  }

  void showAddCityDialog() {
    final name = TextEditingController();
    final lat = TextEditingController();
    final lon = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Ajouter une ville"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: "Nom")),
            TextField(controller: lat, decoration: const InputDecoration(labelText: "Latitude")),
            TextField(controller: lon, decoration: const InputDecoration(labelText: "Longitude")),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              context.read<CityProvider>().addCity(
                name.text,
                double.parse(lat.text),
                double.parse(lon.text),
              );
              Navigator.pop(context);
            },
            child: const Text("Ajouter"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final provider = context.watch<CityProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Application Météo"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: showAddCityDialog,
          )
        ],
      ),

      body: Column(
        children: [

          SizedBox(
            height: 80,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: provider.cities.length,
              itemBuilder: (context, i) {

                final city = provider.cities[i];

                return GestureDetector(
                  onTap: () {
                    provider.selectCity(i);
                    refreshWeather();
                  },
                  onLongPress: () {
                    provider.removeCity(i);
                    refreshWeather();
                  },
                  child: Card(
                    margin: const EdgeInsets.all(8),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Center(child: Text(city.name)),
                    ),
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: FutureBuilder(
              future: weather,
              builder: (context, snapshot) {

                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final w = snapshot.data!;

                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(provider.currentCity.name,
                          style: const TextStyle(fontSize: 28)),

                      const SizedBox(height: 20),

                      Text("${w.temperature} °C",
                          style: const TextStyle(fontSize: 40)),

                      const SizedBox(height: 10),

                      Text("Vent : ${w.wind} km/h"),

                      const SizedBox(height: 10),

                      Text(weatherDescription(w.code)),
                    ],
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}