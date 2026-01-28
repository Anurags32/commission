class Agent {
  final String id;
  final String name;
  final String level;
  final String email;

  Agent({
    required this.id,
    required this.name,
    required this.level,
    required this.email,
  });

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'level': level, 'email': email};
  }

  factory Agent.fromMap(Map<String, dynamic> map) {
    return Agent(
      id: map['id'],
      name: map['name'],
      level: map['level'],
      email: map['email'],
    );
  }

  Agent copyWith({String? id, String? name, String? level, String? email}) {
    return Agent(
      id: id ?? this.id,
      name: name ?? this.name,
      level: level ?? this.level,
      email: email ?? this.email,
    );
  }
}
