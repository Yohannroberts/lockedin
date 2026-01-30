class Muscle {
  final String id;
  final String name;
  final int recoveryHours;
  final DateTime? lastWorkedAt;

  const Muscle({
    required this.id,
    required this.name,
    required this.recoveryHours,
    this.lastWorkedAt,
  });

  Muscle copyWith({DateTime? lastWorkedAt}) {
    return Muscle(
      id: id,
      name: name,
      recoveryHours: recoveryHours,
      lastWorkedAt: lastWorkedAt ?? this.lastWorkedAt,
    );
  }
}

