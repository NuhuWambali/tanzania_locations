import 'package:tanzania_locations/tanzania_locations.dart';

void main() {
  final service = LocationService();

  print('=== Tanzania Locations ===');
  print('Total regions: ${service.regionCount}\n');

  for (final region in service.allRegions) {
    print('Region: ${region.name} (${region.capital})');
    print('  Districts: ${region.districtCount}');

    for (final district in region.districts.take(5)) {
      print('    - ${district.name}: ${district.wardCount} wards');
    }
    if (region.districts.length > 5) {
      print('    ... and ${region.districts.length - 5} more districts');
    }
    print('');
  }

  // Search example
  final query = 'arusha';
  final found = service.searchRegions(query);
  print('=== Search results for "$query" ===');
  for (final region in found) {
    print('Found: ${region.name}');
    final districts = service.getDistrictNames(region.name);
    print('  Districts: ${districts.take(3).join(', ')}...');
  }

  // Full hierarchy
  final hierarchy = service.getHierarchy();
  print('\n=== Full Hierarchy ===');
  for (final entry in hierarchy.entries) {
    print('${entry.key}: ${entry.value.join(', ')}');
  }
}
