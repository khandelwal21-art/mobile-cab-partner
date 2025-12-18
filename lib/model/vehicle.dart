class Vehicle {
  final String image;
  final String name;
  final String description;
  final String onewayFare;
  final String roundFare;
  final String? tourFare;
  final String? twelveHourFare;
  final String? twentyFourHourFare;

  Vehicle({
    required this.image,
    required this.name,
    required this.description,
    required this.onewayFare,
    required this.roundFare,
    this.tourFare,
    this.twelveHourFare,
    this.twentyFourHourFare,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      image: json['vechicle_image'] ?? '',
      name: json['vechicle_name'] ?? '',
      description: json['vechicle_desc'] ?? '',
      onewayFare: json['oneway_fare'] ?? '',
      roundFare: json['round_fare'] ?? '',
      tourFare: json['tour_fare'],
      twelveHourFare: json['12_event_fare'],
      twentyFourHourFare: json['24_event_fare'],
    );
  }
}
