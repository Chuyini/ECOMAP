import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class MovableWeatherMap extends StatefulWidget {
  const MovableWeatherMap({Key? key}) : super(key: key);

  @override
  State<MovableWeatherMap> createState() => _MovableWeatherMapState();
}

class _MovableWeatherMapState extends State<MovableWeatherMap> {
  LatLng markerPosition = LatLng(22.1565, -100.9855);
  String weatherInfo = "Cargando clima...";
  final LatLng sanLuis = LatLng(22.1565, -100.9855);
  @override
  void initState() {
    super.initState();
    _loadWeather(markerPosition);
  }

  Future<void> _loadWeather(LatLng position) async {
    const apiKey = "c0541ecd679c6869333204bbe0b7a392";
    final url =
        "https://api.openweathermap.org/data/2.5/weather?lat=${position.latitude}&lon=${position.longitude}&units=metric&lang=es&appid=$apiKey";

    final response = await http.get(Uri.parse(url));
    print("Clima es ${response.body}");
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final temp = data['main']['temp'];
      final desc = data['weather'][0]['description'];
      setState(() {
        weatherInfo = "$desc, $temp°C";
      });
    } else {
      setState(() {
        weatherInfo = "Error al cargar clima";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: markerPosition,
        initialZoom: 13.0,
        // 👉 cada vez que toques el mapa, se mueve el marcador
        onTap: (tapPosition, latlng) {
          setState(() {
            markerPosition = latlng;
          });
          _loadWeather(latlng);
        },
      ),
      children: [
        TileLayer(
          urlTemplate:
          "https://api.maptiler.com/maps/basic/{z}/{x}/{y}.png?key=ktMblcPlshGgULirIfj2", // ⚠️ Reemplaza con tu API Key de Maptiler
          userAgentPackageName: 'Jesus Manuel Lara',
        ),
        MarkerLayer(
          markers: [
            Marker(
              point: markerPosition,
              width: 80,
              height: 80,
              child: Tooltip(
                message: "Clima: $weatherInfo",
                child: Icon(Icons.location_on, color: Colors.red, size: 40),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
