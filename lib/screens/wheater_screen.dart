import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class WeatherScreen extends StatefulWidget {
  @override
  _WeatherScreenState createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  String _city = "San Luis Potosí";
  String _temperature = "Clima de SLP";
  String _condition = "Soleado";

  final String apiKey = "c0541ecd679c6869333204bbe0b7a392"; // ⚠️ pon tu API Key aquí

  Future<Map<String, dynamic>> fetchWeather(double lat, double lon) async {
    final url =
        "https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$lon&units=metric&lang=es&appid=$apiKey";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Error al cargar clima");
    }}

  Future<void> _getWeather() async {
    const lat = 22.1565;
    const lon = -100.9855;

    final data = await fetchWeather(lat, lon);

    // Simulación rápida (puedes quitarla cuando uses datos reales)
    await Future.delayed(Duration(seconds: 1));
    setState(() {
      _temperature = "${data['main']['temp']}°C";
      _condition = data['weather'][0]['description'];
    });
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Color(0xFF0D47A1); // Azul primario
    final accentColor = Color(0xFFFF6F00); // Naranja primario

    return  Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.wb_sunny, size: 80, color: accentColor),
              SizedBox(height: 20),
              Text(
                _city,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: primaryColor),
              ),
              SizedBox(height: 10),
              Text(
                _temperature,
                style: TextStyle(fontSize: 40, color: primaryColor),
              ),
              SizedBox(height: 10),
              Text(
                _condition,
                style: TextStyle(fontSize: 20),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentColor,
                  minimumSize: Size(double.infinity, 50),
                ),
                onPressed: _getWeather,
                child: Text("Actualizar clima"),
              ),

            ],
          ),
        ),

    );
  }
}
