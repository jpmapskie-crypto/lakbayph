/// Lightweight heuristic parser that detects whether a user prompt + AI reply
/// describes a trip plan, and extracts a likely title/origin/destination.
///
/// This is intentionally simple — for production, switch to AI function-calling
/// (have the model return structured JSON) instead of keyword matching.
class TripIntent {
  final bool hasTripPlan;
  final String? title;
  final String? origin;
  final String? destination;

  const TripIntent({
    required this.hasTripPlan,
    this.title,
    this.origin,
    this.destination,
  });
}

class TripIntentParser {
  TripIntentParser._();

  static const _planKeywords = [
    'plan',
    'trip',
    'itinerary',
    'weekend',
    'route',
    'papunta',
    'pumunta',
    'biyahe',
    'travel',
    'visit',
    'punta',
    'tour',
    'getaway',
    'road trip',
    'daytrip',
  ];

  /// Known Philippine destinations and common origins.
  static const _knownPlaces = [
    'tagaytay',
    'baguio',
    'la union',
    'batangas',
    'cavite',
    'laguna',
    'rizal',
    'bulacan',
    'pampanga',
    'palawan',
    'boracay',
    'cebu',
    'davao',
    'iloilo',
    'bohol',
    'siargao',
    'banaue',
    'sagada',
    'vigan',
    'subic',
    'clark',
    'manila',
    'makati',
    'bgc',
    'taguig',
    'quezon city',
    'qc',
    'cubao',
    'ortigas',
    'mandaluyong',
    'pasig',
    'pasay',
    'paranaque',
    'alabang',
    'antipolo',
    'tagaytay city',
    'nuvali',
    'sta. rosa',
    'santa rosa',
    'intramuros',
    'binondo',
    'moa',
    'mall of asia',
  ];

  static TripIntent parse({required String userPrompt, required String aiReply}) {
    final p = userPrompt.toLowerCase();
    final r = aiReply.toLowerCase();
    final combined = '$p $r';

    final planMatch = _planKeywords.any((k) => combined.contains(k));
    if (!planMatch) {
      return const TripIntent(hasTripPlan: false);
    }

    // Find mentioned places in user prompt first (priority for destination).
    final mentionedInPrompt = _knownPlaces.where((k) => p.contains(k)).toList();
    final mentionedInReply = _knownPlaces.where((k) => r.contains(k)).toList();
    final allMentioned = {...mentionedInPrompt, ...mentionedInReply}.toList();

    String? destination;
    String? origin;

    if (mentionedInPrompt.isNotEmpty) {
      destination = _capitalize(mentionedInPrompt.last);
    } else if (mentionedInReply.isNotEmpty) {
      destination = _capitalize(mentionedInReply.first);
    }

    // Look for "from X to Y" pattern.
    final fromTo = RegExp(r'from\s+([a-z\s]+?)\s+to\s+([a-z\s]+?)(?:[.,!?]|$)')
        .firstMatch(combined);
    if (fromTo != null) {
      origin = _capitalize(fromTo.group(1)!.trim());
      destination = _capitalize(fromTo.group(2)!.trim());
    }

    // Fallback origin = first mentioned major city if not the destination.
    if (origin == null && allMentioned.length >= 2) {
      final first = _capitalize(allMentioned.first);
      if (first.toLowerCase() != destination?.toLowerCase()) {
        origin = first;
      }
    }
    origin ??= 'Current Location';

    final title = destination != null
        ? '$origin → $destination'
        : 'Trip from $origin';

    return TripIntent(
      hasTripPlan: true,
      title: title,
      origin: origin,
      destination: destination,
    );
  }

  static String _capitalize(String s) {
    if (s.isEmpty) return s;
    return s
        .split(' ')
        .map((w) => w.isEmpty
            ? w
            : '${w[0].toUpperCase()}${w.substring(1).toLowerCase()}')
        .join(' ');
  }
}
