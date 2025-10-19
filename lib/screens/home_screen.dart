import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/theme_selector.dart';
import '../widgets/forecast_tile.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Busca inicial - São Paulo
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WeatherProvider>().fetchWeather("São Paulo");
    });
  }

  @override
  Widget build(BuildContext context) {
    final weatherProvider = context.watch<WeatherProvider>();
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.blue[50],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "ClimaApp",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: const [ThemeSelector()],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔍 Campo de busca
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: "Digite o nome da cidade...",
                        filled: true,
                        fillColor: isDark
                            ? Colors.grey[900]
                            : Colors.white.withOpacity(0.9),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                      onSubmitted: (value) {
                        if (value.isNotEmpty) {
                          weatherProvider.fetchWeather(value);
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: () {
                      final city = _controller.text.trim();
                      if (city.isNotEmpty) {
                        weatherProvider.fetchWeather(city);
                      }
                    },
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // 🌀 Status de carregamento
              if (weatherProvider.isLoading)
                const Expanded(
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                )
              else if (weatherProvider.currentWeather == null)
                const Expanded(
                  child: Center(
                    child: Text(
                      "Buscando dados...",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                  ),
                )
              else
                Expanded(
                  child: ListView(
                    children: [
                      // ☀️ Clima atual
                      _buildCurrentWeather(weatherProvider, isDark),
                      const SizedBox(height: 25),

                      // ⏰ Previsão por hora
                      Text(
                        "Próximas horas",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 160,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: weatherProvider.hourlyForecast.length,
                          itemBuilder: (context, index) {
                            final forecast =
                                weatherProvider.hourlyForecast[index];
                            return ForecastTile(forecast: forecast);
                          },
                        ),
                      ),

                      const SizedBox(height: 25),

                      // 📅 Próximos 6 dias
                      Text(
                        "Próximos 6 dias",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 160,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: weatherProvider.dailyForecast.length,
                          itemBuilder: (context, index) {
                            final day = weatherProvider.dailyForecast[index];
                            return GestureDetector(
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DetailScreen(day: day),
                                ),
                              ),
                              child: Container(
                                width: 120,
                                margin: const EdgeInsets.only(right: 10),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: isDark
                                      ? Colors.white.withOpacity(0.08)
                                      : Colors.blue[100],
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      day.date.substring(5), // mostra mês/dia
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: isDark
                                            ? Colors.white
                                            : Colors.black,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Image.network(
                                      "https:${day.icon}",
                                      width: 45,
                                      height: 45,
                                      errorBuilder: (_, __, ___) =>
                                          const Icon(Icons.cloud, size: 40),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      "${day.maxTempC.toStringAsFixed(0)}° / ${day.minTempC.toStringAsFixed(0)}°",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: isDark
                                            ? Colors.white
                                            : Colors.black87,
                                      ),
                                    ),
                                    Text(
                                      day.condition,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: isDark
                                            ? Colors.grey[400]
                                            : Colors.grey[700],
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentWeather(WeatherProvider provider, bool isDark) {
    final weather = provider.currentWeather!;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: isDark
            ? Colors.white.withOpacity(0.08)
            : Colors.blue.withOpacity(0.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            provider.currentCity,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Image.network(
            "https:${weather.icon}",
            width: 100,
            height: 100,
            errorBuilder: (_, __, ___) =>
                const Icon(Icons.cloud, size: 80, color: Colors.blueGrey),
          ),
          const SizedBox(height: 8),
          Text(
            "${weather.tempC.toStringAsFixed(1)}°C",
            style: TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          Text(
            weather.condition,
            style: TextStyle(
              fontSize: 18,
              color: isDark ? Colors.grey[300] : Colors.grey[800],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.air, color: isDark ? Colors.grey : Colors.black),
              const SizedBox(width: 4),
              Text("${weather.windKph} km/h"),
              const SizedBox(width: 16),
              Icon(Icons.water_drop,
                  color: isDark ? Colors.grey : Colors.blueAccent),
              const SizedBox(width: 4),
              Text("${weather.humidity}%"),
            ],
          ),
        ],
      ),
    );
  }
}
