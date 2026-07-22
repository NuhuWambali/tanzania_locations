# Tanzania Locations

[![Pub Version](https://img.shields.io/pub/v/tanzania_locations)](https://pub.dev/packages/tanzania_locations)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

A comprehensive Dart package for Tanzania administrative locations. Provides structured data for all **31 regions**, **districts**, and **wards** across Tanzania mainland and Zanzibar.

## Features

- All 31 regions of Tanzania
- All districts for each region
- Ward data support (extensible)
- Case-insensitive search
- Auto-complete suggestions
- Full location hierarchy navigation
- 100% Dart, no native dependencies
- Null-safe, Dart 3.0+

## Quick Start

```dart
import 'package:tanzania_locations/tanzania_locations.dart';

void main() {
  final service = LocationService();

  // List all regions
  print('Tanzania has ${service.regionCount} regions');
  for (final region in service.allRegions) {
    print('${region.name} (${region.capital}) - ${region.districtCount} districts');
  }

  // Find specific region
  final region = service.findRegion('Arusha');
  print('Found: ${region?.name}');

  // Get districts
  final districts = service.getDistrictNames('Dar es Salaam');
  print('Districts: ${districts.join(', ')}');

  // Search
  final results = service.searchRegions('zanzibar');
  print('Search results: ${results.map((r) => r.name).join(', ')}');

  // Auto-complete
  final suggestions = service.autoCompleteRegion('kili');
  print('Suggestions: $suggestions');
}
```

## API

### LocationService

| Method | Returns | Description |
|--------|---------|-------------|
| `allRegions` | `List<Region>` | All 31 regions |
| `regionCount` | `int` | Total regions |
| `findRegion(name)` | `Region?` | Find region by name |
| `searchRegions(query)` | `List<Region>` | Search regions |
| `getDistricts(region)` | `List<District>` | Get districts for region |
| `getDistrictNames(region)` | `List<String>` | Get district names |
| `findDistrict(region, district)` | `District?` | Find district |
| `searchDistricts(query)` | `List<District>` | Search all districts |
| `getWards(region, district)` | `List<Ward>` | Get wards |
| `searchWards(query)` | `List<Ward>` | Search all wards |
| `autoCompleteRegion(query)` | `List<String>` | Region suggestions |
| `autoCompleteDistrict(query)` | `List<String>` | District suggestions |
| `getHierarchy()` | `Map<String, List<String>>` | Full hierarchy |

### Models

**Region**: `name`, `capital`, `districts`, `districtCount`
**District**: `name`, `wards`, `wardCount`
**Ward**: `name`

## Data

The package includes all 31 regions and their districts. Ward data can be loaded dynamically using `TanzaniaData.loadWards()` for cases where complete ward lists are needed.

## Requirements

- Dart SDK: `>=3.0.0 <4.0.0`

## License

MIT
