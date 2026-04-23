import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/chant_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChantProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings'), centerTitle: true),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Reminder interval'),
            subtitle: Text('Currently ${provider.intervalMinutes} minutes'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: provider.intervalMinutes > 1
                      ? () => provider.setInterval(provider.intervalMinutes - 1)
                      : null,
                ),
                Text('${provider.intervalMinutes}'),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: provider.intervalMinutes < 120
                      ? () => provider.setInterval(provider.intervalMinutes + 1)
                      : null,
                ),
              ],
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About RadhaJap'),
            subtitle: const Text('Radha Naam Smaran — v1.0.0'),
          ),
        ],
      ),
    );
  }
}