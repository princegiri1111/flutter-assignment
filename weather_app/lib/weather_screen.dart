import 'package:flutter/material.dart';
import 'weather_service.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController _cityController = TextEditingController();
  double? _temperature;
  String? _error;

  void _fetchWeather() async {
    final city = _cityController.text.trim();
    if (city.isEmpty) {
      setState(() => _error = "Please enter a city name");
      return;
    }

    final temp = await WeatherService().fetchTemperature(city);
    setState(() {
      if (temp != null) {
        _temperature = temp;
        _error = null;
      } else {
        _temperature = null;
        _error = 'Could not fetch temperature. Try another city.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Weather App")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _cityController,
              decoration: const InputDecoration(
                labelText: 'Enter city name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _fetchWeather,
              child: const Text("Get Temperature"),
            ),
            const SizedBox(height: 30),
            if (_temperature != null)
              Text(
                "Temperature: ${_temperature!.toStringAsFixed(1)} °C",
                style: const TextStyle(fontSize: 24),
              ),
            if (_error != null)
              Text(
                _error!,
                style: const TextStyle(color: Colors.red),
              ),
          ],
        ),
      ),
    );
  }
}
