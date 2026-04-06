// Modelo que representa un viaje en progreso
class Trip {
  final String id;
  final String origin;
  final String destination;
  final String carType; // 'Comfort', 'Premium', etc.
  final String driverName;
  final String driverRating;
  final String carPlate;
  final String paymentMethod;
  final double estimatedCost;
  final String status; // 'confirmed', 'driver_arriving', 'in_progress', 'completed'
  final int estimatedMinutes;
  final double driverLatitude;
  final double driverLongitude;
  final String driverImage;

  Trip({
    required this.id,
    required this.origin,
    required this.destination,
    required this.carType,
    required this.driverName,
    required this.driverRating,
    required this.carPlate,
    required this.paymentMethod,
    required this.estimatedCost,
    required this.status,
    required this.estimatedMinutes,
    required this.driverLatitude,
    required this.driverLongitude,
    required this.driverImage,
  });

  // Factory para crear un Trip desde JSON
  factory Trip.fromJson(Map<String, dynamic> json) {
    return Trip(
      id: json['id'] ?? '',
      origin: json['origin'] ?? '',
      destination: json['destination'] ?? '',
      carType: json['carType'] ?? '',
      driverName: json['driverName'] ?? '',
      driverRating: json['driverRating'] ?? '',
      carPlate: json['carPlate'] ?? '',
      paymentMethod: json['paymentMethod'] ?? '',
      estimatedCost: (json['estimatedCost'] ?? 0).toDouble(),
      status: json['status'] ?? 'confirmed',
      estimatedMinutes: json['estimatedMinutes'] ?? 0,
      driverLatitude: (json['driverLatitude'] ?? 0).toDouble(),
      driverLongitude: (json['driverLongitude'] ?? 0).toDouble(),
      driverImage: json['driverImage'] ?? '',
    );
  }

  // Convertir Trip a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'origin': origin,
      'destination': destination,
      'carType': carType,
      'driverName': driverName,
      'driverRating': driverRating,
      'carPlate': carPlate,
      'paymentMethod': paymentMethod,
      'estimatedCost': estimatedCost,
      'status': status,
      'estimatedMinutes': estimatedMinutes,
      'driverLatitude': driverLatitude,
      'driverLongitude': driverLongitude,
      'driverImage': driverImage,
    };
  }

  // Crear copia con cambios
  Trip copyWith({
    String? id,
    String? origin,
    String? destination,
    String? carType,
    String? driverName,
    String? driverRating,
    String? carPlate,
    String? paymentMethod,
    double? estimatedCost,
    String? status,
    int? estimatedMinutes,
    double? driverLatitude,
    double? driverLongitude,
    String? driverImage,
  }) {
    return Trip(
      id: id ?? this.id,
      origin: origin ?? this.origin,
      destination: destination ?? this.destination,
      carType: carType ?? this.carType,
      driverName: driverName ?? this.driverName,
      driverRating: driverRating ?? this.driverRating,
      carPlate: carPlate ?? this.carPlate,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      estimatedCost: estimatedCost ?? this.estimatedCost,
      status: status ?? this.status,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      driverLatitude: driverLatitude ?? this.driverLatitude,
      driverLongitude: driverLongitude ?? this.driverLongitude,
      driverImage: driverImage ?? this.driverImage,
    );
  }
}
