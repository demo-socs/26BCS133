/// Verification status for dog-friendly rules at a location.
/// Unverified or missing rules are never presented as confirmed facts.
enum RuleVerificationStatus {
  verified,
  unverified,
  unknown;

  String get label => switch (this) {
        RuleVerificationStatus.verified => 'Verified Rules',
        RuleVerificationStatus.unverified => 'Unverified — confirm on arrival',
        RuleVerificationStatus.unknown => 'Rules Not Available',
      };
}

/// Structured dog-friendly rules for a park, cafe, or trail.
class DogRulesInfo {
  final RuleVerificationStatus verificationStatus;
  final String? leashRequirement;
  final String? allowedAreas;
  final List<String> restrictions;
  final List<String> otherFacilities;

  const DogRulesInfo({
    this.verificationStatus = RuleVerificationStatus.unknown,
    this.leashRequirement,
    this.allowedAreas,
    this.restrictions = const [],
    this.otherFacilities = const [],
  });

  String get displayLeashRequirement =>
      leashRequirement?.trim().isNotEmpty == true
          ? leashRequirement!
          : 'Unknown — please check posted signage';

  String get displayAllowedAreas =>
      allowedAreas?.trim().isNotEmpty == true
          ? allowedAreas!
          : 'Unknown — please confirm allowed areas on site';
}
