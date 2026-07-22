import 'package:tanzania_locations/models/district.dart';

class Region {
  final String name;
  final String capital;
  final List<District> districts;

  const Region({
    required this.name,
    required this.capital,
    required this.districts,
  });

  int get districtCount => districts.length;

  District? findDistrict(String name) {
    try {
      return districts.firstWhere(
        (d) => d.name.toLowerCase() == name.toLowerCase(),
      );
    } catch (_) {
      return null;
    }
  }

  List<District> searchDistricts(String query) {
    final q = query.toLowerCase();
    return districts.where((d) => d.name.toLowerCase().contains(q)).toList();
  }

  Map<String, dynamic> toMap() => {
    'name': name,
    'capital': capital,
    'districts': districts.map((d) => d.toMap()).toList(),
  };

  factory Region.fromMap(Map<String, dynamic> map) => Region(
    name: map['name'] as String,
    capital: map['capital'] as String,
    districts: (map['districts'] as List)
        .map((d) => District.fromMap(d as Map<String, dynamic>))
        .toList(),
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Region && name == other.name;

  @override
  int get hashCode => name.hashCode;

  @override
  String toString() => 'Region($name, capital: $capital, ${districts.length} districts)';
}
