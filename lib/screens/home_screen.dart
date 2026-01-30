import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/muscles.dart';
import '../services/recovery_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    return Scaffold(
      appBar: AppBar(title: const Text('LockedIn')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Muscle Recovery (placeholder list)',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          ...defaultMuscles.map((m) {
            final ratio = RecoveryService.recoveryRatio(m, now);
            final c = RecoveryService.colorForRatio(ratio);

            return Card(
              child: ListTile(
                leading: CircleAvatar(backgroundColor: c),
                title: Text(m.name),
                subtitle: Text(RecoveryService.timeRemainingText(m, now)),
                onTap: () => context.push('/muscle/${m.id}'),
              ),
            );
          }),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/log'),
        icon: const Icon(Icons.add),
        label: const Text('Log Workout'),
      ),
    );
  }
}
