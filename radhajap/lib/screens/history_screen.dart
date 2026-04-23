import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../provider/chant_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sessions = context.watch<ChantProvider>().sessions.reversed.toList();

    return Scaffold(
      appBar: AppBar(title: const Text('History'), centerTitle: true),
      body: sessions.isEmpty
          ? const Center(child: Text('No history yet. Start chanting! 🙏'))
          : ListView.builder(
              itemCount: sessions.length,
              itemBuilder: (context, index) {
                final s = sessions[index];
                return ListTile(
                  leading: CircleAvatar(
                    child: Text('${s.chantCount}'),
                  ),
                  title: Text(DateFormat('EEEE, MMM d').format(s.date)),
                  subtitle: Text('${s.missedReminders} reminders missed'),
                  trailing: Text(
                    '${s.chantCount} chants',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                );
              },
            ),
    );
  }
}