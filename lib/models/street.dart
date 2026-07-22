class Street {
  final String name;
  final String? type;
  final String? postcode;

  const Street({
    required this.name,
    this.type,
    this.postcode,
  });

  Map<String, dynamic> toMap() => {
    'name': name,
    if (type != null) 'type': type,
    if (postcode != null) 'postcode': postcode,
  };

  factory Street.fromMap(Map<String, dynamic> map) => Street(
    name: map['name'] as String,
    type: map['type'] as String?,
    postcode: map['postcode'] as String?,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Street && name == other.name;

  @override
  int get hashCode => name.hashCode;

  @override
  String toString() => 'Street($name)';
}
