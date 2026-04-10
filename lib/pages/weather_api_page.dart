import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:weather_app/modles/weather_modle.dart';
import 'package:weather_app/services/weather_animation.dart';
import 'package:weather_app/services/weatherapi.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final _weatherService = WeatherService("a4ec0f472b7140acbd3214350251803");
  Weather? _weather;

  _fatchWeather({String cityName = ""}) async {
    if (cityName == "") {
      cityName = await _weatherService.getLocation();
    }

    try {
      final weather = await _weatherService.getWeather(cityName);

      setState(() {
        _weather = weather;
      });
    } catch (e) {
      throw Exception('Error in FatchWeather $e');
    }
  }

  

  List<String> cities = [];

  Future<void> loadCities() async {
    String data = await rootBundle.loadString('assets/log/cities500.json');

    List<dynamic> jsonList = jsonDecode(data);

    setState(() {
      cities =
          jsonList
              .map((city) => "${city["name"]}, ${city["country"]}")
              .toList();
    });
  }

  @override
  void initState() {
    super.initState();
    loadCities();
    _fatchWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: TextButton(
        onPressed: () {
          _showCityPicker(context);
        },
        child: Text(
          "Choose Location",
          style: GoogleFonts.openSans(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Colors.grey[500],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startTop,
      backgroundColor: Colors.white,
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 10,),
            Column(
              children: [
                Icon(Icons.location_on, color: Colors.grey[500], size: 30),
                SizedBox(height: 10),
                Text(
                  _weather?.cityName.toUpperCase() ?? "Loading City...",
                  style: GoogleFonts.openSans(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),

            GestureDetector(
              onTap: () {
                setState(() {
                  _weather = null;
                });
                _fatchWeather();
              },
              child: Lottie.asset(getWeatherAnimation(_weather?.mainCondition)),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  ' ${_weather?.temperature.round()}°',
                  style: TextStyle(
                    fontSize: 65,
                    fontWeight: FontWeight.w600,
                    color: Colors.blueGrey[800],
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  _weather?.mainCondition.toUpperCase() ?? "",
                  style: GoogleFonts.openSans(
                    fontSize: 24,
                    color: Colors.blueGrey[800],
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showCityPicker(BuildContext context) {
    String searchQuery = "";
    List<String> fCities = cities;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text("Choose City"),
              content: SizedBox(
                width: double.maxFinite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Search for a city...",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.search),
                      ),
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value;
                          fCities =
                              cities
                                  .where(
                                    (city) => city.toLowerCase().contains(
                                      searchQuery.toLowerCase(),
                                    ),
                                  )
                                  .toList();
                        });
                      },
                    ),
                    SizedBox(height: 10),

                    Expanded(
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: fCities.length,
                        itemBuilder: (context, index) {
                          final filteredCities = fCities;
                          return ListTile(
                            title: Text(filteredCities[index]),
                            onTap: () {
                              _fatchWeather(cityName: filteredCities[index]);
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "${filteredCities[index]} Selected",
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
