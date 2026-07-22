import 'package:test/test.dart';
import 'package:tanzania_locations/tanzania_locations.dart';

void main() {
  late LocationService service;

  setUp(() {
    service = LocationService();
  });

  group('LocationService', () {
    test('has all 31 regions', () {
      expect(service.regionCount, 31);
    });

    test('finds region by exact name', () {
      final region = service.findRegion('Arusha');
      expect(region, isNotNull);
      expect(region!.name, 'Arusha');
      expect(region.capital, 'Arusha');
    });

    test('region search is case insensitive', () {
      final region = service.findRegion('dar es salaam');
      expect(region, isNotNull);
      expect(region!.name, 'Dar es Salaam');
    });

    test('returns all region names', () {
      final names = service.regionNames;
      expect(names.length, 31);
      expect(names, contains('Arusha'));
      expect(names, contains('Dar es Salaam'));
      expect(names, contains('Dodoma'));
    });

    test('getDistricts returns districts for a region', () {
      final districts = service.getDistricts('Arusha');
      expect(districts, isNotEmpty);
      expect(districts.any((d) => d.name == 'Arusha City'), true);
    });

    test('getWards returns empty list by default', () {
      final wards = service.getWards('Arusha', 'Arusha City');
      expect(wards, isEmpty);
    });

    test('searchRegions finds matching regions', () {
      final results = service.searchRegions('a');
      expect(results, isNotEmpty);
      expect(results, everyElement((Region r) => r.name.toLowerCase().contains('a')));
    });

    test('searchDistricts finds across all regions', () {
      final results = service.searchDistricts('City');
      expect(results, isNotEmpty);
    });

    test('getHierarchy returns all regions and districts', () {
      final hierarchy = service.getHierarchy();
      expect(hierarchy.length, 31);
      expect(hierarchy.keys, contains('Arusha'));
      expect(hierarchy['Arusha'], contains('Arusha City'));
    });

    test('autoCompleteRegion works', () {
      final results = service.autoCompleteRegion('dar');
      expect(results, contains('Dar es Salaam'));
    });

    test('unknown region returns null', () {
      expect(service.findRegion('Unknown'), isNull);
    });

    test('unknown district returns empty list', () {
      expect(service.getDistricts('Unknown'), isEmpty);
    });
  });
}
