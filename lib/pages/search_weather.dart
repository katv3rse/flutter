import 'package:flutter/material.dart';
import '../services/weather_service.dart';

class SearchWeatherPage extends StatefulWidget {
  const SearchWeatherPage({super.key});

  @override
  State<SearchWeatherPage> createState() => _SearchWeatherPageState();
}

class _SearchWeatherPageState extends State<SearchWeatherPage> {
  final WeatherService service = WeatherService();
  List data = [];
  bool isLoading = false;
  String error = '';
  final TextEditingController controller = TextEditingController();

  Future<void> searchWeather(String city) async {
    setState(() {
      isLoading = true;
      error = '';
    });

    try {
      data = await service.getByCity(city);
    } catch (e) {
      error = 'Failed to fetch weather: $e';
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search Weather")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                  hintText: "Enter city",
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: () => searchWeather(controller.text),
                  )),
            ),
            const SizedBox(height: 16),
            if (isLoading)
              const CircularProgressIndicator()
            else if (error.isNotEmpty)
              Text(error, style: const TextStyle(color: Colors.red))
            else if (data.isNotEmpty)
                Expanded(
                  child: ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      final item = data[index];
                      final weather = item["weather"][0];
                      final temp = item["main"]["temp"];
                      return ListTile(
                        leading: Image.network(
                          "https://openweathermap.org/img/wn/${weather['icon']}@2x.png",
                          width: 50,
                          height: 50,
                        ),
                        title: Text("${weather['description'].toString().toUpperCase()}"),
                        subtitle: Text("$temp °C at ${item['dt_txt']}"),
                      );
                    },
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
