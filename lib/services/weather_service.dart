import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:weather_app/models/weather_model.dart';

class WeatherService {
  String baseUrl = 'http://api.weatherapi.com/v1';
  String apiKey = 'b5631f776949471a88d193826242810';
  Future<WeatherModel> getWeather({required String cityName}) async {
    http.Response response = await http.get(
        Uri.parse('$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=7'));
    Map<String, dynamic> data = jsonDecode(response.body);
    print(data);
    WeatherModel weather = WeatherModel.fromJson(data);
    return weather;
  }
}
