/// Types of water facilities available at parks, cafes, and trails.
enum WaterFacility {
  drinkingFountain,
  waterBowls,
  refillStation,
  creekAccess,
  none,
  unknown;

  String get label => switch (this) {
        WaterFacility.drinkingFountain => 'Drinking Fountain',
        WaterFacility.waterBowls => 'Water Bowls',
        WaterFacility.refillStation => 'Refill Station',
        WaterFacility.creekAccess => 'Creek Access',
        WaterFacility.none => 'No Water Facility',
        WaterFacility.unknown => 'Unknown',
      };
}

/// Water access summary for a dog-friendly park, cafe, or trail.
class WaterAccessInfo {
  final bool? drinkingWaterAvailable;
  final List<WaterFacility> facilities;
  final String notes;

  const WaterAccessInfo({
    this.drinkingWaterAvailable,
    this.facilities = const [WaterFacility.unknown],
    this.notes = '',
  });

  String get availabilityLabel => switch (drinkingWaterAvailable) {
        true => 'Drinking Water Available',
        false => 'No Drinking Water',
        null => 'Water Availability Unknown',
      };
}
