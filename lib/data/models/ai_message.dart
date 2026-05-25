enum AiRole { user, assistant }

class AiMessage {
  final AiRole role;
  final String text;
  final DateTime sentAt;
  final List<String> placeRefs; // Place IDs to render as inline cards
  final bool hasTripPlan; // true if the assistant message proposes a trip plan
  final String? suggestedTripTitle;
  final String? suggestedOrigin;
  final String? suggestedDestination;

  const AiMessage({
    required this.role,
    required this.text,
    required this.sentAt,
    this.placeRefs = const [],
    this.hasTripPlan = false,
    this.suggestedTripTitle,
    this.suggestedOrigin,
    this.suggestedDestination,
  });
}

