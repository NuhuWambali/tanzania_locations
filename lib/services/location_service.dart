import 'package:tanzania_locations/models/region.dart';
import 'package:tanzania_locations/models/district.dart';
import 'package:tanzania_locations/models/ward.dart';
import 'package:tanzania_locations/data/regions_data.dart';

class LocationService {
  final List<Region> _regions;

  LocationService() : _regions = TanzaniaData.allRegions;

  List<Region> get allRegions => List.unmodifiable(_regions);
  List<String> get regionNames => _regions.map((r) => r.name).toList();
  int get regionCount => _regions.length;

  Region? findRegion(String name) {
    try {
      return _regions.firstWhere(
        (r) => r.name.toLowerCase() == name.toLowerCase(),
      );
    } catch (_) {
      return null;
    }
  }

  List<Region> searchRegions(String query) {
    final q = query.toLowerCase();
    return _regions.where((r) => r.name.toLowerCase().contains(q)).toList();
  }

  List<District> getDistricts(String regionName) {
    final region = findRegion(regionName);
    return region?.districts ?? [];
  }

  List<String> getDistrictNames(String regionName) {
    return getDistricts(regionName).map((d) => d.name).toList();
  }

  District? findDistrict(String regionName, String districtName) {
    final region = findRegion(regionName);
    return region?.findDistrict(districtName);
  }

  List<District> searchDistricts(String query) {
    final q = query.toLowerCase();
    final results = <District>[];
    for (final region in _regions) {
      for (final district in region.districts) {
        if (district.name.toLowerCase().contains(q)) {
          results.add(district);
        }
      }
    }
    return results;
  }

  List<Ward> getWards(String regionName, String districtName) {
    final district = findDistrict(regionName, districtName);
    return district?.wards ?? [];
  }

  List<String> getWardNames(String regionName, String districtName) {
    return getWards(regionName, districtName).map((w) => w.name).toList();
  }

  Ward? findWard(String regionName, String districtName, String wardName) {
    final district = findDistrict(regionName, districtName);
    return district?.findWard(wardName);
  }

  List<Ward> searchWards(String query) {
    final q = query.toLowerCase();
    final results = <Ward>[];
    for (final region in _regions) {
      for (final district in region.districts) {
        for (final ward in district.wards) {
          if (ward.name.toLowerCase().contains(q)) {
            results.add(ward);
          }
        }
      }
    }
    return results;
  }

  List<({Region region, District district})> findLocationChain(String wardName) {
    final q = wardName.toLowerCase();
    final results = <({Region region, District district})>[];
    for (final region in _regions) {
      for (final district in region.districts) {
        for (final ward in district.wards) {
          if (ward.name.toLowerCase() == q) {
            results.add((region: region, district: district));
          }
        }
      }
    }
    return results;
  }

  List<String> autoCompleteRegion(String query) {
    final q = query.toLowerCase();
    return _regions
        .where((r) => r.name.toLowerCase().contains(q))
        .map((r) => r.name)
        .toList();
  }

  List<String> autoCompleteDistrict(String query) {
    return searchDistricts(query).map((d) => d.name).toList();
  }

  List<String> autoCompleteWard(String query) {
    return searchWards(query).map((w) => w.name).toList();
  }

  Map<String, List<String>> getHierarchy() {
    final hierarchy = <String, List<String>>{};
    for (final region in _regions) {
      hierarchy[region.name] = region.districts.map((d) => d.name).toList();
    }
    return hierarchy;
  }
}
