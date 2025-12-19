import 'package:flutter/material.dart';
import '../services/weather_service.dart';
import '../services/location_service.dart';

class LocationWeatherPage extends StatefulWidget {
  const LocationWeatherPage({super.key});

  @override
  State<LocationWeatherPage> createState() => _LocationWeatherPageState();
}

class _LocationWeatherPageState extends State<LocationWeatherPage> {
  final WeatherService service = WeatherService();
  List data = [];
  int page = 0;
  bool isLoading = true;
  String error = '';

  @override
  void initState() {
    super.initState();
    loadWeather();
  }

  Future<void> loadWeather() async {
    setState(() => isLoading = true);

    try {
      bool permissionGranted = await LocationService.checkPermission();
      if (!permissionGranted) {
        setState(() {
          error = 'Location permission denied';
          isLoading = false;
        });
        return;
      }

      final position = await LocationService.getCurrentPosition();

      data = await service.getByLocation(position.latitude, position.longitude);
    } catch (e) {
      setState(() {
        error = 'Failed to fetch weather: $e';
      });
    }

    setState(() => isLoading = false);
  }

  List<Color> getGradient(String main) {
    switch (main.toLowerCase()) {
      case 'clouds':
        return [Colors.grey.shade400, Colors.blueGrey.shade700];
      case 'rain':
      case 'drizzle':
        return [Colors.blue.shade300, Colors.blue.shade800];
      case 'thunderstorm':
        return [Colors.deepPurple, Colors.black87];
      case 'snow':
        return [Colors.lightBlue.shade100, Colors.white];
      case 'clear':
      default:
        return [Colors.orange.shade300, Colors.blue.shade400];
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (error.isNotEmpty) {
      return Scaffold(
        body: Center(
          child: Text(error,
              style: const TextStyle(color: Colors.red, fontSize: 18)),
        ),
      );
    }

    final item = data[page];
    final weather = item["weather"][0];
    final mainWeather = weather["main"];
    final temp = item["main"]["temp"];
    final description = weather["description"];
    final iconCode = weather["icon"];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Current Location Weather"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: getGradient(mainWeather),
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Card(
            color: Colors.white.withOpacity(0.85),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)),
            elevation: 8,
            child: Padding(
              padding:
              const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(item["dt_txt"],
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 16),
                  Image.network(
                    "https://openweathermap.org/img/wn/$iconCode@2x.png",
                    width: 100,
                    height: 100,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "$temp °C",
                    style: const TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepOrange),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description.toString().toUpperCase(),
                    style: const TextStyle(fontSize: 20, color: Colors.black87),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, size: 32),
                        onPressed: page > 0 ? () => setState(() => page--) : null,
                        color: Colors.blueAccent,
                      ),
                      const SizedBox(width: 40),
                      IconButton(
                        icon: const Icon(Icons.arrow_forward, size: 32),
                        onPressed: page < data.length - 1
                            ? () => setState(() => page++)
                            : null,
                        color: Colors.blueAccent,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
