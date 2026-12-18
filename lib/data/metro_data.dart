import 'package:flutter/material.dart';

import '../models/metro_models.dart';
import 'station_coordinates.dart';

export 'station_gates.dart';

/// Delhi Metro network data.
///
/// Station sequences follow DMRC line maps. Station coordinates and track
/// distances come from OpenStreetMap (see station_coordinates.dart and
/// segment_distances.dart). Running times and timings are averages, so
/// journey times are estimates – always confirm with DMRC before travel.
class MetroData {
  MetroData._();

  static const Color red = Color(0xFFE53935);
  static const Color yellow = Color(0xFFFFC107);
  static const Color blue = Color(0xFF1E63D6);
  static const Color green = Color(0xFF2E9E4F);
  static const Color violet = Color(0xFF8E44AD);
  static const Color pink = Color(0xFFF06292);
  static const Color magenta = Color(0xFFC2185B);
  static const Color grey = Color(0xFF8A8F98);
  static const Color orange = Color(0xFFF57C00);

  static const List<MetroLine> lines = [
    MetroLine(
      id: 'red',
      name: 'Red Line',
      color: red,
      stations: [
        'Rithala',
        'Rohini West',
        'Rohini East',
        'Pitampura',
        'Kohat Enclave',
        'Netaji Subhash Place',
        'Keshav Puram',
        'Kanhaiya Nagar',
        'Inderlok',
        'Shastri Nagar',
        'Pratap Nagar',
        'Pulbangash',
        'Tis Hazari',
        'Kashmere Gate',
        'Shastri Park',
        'Seelampur',
        'Welcome',
        'Shahdara',
        'Mansarovar Park',
        'Jhilmil',
        'Dilshad Garden',
        'Shaheed Nagar',
        'Raj Bagh',
        'Major Mohit Sharma Rajendra Nagar',
        'Shyam Park',
        'Mohan Nagar',
        'Arthala',
        'Hindon River',
        'Shaheed Sthal (New Bus Adda)',
      ],
    ),
    MetroLine(
      id: 'yellow',
      name: 'Yellow Line',
      color: yellow,
      firstTrain: '05:15',
      lastTrain: '23:30',
      stations: [
        'Samaypur Badli',
        'Rohini Sector 18-19',
        'Haiderpur Badli Mor',
        'Jahangirpuri',
        'Adarsh Nagar',
        'Azadpur',
        'Model Town',
        'GTB Nagar',
        'Vishwavidyalaya',
        'Vidhan Sabha',
        'Civil Lines',
        'Kashmere Gate',
        'Chandni Chowk',
        'Chawri Bazar',
        'New Delhi',
        'Rajiv Chowk',
        'Patel Chowk',
        'Central Secretariat',
        'Udyog Bhawan',
        'Lok Kalyan Marg',
        'Jor Bagh',
        'Dilli Haat - INA',
        'AIIMS',
        'Green Park',
        'Hauz Khas',
        'Malviya Nagar',
        'Saket',
        'Qutab Minar',
        'Chhattarpur',
        'Sultanpur',
        'Ghitorni',
        'Arjan Garh',
        'Guru Dronacharya',
        'Sikanderpur',
        'MG Road',
        'IFFCO Chowk',
        'Millennium City Centre Gurugram',
      ],
    ),
    MetroLine(
      id: 'blue',
      name: 'Blue Line',
      color: blue,
      stations: [
        'Dwarka Sector 21',
        'Dwarka Sector 8',
        'Dwarka Sector 9',
        'Dwarka Sector 10',
        'Dwarka Sector 11',
        'Dwarka Sector 12',
        'Dwarka Sector 13',
        'Dwarka Sector 14',
        'Dwarka',
        'Dwarka Mor',
        'Nawada',
        'Uttam Nagar West',
        'Uttam Nagar East',
        'Janakpuri West',
        'Janakpuri East',
        'Tilak Nagar',
        'Subhash Nagar',
        'Tagore Garden',
        'Rajouri Garden',
        'Ramesh Nagar',
        'Moti Nagar',
        'Kirti Nagar',
        'Shadipur',
        'Patel Nagar',
        'Rajendra Place',
        'Karol Bagh',
        'Jhandewalan',
        'RK Ashram Marg',
        'Rajiv Chowk',
        'Barakhamba Road',
        'Mandi House',
        'Supreme Court',
        'Indraprastha',
        'Yamuna Bank',
        'Akshardham',
        'Mayur Vihar-I',
        'Mayur Vihar Extension',
        'New Ashok Nagar',
        'Noida Sector 15',
        'Noida Sector 16',
        'Noida Sector 18',
        'Botanical Garden',
        'Golf Course',
        'Noida City Centre',
        'Noida Sector 34',
        'Noida Sector 52',
        'Noida Sector 61',
        'Noida Sector 59',
        'Noida Sector 62',
        'Noida Electronic City',
      ],
    ),
    MetroLine(
      id: 'blue_branch',
      name: 'Blue Line',
      color: blue,
      stations: [
        'Yamuna Bank',
        'Laxmi Nagar',
        'Nirman Vihar',
        'Preet Vihar',
        'Karkarduma',
        'Anand Vihar ISBT',
        'Kaushambi',
        'Vaishali',
      ],
    ),
    MetroLine(
      id: 'green',
      name: 'Green Line',
      color: green,
      stations: [
        'Inderlok',
        'Ashok Park Main',
        'Punjabi Bagh',
        'Shivaji Park',
        'Madipur',
        'Paschim Vihar East',
        'Paschim Vihar West',
        'Peeragarhi',
        'Udyog Nagar',
        'Maharaja Surajmal Stadium',
        'Nangloi',
        'Nangloi Railway Station',
        'Rajdhani Park',
        'Mundka',
        'Mundka Industrial Area',
        'Ghevra',
        'Tikri Kalan',
        'Tikri Border',
        'Pandit Shree Ram Sharma',
        'Bahadurgarh City',
        'Brigadier Hoshiyar Singh',
      ],
    ),
    MetroLine(
      id: 'green_branch',
      name: 'Green Line',
      color: green,
      stations: ['Kirti Nagar', 'Satguru Ram Singh Marg', 'Ashok Park Main'],
    ),
    MetroLine(
      id: 'violet',
      name: 'Violet Line',
      color: violet,
      stations: [
        'Kashmere Gate',
        'Lal Qila',
        'Jama Masjid',
        'Delhi Gate',
        'ITO',
        'Mandi House',
        'Janpath',
        'Central Secretariat',
        'Khan Market',
        'JLN Stadium',
        'Jangpura',
        'Lajpat Nagar',
        'Moolchand',
        'Kailash Colony',
        'Nehru Place',
        'Kalkaji Mandir',
        'Govind Puri',
        'Harkesh Nagar Okhla',
        'Jasola Apollo',
        'Sarita Vihar',
        'Mohan Estate',
        'Tughlakabad Station',
        'Badarpur Border',
        'Sarai',
        'NHPC Chowk',
        'Mewala Maharajpur',
        'Sector 28 Faridabad',
        'Badkal Mor',
        'Old Faridabad',
        'Neelam Chowk Ajronda',
        'Bata Chowk',
        'Escorts Mujesar',
        'Sant Surdas (Sihi)',
        'Raja Nahar Singh (Ballabhgarh)',
      ],
    ),
    MetroLine(
      id: 'pink',
      name: 'Pink Line',
      color: pink,
      firstTrain: '05:45',
      stations: [
        'Majlis Park',
        'Azadpur',
        'Shalimar Bagh',
        'Netaji Subhash Place',
        'Shakurpur',
        'Punjabi Bagh West',
        'ESI Hospital',
        'Rajouri Garden',
        'Mayapuri',
        'Naraina Vihar',
        'Delhi Cantt',
        'Durgabai Deshmukh South Campus',
        'Moti Bagh',
        'Bhikaji Cama Place',
        'Sarojini Nagar',
        'Dilli Haat - INA',
        'South Extension',
        'Lajpat Nagar',
        'Vinobapuri',
        'Ashram',
        'Sarai Kale Khan - Nizamuddin',
        'Mayur Vihar-I',
        'Shree Ram Mandir Mayur Vihar',
        'Trilokpuri Sanjay Lake',
        'East Vinod Nagar - Mayur Vihar-II',
        'Mandawali - West Vinod Nagar',
        'IP Extension',
        'Anand Vihar ISBT',
        'Karkarduma',
        'Karkarduma Court',
        'Krishna Nagar',
        'East Azad Nagar',
        'Welcome',
        'Jaffrabad',
        'Maujpur - Babarpur',
        'Gokulpuri',
        'Johri Enclave',
        'Shiv Vihar',
      ],
    ),
    MetroLine(
      id: 'magenta',
      name: 'Magenta Line',
      color: magenta,
      firstTrain: '05:45',
      stations: [
        'Janakpuri West',
        'Dabri Mor - Janakpuri South',
        'Dashrath Puri',
        'Palam',
        'Sadar Bazar Cantonment',
        'Terminal 1 IGI Airport',
        'Shankar Vihar',
        'Vasant Vihar',
        'Munirka',
        'RK Puram',
        'IIT Delhi',
        'Hauz Khas',
        'Panchsheel Park',
        'Chirag Delhi',
        'Greater Kailash',
        'Nehru Enclave',
        'Kalkaji Mandir',
        'Okhla NSIC',
        'Sukhdev Vihar',
        'Jamia Millia Islamia',
        'Okhla Vihar',
        'Jasola Vihar Shaheen Bagh',
        'Kalindi Kunj',
        'Okhla Bird Sanctuary',
        'Botanical Garden',
      ],
    ),
    MetroLine(
      id: 'airport',
      name: 'Airport Express',
      color: orange,
      // Up to 120 km/h; ~21 min New Delhi to Dwarka Sector 21.
      runningSpeedKmh: 74,
      firstTrain: '04:45',
      lastTrain: '23:30',
      stations: [
        'New Delhi',
        'Shivaji Stadium',
        'Dhaula Kuan',
        'Delhi Aerocity',
        'IGI Airport (T3)',
        'Dwarka Sector 21',
        'Yashobhoomi Dwarka Sector 25',
      ],
    ),
    MetroLine(
      id: 'grey',
      name: 'Grey Line',
      color: grey,
      firstTrain: '06:00',
      stations: ['Dwarka', 'Nangli', 'Najafgarh', 'Dhansa Bus Stand'],
    ),
  ];

