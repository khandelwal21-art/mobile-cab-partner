class Booking {
  final String id;
  final String bookingId;
  final String pickupLocation;
  final String dropoffLocation;
  final double price;
   String status;
  final String vehicleType;
  final String pickupTime;
  final String pickupDate;
  final String userId;
  final double commission;
  final String? driverId;
  final String? bookingStatus;
  Booking({
    required this.id,
    required this.bookingId,
    required this.pickupLocation,
    required this.dropoffLocation,
    required this.price,
    required this.status,
    required this.vehicleType,
    required this.pickupTime,
    required this.pickupDate,
    required this.userId,
    required this.commission,
    required this.bookingStatus,
    this.driverId,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      driverId: json['driver_id']?.toString() ?? '',
      bookingId: json['booking_id'] ?? '',
      pickupLocation: json['pickup_location'] ?? '',
      dropoffLocation: json['dropoff_location'] ?? '',
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0,
      status: json['status'] ?? '',
      bookingStatus: json['booking_status'] ?? '',
      vehicleType: json['vehicle_type'] ?? '',
      pickupTime: json['pickup_time'] ?? '',
      pickupDate: json['pickup_date'] ?? '',
      commission:  double.tryParse(json['commission']?.toString() ?? '0') ?? 0,
    );
  }
}
