import '../models/exercise.dart';

final defaultExercises = <Exercise>[
  const Exercise(
    id: 'bench_press',
    name: 'Bench Press',
    primaryMuscleId: 'chest',
    secondaryMuscleIds: ['triceps', 'shoulders'],
  ),
  const Exercise(
    id: 'incline_db_press',
    name: 'Incline Dumbbell Press',
    primaryMuscleId: 'chest',
    secondaryMuscleIds: ['shoulders', 'triceps'],
  ),
  const Exercise(
    id: 'pushups',
    name: 'Push-Ups',
    primaryMuscleId: 'chest',
    secondaryMuscleIds: ['triceps', 'shoulders'],
  ),
  const Exercise(
    id: 'pullups',
    name: 'Pull-Ups',
    primaryMuscleId: 'lats',
    secondaryMuscleIds: ['biceps'],
  ),
  const Exercise(
    id: 'barbell_row',
    name: 'Barbell Row',
    primaryMuscleId: 'lats',
    secondaryMuscleIds: ['biceps'],
  ),
  const Exercise(
    id: 'lat_pulldown',
    name: 'Lat Pulldown',
    primaryMuscleId: 'lats',
    secondaryMuscleIds: ['biceps'],
  ),
  const Exercise(
    id: 'ohp',
    name: 'Overhead Press',
    primaryMuscleId: 'shoulders',
    secondaryMuscleIds: ['triceps'],
  ),
  const Exercise(
    id: 'lateral_raise',
    name: 'Lateral Raise',
    primaryMuscleId: 'shoulders',
  ),
  const Exercise(id: 'db_curl', name: 'Dumbbell Curl', primaryMuscleId: 'biceps'),
  const Exercise(id: 'hammer_curl', name: 'Hammer Curl', primaryMuscleId: 'biceps'),
  const Exercise(id: 'tricep_pushdown', name: 'Tricep Pushdown', primaryMuscleId: 'triceps'),
  const Exercise(id: 'skullcrushers', name: 'Skull Crushers', primaryMuscleId: 'triceps'),
  const Exercise(
    id: 'squat',
    name: 'Squat',
    primaryMuscleId: 'quads',
    secondaryMuscleIds: ['hamstrings'],
  ),
  const Exercise(
    id: 'rdl',
    name: 'Romanian Deadlift',
    primaryMuscleId: 'hamstrings',
    secondaryMuscleIds: ['glutes'],
  ),
  const Exercise(
    id: 'lunges',
    name: 'Lunges',
    primaryMuscleId: 'quads',
    secondaryMuscleIds: ['hamstrings'],
  ),
];
