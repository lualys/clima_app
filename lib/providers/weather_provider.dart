import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/forecast_hour.dart';
import '../models/forecast_day.dart';

class WeatherProvider extends ChangeNotifier {
  bool isLoading = false;
  String currentCity = "São Paulo";
  ForecastHour? currentWeather;
  List<ForecastHour> hourlyForecast = [];
  List<ForecastDay> dailyForecast = []; // ✅ NOVO: 6 dias de previsão

  final String _apiKey =
      "a7efbd26e4354e328b5185448251810"; // Substitua pela sua chave WeatherAPI

  Future<void> fetchWeather(String city) async {
    try {
      isLoading = true;
      notifyListeners();
      currentCity = city;

      // ✅ Pedindo 7 dias (1 atual + 6 próximos)
      final url = Uri.parse(
        "https://api.weatherapi.com/v1/forecast.json?key=$_apiKey&q=$city&lang=pt&days=7",
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // 🌡️ Clima atual
        currentWeather = ForecastHour.fromJson(
          {
            'time': data['location']['localtime'],
            'temp_c': data['current']['temp_c'],
            'condition': data['current']['condition'],
            'wind_kph': data['current']['wind_kph'],
            'humidity': data['current']['humidity'],
          },
          city: data['location']['name'],
        );

        // ⏰ Previsão por hora (para o dia atual)
        final forecastList = data['forecast']['forecastday'][0]['hour'] as List;
        hourlyForecast = forecastList
            .map(
                (e) => ForecastHour.fromJson(e, city: data['location']['name']))
            .toList();

        // 📅 Previsão diária (6 próximos dias)
        final dailyList = data['forecast']['forecastday'] as List;
        dailyForecast = dailyList
            .map((e) => ForecastDay.fromJson(e, city: data['location']['name']))
            .toList();
      } else {
        currentWeather = null;
        hourlyForecast = [];
        dailyForecast = [];
      }
    } catch (e) {
      debugPrint("Erro ao buscar clima: $e");
      currentWeather = null;
      hourlyForecast = [];
      dailyForecast = [];
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