  /// Old station names mapped to their current names, so values saved on
  /// the device before a rename still resolve.
  static const Map<String, String> renamedStations = {
    'Mayur Vihar Pocket I': 'Shree Ram Mandir Mayur Vihar',
  };

  static final Map<String, Station> stations = _buildStations();

  static List<String> get stationNames {
    final names = stations.keys.toList()..sort();
    return names;
  }

  static MetroLine lineById(String id) => lines.firstWhere((l) => l.id == id);

  /// Lines shown in legends (branches collapsed).
  static List<MetroLine> get displayLines {
    final seen = <String>{};
    return lines.where((l) => seen.add(l.name)).toList();
  }

  static Map<String, Station> _buildStations() {
    final linesFor = <String, List<MetroLine>>{};
    for (final line in lines) {
      for (final s in line.stations) {
        linesFor.putIfAbsent(s, () => []).add(line);
      }
    }
    return {
      for (final e in linesFor.entries)
        e.key: () {
          final c = stationCoordinates[e.key];
          if (c == null) {
            throw StateError('No coordinates for station "${e.key}"');
          }
          return Station(name: e.key, lines: e.value, lat: c.$1, lng: c.$2);
        }(),
    };
  }
}

const Map<String, String> nearbyLandmarks = {
  'Dilli Haat - INA': 'Dilli Haat',
  'Rajiv Chowk': 'Connaught Place',
  'Central Secretariat': 'India Gate & Rashtrapati Bhavan',
  'Lal Qila': 'Red Fort',
  'Chandni Chowk': 'Old Delhi Railway Station',
  'Qutab Minar': 'Qutub Minar',
  'Akshardham': 'Akshardham Temple',
  'Kalkaji Mandir': 'Lotus Temple',
  'Hauz Khas': 'Hauz Khas Village',
  'New Delhi': 'New Delhi Railway Station',
  'Jama Masjid': 'Jama Masjid',
  'Khan Market': 'Khan Market & Lodhi Garden',
  'JLN Stadium': "Humayun's Tomb",
  'Kashmere Gate': 'ISBT Kashmere Gate',
  'Anand Vihar ISBT': 'Anand Vihar ISBT & Railway Terminal',
  'Sarai Kale Khan - Nizamuddin': 'Hazrat Nizamuddin Railway Station',
};
