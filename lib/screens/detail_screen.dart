import 'package:flutter/material.dart';
import '../models/forecast_day.dart';

class DetailScreen extends StatelessWidget {
  final ForecastDay day;

  const DetailScreen({super.key, required this.day});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Detalhes - ${day.cityName ?? 'Clima'}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [Colors.black87, Colors.grey[900]!]
                : [Colors.blue[100]!, Colors.white],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 10),
                Text(
                  _formatDate(day.date),
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                const SizedBox(height: 12),
                Image.network(
                  "https:${day.icon}",
                  width: 120,
                  height: 120,
                  errorBuilder: (_, __, ___) => const Icon(Icons.cloud,
                      size: 100, color: Colors.blueGrey),
                ),
                const SizedBox(height: 8),
                Text(
                  day.condition,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: isDark ? Colors.grey[300] : Colors.black87,
                  ),
                ),
                const SizedBox(height: 20),
                _buildTemperatureBox(isDark),
                const SizedBox(height: 30),

                // 🧭 Informações adicionais
                _buildInfoRow(
                  icon: Icons.water_drop,
                  label: "Chance de chuva",
                  value: "${day.chanceOfRain.toStringAsFixed(0)}%",
                  isDark: isDark,
                ),
                const SizedBox(height: 15),
                _buildInfoRow(
                  icon: Icons.air,
                  label: "Vento médio",
                  value: "${(day.maxTempC / 2.5).toStringAsFixed(1)} km/h",
                  isDark: isDark,
                ),
                const SizedBox(height: 15),
                _buildInfoRow(
                  icon: Icons.thermostat,
                  label: "Sensação térmica",
                  value:
                      "${((day.maxTempC + day.minTempC) / 2).toStringAsFixed(1)}°C",
                  isDark: isDark,
                ),
                const SizedBox(height: 15),
                _buildInfoRow(
                  icon: Icons.wb_sunny_outlined,
                  label: "Máx / Mín",
                  value:
                      "${day.maxTempC.toStringAsFixed(1)}° / ${day.minTempC.toStringAsFixed(1)}°",
                  isDark: isDark,
                ),

                const Spacer(),

                // 🔙 Botão voltar
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark
                        ? Colors.grey[800]
                        : Colors.blueAccent.withOpacity(0.8),
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 30,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios_new),
                  label: const Text(
                    "Voltar",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 Box com temperatura máxima e mínima
  Widget _buildTemperatureBox(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 40),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: isDark
            ? Colors.white.withOpacity(0.08)
            : Colors.blue.withOpacity(0.1),
      ),
      child: Column(
        children: [
          Text(
            "${day.maxTempC.toStringAsFixed(1)}°C",
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Mínima ${day.minTempC.toStringAsFixed(1)}°C",
            style: TextStyle(
              fontSize: 18,
              color: isDark ? Colors.grey[300] : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Linha de informação (ícone + texto + valor)
  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    required bool isDark,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon,
                color: isDark ? Colors.white70 : Colors.blueGrey, size: 26),
            const SizedBox(width: 10),
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                color: isDark ? Colors.grey[300] : Colors.black87,
              ),
            ),
          ],
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
      ],
    );
  }

  // 🔹 Formata data (2025-10-21 → 21/10/2025)
  String _formatDate(String date) {
    try {
      final parsed = DateTime.parse(date);
      return "${parsed.day.toString().padLeft(2, '0')}/"
          "${parsed.month.toString().padLeft(2, '0')}/"
          "${parsed.year}";
    } catch (_) {
      return date;
    }
  }
}
