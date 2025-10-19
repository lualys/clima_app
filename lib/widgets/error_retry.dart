import 'package:flutter/material.dart';

class ErrorRetry extends StatelessWidget {
  final VoidCallback onRetry;
  final String? message;
  const ErrorRetry({super.key, required this.onRetry, this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, color: Colors.red.shade400, size: 60),
          const SizedBox(height: 12),
          Text(
            message ?? 'Erro ao carregar dados',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text('Tentar novamente'),
          )
        ],
      ),
    );
  }
}
