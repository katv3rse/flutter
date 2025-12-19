import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  final String apiKey = "6db8b0ae74a8734a37f661f9efa0917e";

  Future<List> getByLocation(double lat, double lon) async {
    final url =
        "https://api.openweathermap.org/data/2.5/forecast?lat=$lat&lon=$lon&units=metric&appid=$apiKey";
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['list'];
    } else {
      throw Exception("Failed to fetch weather data");
    }
  }

  Future<List> getByCity(String city) async {
    final url =
        "https://api.openweathermap.org/data/2.5/forecast?q=$city&units=metric&appid=$apiKey";
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['list'];
    } else {
      throw Exception("Failed to fetch weather data for $city");
    }
  }
}
