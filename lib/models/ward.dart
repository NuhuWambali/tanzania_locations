class Ward {
  final String name;
  final String? type;

  const Ward({
    required this.name,
    this.type,
  });

  Map<String, dynamic> toMap() => {
    'name': name,
    if (type != null) 'type': type,
  };

  factory Ward.fromMap(Map<String, dynamic> map) => Ward(
    name: map['name'] as String,
    type: map['type'] as String?,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Ward && name == other.name;

  @override
  int get hashCode => name.hashCode;

  @override
  String toString() => 'Ward($name)';
}
