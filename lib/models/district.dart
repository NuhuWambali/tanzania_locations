import 'package:tanzania_locations/models/ward.dart';

class District {
  final String name;
  final String? council;
  final String? type;
  final List<Ward> wards;

  const District({
    required this.name,
    this.council,
    this.type,
    required this.wards,
  });

  int get wardCount => wards.length;

  Ward? findWard(String name) {
    try {
      return wards.firstWhere(
        (w) => w.name.toLowerCase() == name.toLowerCase(),
      );
    } catch (_) {
      return null;
    }
  }

  List<Ward> searchWards(String query) {
    final q = query.toLowerCase();
    return wards.where((w) => w.name.toLowerCase().contains(q)).toList();
  }

  Map<String, dynamic> toMap() => {
    'name': name,
    if (council != null) 'council': council,
    if (type != null) 'type': type,
    'wards': wards.map((w) => w.toMap()).toList(),
  };

  factory District.fromMap(Map<String, dynamic> map) => District(
    name: map['name'] as String,
    council: map['council'] as String?,
    type: map['type'] as String?,
    wards: (map['wards'] as List)
        .map((w) => Ward.fromMap(w as Map<String, dynamic>))
        .toList(),
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is District && name == other.name;

  @override
  int get hashCode => name.hashCode;

  @override
  String toString() => 'District($name${type != null ? ', $type' : ''}, ${wards.length} wards)';
}
