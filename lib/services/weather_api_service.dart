import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherApiService {
  static const _apiKey = 'SUA_CHAVE_AQUI'; // 🔑 Coloque sua chave da WeatherAPI
  static const _baseUrl = 'https://api.weatherapi.com/v1/forecast.json';

  static Future<Map<String, dynamic>> fetchWeather(String city) async {
    final uri = Uri.parse(
        "$_baseUrl?key=$_apiKey&q=$city&lang=pt&days=1&aqi=no&alerts=no");

    final response = await http.get(uri);
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Erro ao buscar dados de clima: ${response.statusCode}");
    }
  }
}
