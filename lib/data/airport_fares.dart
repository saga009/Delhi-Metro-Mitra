import 'segment_distances.dart';

/// Airport Express Line fares in ₹, keyed by [segmentKey] of the two
/// stations. This line has its own fare table instead of the distance slabs.
///
/// Only fares confirmed from a reliable source are listed. Trips between any
/// other pair show "fare not available" in the app rather than a guess.
/// Add the remaining pairs from DMRC's official fare table.
///
/// Source: Business Standard, "Delhi Metro travel gets costlier from today"
/// (25 Aug 2025), citing DMRC's revised fares.
final Map<String, int> airportExpressFares = {
  segmentKey('New Delhi', 'IGI Airport (T3)'): 64,
  // Reported as the highest fare on the line, for the extension to
  // Yashobhoomi; the end-to-end trip from New Delhi.
  segmentKey('New Delhi', 'Yashobhoomi Dwarka Sector 25'): 75,
};
