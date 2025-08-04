import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  final String apiKey = '39c0fcfa8f33e250375b4a593a741d17'; // 🔁 Replace with your real API key

  Future<double?> fetchTemperature(String city) async {
    final url = Uri.parse(
     'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric'
     );

    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['main']['temp'] as double;
    } else {
      return null;
    }
  }
}
final String apiKey = '39c0fcfa8f33e250375b4a593a741d17';
