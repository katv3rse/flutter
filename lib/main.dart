import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const WeatherPage(),
    );
  }
}

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  String status = 'Fetching location...';
  Map<String, dynamic>? weatherData;

  final String apiKey = 'YOUR_API_KEY_HERE'; // Replace with your OpenWeatherMap API key

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  Future<void> _fetchWeather() async {
    try {
      // 1️⃣ Get location
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() {
          status = 'Location services are disabled.';
        });
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() {
            status = 'Location permission denied.';
          });
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() {
          status = 'Location permission permanently denied.';
        });
        return;
      }

      Position pos = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      setState(() {
        status = 'Fetching weather for Lat: ${pos.latitude}, Lon: ${pos.longitude}';
      });

      // 2️⃣ Fetch weather data
      final url =
          'https://api.openweathermap.org/data/2.5/weather?lat=${pos.latitude}&lon=${pos.longitude}&units=metric&appid=$apiKey';
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        setState(() {
          weatherData = json.decode(response.body);
          status = '';
        });
      } else {
        setState(() {
          status = 'Failed to fetch weather';
        });
      }
    } catch (e) {
      setState(() {
        status = 'Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weather App')),
      body: Center(
        child: weatherData != null
            ? WeatherWidget(data: weatherData!)
            : Text(status, textAlign: TextAlign.center),
      ),
    );
  }
}

class WeatherWidget extends StatelessWidget {
  final Map<String, dynamic> data;
  const WeatherWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final temp = data['main']['temp'];
    final description = data['weather'][0]['description'];
    final icon = data['weather'][0]['icon'];

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.network('https://openweathermap.org/img/wn/$icon@2x.png'),
        const SizedBox(height: 10),
        Text('${temp.toString()} °C',
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Text(description, style: const TextStyle(fontSize: 20)),
      ],
    );
  }
}
