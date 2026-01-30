import 'package:flutter/material.dart';

import '../data/exercises.dart';
import '../data/muscles.dart';
import '../services/recovery_service.dart';

class MuscleDetailScreen extends StatelessWidget {
  final String muscleId;
  const MuscleDetailScreen({super.key, required this.muscleId});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final muscle = defaultMuscles.firstWhere((m) => m.id == muscleId);

    final ratio = RecoveryService.recoveryRatio(muscle, now);
    final color = RecoveryService.colorForRatio(ratio);

    final exercises =
        defaultExercises.where((e) => e.primaryMuscleId == muscleId).toList();

    return Scaffold(
      appBar: AppBar(title: Text(muscle.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(backgroundColor: color),
                const SizedBox(width: 12),
                Text(RecoveryService.timeRemainingText(muscle, now)),
              ],
            ),
            const SizedBox(height: 18),
            const Text(
              'Recommended Exercises',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: exercises.length,
                itemBuilder: (context, i) {
                  final e = exercises[i];
                  return Card(
                    child: ListTile(
                      title: Text(e.name),
                      subtitle: const Text('Max: --   Avg: -- (added next)'),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
