import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/chant_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String _formatTime(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '${m}m ${s.toString().padLeft(2, '0')}s';
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChantProvider>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('❁ RadhaJap'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Reminder card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Next reminder in',
                            style: theme.textTheme.bodySmall),
                        Text(
                          _formatTime(provider.secondsToNext),
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          '${provider.missedToday}',
                          style: theme.textTheme.headlineMedium?.copyWith(
                            color: theme.colorScheme.error,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text('missed today',
                            style: theme.textTheme.bodySmall),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Chant counter ring
            GestureDetector(
              onTap: provider.recordChant,
              child: Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: theme.colorScheme.primary,
                    width: 5,
                  ),
                  color: theme.colorScheme.surfaceVariant,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${provider.chantCountToday}',
                      style: theme.textTheme.displayMedium?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    Text('chants', style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text('Tap the ring to count a chant',
                style: theme.textTheme.bodySmall),

            const SizedBox(height: 24),

            // Interval control
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    const Expanded(
                        child: Text('Reminder interval')),
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline),
                      onPressed: provider.intervalMinutes > 1
                          ? () => provider
                              .setInterval(provider.intervalMinutes - 1)
                          : null,
                    ),
                    Text(
                      '${provider.intervalMinutes} min',
                      style: theme.textTheme.titleMedium,
                    ),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline),
                      onPressed: provider.intervalMinutes < 60
                          ? () => provider
                              .setInterval(provider.intervalMinutes + 1)
                          : null,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}