import 'package:tanzania_locations/models/region.dart';
import 'package:tanzania_locations/models/district.dart';
import 'package:tanzania_locations/models/ward.dart';

class TanzaniaData {
  static List<Region> get allRegions => _regions;

  static final List<Region> _regions = [
    Region(name: 'Arusha', capital: 'Arusha', districts: [
      District(name: 'Arusha City', wards: []),
      District(name: 'Arusha Rural', wards: []),
      District(name: 'Karatu', wards: []),
      District(name: 'Longido', wards: []),
      District(name: 'Meru', wards: []),
      District(name: 'Monduli', wards: []),
      District(name: 'Ngorongoro', wards: []),
    ]),
    Region(name: 'Dar es Salaam', capital: 'Dar es Salaam', districts: [
      District(name: 'Ilala', wards: []),
      District(name: 'Kigamboni', wards: []),
      District(name: 'Kinondoni', wards: []),
      District(name: 'Temeke', wards: []),
      District(name: 'Ubungo', wards: []),
    ]),
    Region(name: 'Dodoma', capital: 'Dodoma', districts: [
      District(name: 'Bahi', wards: []),
      District(name: 'Chamwino', wards: []),
      District(name: 'Chemba', wards: []),
      District(name: 'Dodoma City', wards: []),
      District(name: 'Kondoa', wards: []),
      District(name: 'Kongwa', wards: []),
      District(name: 'Mpwapwa', wards: []),
    ]),
    Region(name: 'Geita', capital: 'Geita', districts: [
      District(name: 'Bukombe', wards: []),
      District(name: 'Chato', wards: []),
      District(name: 'Geita', wards: []),
      District(name: 'Mbogwe', wards: []),
      District(name: 'Nyang\'hwale', wards: []),
    ]),
    Region(name: 'Iringa', capital: 'Iringa', districts: [
      District(name: 'Iringa City', wards: []),
      District(name: 'Iringa Rural', wards: []),
      District(name: 'Kilolo', wards: []),
      District(name: 'Mufindi', wards: []),
    ]),
    Region(name: 'Kagera', capital: 'Bukoba', districts: [
      District(name: 'Biharamulo', wards: []),
      District(name: 'Bukoba Rural', wards: []),
      District(name: 'Bukoba City', wards: []),
      District(name: 'Karagwe', wards: []),
      District(name: 'Kyerwa', wards: []),
      District(name: 'Missenyi', wards: []),
      District(name: 'Muleba', wards: []),
      District(name: 'Ngara', wards: []),
    ]),
    Region(name: 'Katavi', capital: 'Mpanda', districts: [
      District(name: 'Mlele', wards: []),
      District(name: 'Mpanda', wards: []),
      District(name: 'Mpimbwe', wards: []),
      District(name: 'Nsimbo', wards: []),
    ]),
    Region(name: 'Kigoma', capital: 'Kigoma', districts: [
      District(name: 'Buhigwe', wards: []),
      District(name: 'Kakonko', wards: []),
      District(name: 'Kasulu', wards: []),
      District(name: 'Kigoma City', wards: []),
      District(name: 'Kibondo', wards: []),
      District(name: 'Uvinza', wards: []),
    ]),
    Region(name: 'Kilimanjaro', capital: 'Moshi', districts: [
      District(name: 'Hai', wards: []),
      District(name: 'Moshi City', wards: []),
      District(name: 'Moshi Rural', wards: []),
      District(name: 'Mwanga', wards: []),
      District(name: 'Rombo', wards: []),
      District(name: 'Same', wards: []),
      District(name: 'Siha', wards: []),
    ]),
    Region(name: 'Lindi', capital: 'Lindi', districts: [
      District(name: 'Kilwa', wards: []),
      District(name: 'Lindi City', wards: []),
      District(name: 'Liwale', wards: []),
      District(name: 'Nachingwea', wards: []),
      District(name: 'Ruangwa', wards: []),
    ]),
    Region(name: 'Manyara', capital: 'Babati', districts: [
      District(name: 'Babati City', wards: []),
      District(name: 'Hanang', wards: []),
      District(name: 'Kiteto', wards: []),
      District(name: 'Mbulu', wards: []),
      District(name: 'Simanjiro', wards: []),
    ]),
    Region(name: 'Mara', capital: 'Musoma', districts: [
      District(name: 'Bunda', wards: []),
      District(name: 'Butiama', wards: []),
      District(name: 'Musoma City', wards: []),
      District(name: 'Musoma Rural', wards: []),
      District(name: 'Rorya', wards: []),
      District(name: 'Tarime', wards: []),
    ]),
    Region(name: 'Mbeya', capital: 'Mbeya', districts: [
      District(name: 'Busokelo', wards: []),
      District(name: 'Chunya', wards: []),
      District(name: 'Kyela', wards: []),
      District(name: 'Mbarali', wards: []),
      District(name: 'Mbeya City', wards: []),
      District(name: 'Rungwe', wards: []),
    ]),
    Region(name: 'Morogoro', capital: 'Morogoro', districts: [
      District(name: 'Gairo', wards: []),
      District(name: 'Kilombero', wards: []),
      District(name: 'Kilosa', wards: []),
      District(name: 'Morogoro City', wards: []),
      District(name: 'Mvomero', wards: []),
      District(name: 'Ulanga', wards: []),
    ]),
    Region(name: 'Mtwara', capital: 'Mtwara', districts: [
      District(name: 'Masasi', wards: []),
      District(name: 'Mtwara City', wards: []),
      District(name: 'Nanyamba', wards: []),
      District(name: 'Nanyumbu', wards: []),
      District(name: 'Tandahimba', wards: []),
    ]),
    Region(name: 'Mwanza', capital: 'Mwanza', districts: [
      District(name: 'Ilemela', wards: []),
      District(name: 'Kwimba', wards: []),
      District(name: 'Magu', wards: []),
      District(name: 'Misungwi', wards: []),
      District(name: 'Nyamagana', wards: []),
      District(name: 'Sengerema', wards: []),
      District(name: 'Ukerewe', wards: []),
    ]),
    Region(name: 'Njombe', capital: 'Njombe', districts: [
      District(name: 'Ludewa', wards: []),
      District(name: 'Makambako', wards: []),
      District(name: 'Makete', wards: []),
      District(name: 'Njombe City', wards: []),
      District(name: 'Njombe Rural', wards: []),
      District(name: 'Wanging\'ombe', wards: []),
    ]),
    Region(name: 'Pemba North', capital: 'Wete', districts: [
      District(name: 'Micheweni', wards: []),
      District(name: 'Wete', wards: []),
    ]),
    Region(name: 'Pemba South', capital: 'Mkoani', districts: [
      District(name: 'Chake Chake', wards: []),
      District(name: 'Mkoani', wards: []),
    ]),
    Region(name: 'Pwani', capital: 'Kibaha', districts: [
      District(name: 'Bagamoyo', wards: []),
      District(name: 'Chalinze', wards: []),
      District(name: 'Kibaha', wards: []),
      District(name: 'Kisarawe', wards: []),
      District(name: 'Mkuranga', wards: []),
      District(name: 'Rufiji', wards: []),
    ]),
    Region(name: 'Rukwa', capital: 'Sumbawanga', districts: [
      District(name: 'Kalambo', wards: []),
      District(name: 'Nkasi', wards: []),
      District(name: 'Sumbawanga City', wards: []),
      District(name: 'Sumbawanga Rural', wards: []),
    ]),
    Region(name: 'Ruvuma', capital: 'Songea', districts: [
      District(name: 'Mbinga', wards: []),
      District(name: 'Namtumbo', wards: []),
      District(name: 'Nyasa', wards: []),
      District(name: 'Songea City', wards: []),
      District(name: 'Tunduru', wards: []),
    ]),
    Region(name: 'Shinyanga', capital: 'Shinyanga', districts: [
      District(name: 'Kahama', wards: []),
      District(name: 'Kishapu', wards: []),
      District(name: 'Shinyanga City', wards: []),
      District(name: 'Shinyanga Rural', wards: []),
    ]),
    Region(name: 'Simiyu', capital: 'Bariadi', districts: [
      District(name: 'Bariadi', wards: []),
      District(name: 'Busega', wards: []),
      District(name: 'Itilima', wards: []),
      District(name: 'Maswa', wards: []),
      District(name: 'Meatu', wards: []),
    ]),
    Region(name: 'Singida', capital: 'Singida', districts: [
      District(name: 'Ikungi', wards: []),
      District(name: 'Iramba', wards: []),
      District(name: 'Manyoni', wards: []),
      District(name: 'Mkalama', wards: []),
      District(name: 'Singida City', wards: []),
      District(name: 'Singida Rural', wards: []),
    ]),
    Region(name: 'Songwe', capital: 'Vwawa', districts: [
      District(name: 'Ileje', wards: []),
      District(name: 'Mbozi', wards: []),
      District(name: 'Momba', wards: []),
      District(name: 'Tunduma', wards: []),
    ]),
    Region(name: 'Tabora', capital: 'Tabora', districts: [
      District(name: 'Igunga', wards: []),
      District(name: 'Kaliua', wards: []),
      District(name: 'Nzega', wards: []),
      District(name: 'Sikonge', wards: []),
      District(name: 'Tabora City', wards: []),
      District(name: 'Urambo', wards: []),
      District(name: 'Uyui', wards: []),
    ]),
    Region(name: 'Tanga', capital: 'Tanga', districts: [
      District(name: 'Handeni', wards: []),
      District(name: 'Kilindi', wards: []),
      District(name: 'Korogwe City', wards: []),
      District(name: 'Korogwe Rural', wards: []),
      District(name: 'Lushoto', wards: []),
      District(name: 'Muheza', wards: []),
      District(name: 'Mkinga', wards: []),
      District(name: 'Pangani', wards: []),
      District(name: 'Tanga City', wards: []),
    ]),
    Region(name: 'Zanzibar North', capital: 'Mkokotoni', districts: [
      District(name: 'Kaskazini A', wards: []),
      District(name: 'Kaskazini B', wards: []),
    ]),
    Region(name: 'Zanzibar South', capital: 'Koani', districts: [
      District(name: 'Kati', wards: []),
      District(name: 'Kusini', wards: []),
    ]),
    Region(name: 'Zanzibar West', capital: 'Zanzibar City', districts: [
      District(name: 'Mjini', wards: []),
      District(name: 'Magharibi A', wards: []),
      District(name: 'Magharibi B', wards: []),
    ]),
  ];

  static List<String> get regionNames => _regions.map((r) => r.name).toList();

  static int get regionCount => _regions.length;

  static Region? findRegion(String name) {
    try {
      return _regions.firstWhere(
        (r) => r.name.toLowerCase() == name.toLowerCase(),
      );
    } catch (_) {
      return null;
    }
  }

  static List<Region> searchRegions(String query) {
    final q = query.toLowerCase();
    return _regions.where((r) => r.name.toLowerCase().contains(q)).toList();
  }

  static void loadWards(String regionName, String districtName, List<Ward> wards) {
    final region = findRegion(regionName);
    if (region == null) return;
    for (final district in region.districts) {
      if (district.name.toLowerCase() == districtName.toLowerCase()) {
        district.wards.clear();
        district.wards.addAll(wards);
        return;
      }
    }
  }
}
