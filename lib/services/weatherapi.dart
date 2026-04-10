import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:weather_app/modles/weather_modle.dart';
import 'package:http/http.dart' as http;

class WeatherService {
  // ignore: constant_identifier_names
  static const BASE_URL = "http://api.weatherapi.com/v1/current.json";
  final String apiKey;
  WeatherService(this.apiKey);

  Future<Weather> getWeather(String value) async {
    final response = await http.get(
      Uri.parse('$BASE_URL?key=$apiKey&q=$value&aqi=no'),
    );

    if (response.statusCode == 200) {
      return Weather.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load weather data');
    }
  }

  Future<String> getLocation() async {
    // get Premissiono
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    // fatch location
    Position position = await Geolocator.getCurrentPosition(
      locationSettings: LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
      ),
    );

    String location = "${position.latitude}, ${position.longitude}";

    return location;
  }
}
