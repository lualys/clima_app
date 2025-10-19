import 'dart:convert';

/// Modelo principal que contém todas as informações de clima
class Weather {
  final WeatherLocation location;
  final CurrentWeather current;
  final List<ForecastDay> forecast;

  Weather({
    required this.location,
    required this.current,
    required this.forecast,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      location: WeatherLocation.fromJson(json['location']),
      current: CurrentWeather.fromJson(json['current']),
      forecast: (json['forecast']['forecastday'] as List)
          .map((day) => ForecastDay.fromJson(day))
          .toList(),
    );
  }
}

/// 📍 Localização da cidade
class WeatherLocation {
  final String name;
  final String region;
  final String country;
  final double lat;
  final double lon;
  final String localtime;

  WeatherLocation({
    required this.name,
    required this.region,
    required this.country,
    required this.lat,
    required this.lon,
    required this.localtime,
  });

  factory WeatherLocation.fromJson(Map<String, dynamic> json) {
    return WeatherLocation(
      name: json['name'] ?? '',
      region: json['region'] ?? '',
      country: json['country'] ?? '',
      lat: (json['lat'] ?? 0).toDouble(),
      lon: (json['lon'] ?? 0).toDouble(),
      localtime: json['localtime'] ?? '',
    );
  }
}

/// 🌡️ Condições atuais
class CurrentWeather {
  final double tempC;
  final String conditionText;
  final String conditionIcon;
  final double windKph;
  final int humidity;
  final double feelsLikeC;

  CurrentWeather({
    required this.tempC,
    required this.conditionText,
    required this.conditionIcon,
    required this.windKph,
    required this.humidity,
    required this.feelsLikeC,
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    return CurrentWeather(
      tempC: (json['temp_c'] ?? 0).toDouble(),
      conditionText: json['condition']?['text'] ?? '',
      conditionIcon: json['condition']?['icon'] ?? '',
      windKph: (json['wind_kph'] ?? 0).toDouble(),
      humidity: json['humidity'] ?? 0,
      feelsLikeC: (json['feelslike_c'] ?? 0).toDouble(),
    );
  }
}

/// 📅 Previsão por dia
class ForecastDay {
  final String date;
  final double maxTempC;
  final double minTempC;
  final String conditionText;
  final String conditionIcon;
  final List<ForecastHour> hours;

  ForecastDay({
    required this.date,
    required this.maxTempC,
    required this.minTempC,
    required this.conditionText,
    required this.conditionIcon,
    required this.hours,
  });

  factory ForecastDay.fromJson(Map<String, dynamic> json) {
    return ForecastDay(
      date: json['date'] ?? '',
      maxTempC: (json['day']?['maxtemp_c'] ?? 0).toDouble(),
      minTempC: (json['day']?['mintemp_c'] ?? 0).toDouble(),
      conditionText: json['day']?['condition']?['text'] ?? '',
      conditionIcon: json['day']?['condition']?['icon'] ?? '',
      hours: (json['hour'] as List)
          .map((hour) => ForecastHour.fromJson(hour))
          .toList(),
    );
  }
}

/// 🕒 Previsão por hora
class ForecastHour {
  final String time;
  final double tempC;
  final String conditionText;
  final String conditionIcon;
  final double windKph;
  final int humidity;
  final double feelsLikeC;

  ForecastHour({
    required this.time,
    required this.tempC,
    required this.conditionText,
    required this.conditionIcon,
    required this.windKph,
    required this.humidity,
    required this.feelsLikeC,
  });

  factory ForecastHour.fromJson(Map<String, dynamic> json) {
    return ForecastHour(
      time: json['time'] ?? '',
      tempC: (json['temp_c'] ?? 0).toDouble(),
      conditionText: json['condition']?['text'] ?? '',
      conditionIcon: json['condition']?['icon'] ?? '',
      windKph: (json['wind_kph'] ?? 0).toDouble(),
      humidity: json['humidity'] ?? 0,
      feelsLikeC: (json['feelslike_c'] ?? 0).toDouble(),
    );
  }
}

/// 🔄 Converte de JSON String direto para Weather
Weather weatherFromJson(String str) => Weather.fromJson(json.decode(str));
