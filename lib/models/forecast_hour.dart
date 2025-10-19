class ForecastHour {
  final String time; // Ex: "2025-10-19 15:00"
  final double tempC; // Temperatura
  final String condition; // Ex: "Ensolarado"
  final String icon; // URL parcial (sem https)
  final double windKph; // Velocidade do vento
  final int humidity; // Umidade
  final String? cityName; // Nome da cidade (opcional)

  ForecastHour({
    required this.time,
    required this.tempC,
    required this.condition,
    required this.icon,
    required this.windKph,
    required this.humidity,
    this.cityName,
  });

  factory ForecastHour.fromJson(Map<String, dynamic> json, {String? city}) {
    return ForecastHour(
      time: json['time'] ?? '',
      tempC: (json['temp_c'] ?? 0).toDouble(),
      condition: json['condition']?['text'] ?? 'Sem dados',
      icon: json['condition']?['icon'] ?? '',
      windKph: (json['wind_kph'] ?? 0).toDouble(),
      humidity: (json['humidity'] ?? 0).toInt(),
      cityName: city,
    );
  }

  Map<String, dynamic> toJson() => {
        'time': time,
        'temp_c': tempC,
        'condition': {'text': condition, 'icon': icon},
        'wind_kph': windKph,
        'humidity': humidity,
        'city': cityName,
      };
}
