class ForecastDay {
  final String date;
  final double maxTempC;
  final double minTempC;
  final String condition;
  final String icon;
  final double chanceOfRain;
  final String? cityName;

  ForecastDay({
    required this.date,
    required this.maxTempC,
    required this.minTempC,
    required this.condition,
    required this.icon,
    required this.chanceOfRain,
    this.cityName,
  });

  factory ForecastDay.fromJson(Map<String, dynamic> json, {String? city}) {
    return ForecastDay(
      date: json['date'] ?? '',
      maxTempC: (json['day']['maxtemp_c'] ?? 0).toDouble(),
      minTempC: (json['day']['mintemp_c'] ?? 0).toDouble(),
      condition: json['day']['condition']?['text'] ?? 'Sem dados',
      icon: json['day']['condition']?['icon'] ?? '',
      chanceOfRain: (json['day']['daily_chance_of_rain'] ?? 0).toDouble(),
      cityName: city,
    );
  }
}
