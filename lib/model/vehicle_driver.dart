class VehicleDetail {
  final String? driverName;
  final String? driverNumber;
  final String? driverPhone;
  final String? gadiNumber;
  final String? vehiclePhoto;
  final String? driverLicense;
  final String? registrationCertificate;

  VehicleDetail({
    this.driverName,
    this.driverNumber,
    this.driverPhone,
    this.gadiNumber,
    this.vehiclePhoto,
    this.driverLicense,
    this.registrationCertificate,
  });

  factory VehicleDetail.fromJson(Map<String, dynamic> json) {
    return VehicleDetail(
      driverName: json['driver_name'] as String?,
      driverNumber: json['driver_number'] as String?,
      driverPhone: json['driver_phone'] as String?,
      gadiNumber: json['vechicle_no'] as String?,
      vehiclePhoto: json['vechicle_image'] as String?,
      driverLicense: json['driver_license_image'] as String?,
      registrationCertificate: json['registration_certificate'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'driver_name': driverName,
      'driver_number': driverNumber,
      'driver_phone': driverPhone,
      'vechicle_no': gadiNumber,
      'vechicle_image': vehiclePhoto,
      'driver_license_image': driverLicense,
      'registration_certificate': registrationCertificate,
    };
  }
}
