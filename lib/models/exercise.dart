class Exercise {
  final String id;
  final String name;
  final String primaryMuscleId;
  final List<String> secondaryMuscleIds;

  const Exercise({
    required this.id,
    required this.name,
    required this.primaryMuscleId,
    this.secondaryMuscleIds = const [],
  });
}
