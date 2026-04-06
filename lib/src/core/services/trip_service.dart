import '../../shared/models/trip_model.dart';

/// Servicio para manejar el estado del viaje actual
/// Se usa para compartir estado entre diferentes pantallas
class TripService {
  static final TripService _instance = TripService._internal();

  factory TripService() {
    return _instance;
  }

  TripService._internal();

  Trip? _currentTrip;
  final List<String> _notifications = [];

  /// Obtener el viaje actual
  Trip? getCurrentTrip() => _currentTrip;

  /// Establecer un nuevo viaje activo
  void setCurrentTrip(Trip trip) {
    _currentTrip = trip;
    _addNotification('Tu viaje está confirmado. El conductor está en camino.');
  }

  /// Actualizar el status del viaje
  void updateTripStatus(String newStatus) {
    if (_currentTrip != null) {
      _currentTrip = _currentTrip!.copyWith(status: newStatus);
      
      switch (newStatus) {
        case 'driver_arriving':
          _addNotification('Tu conductor está llegando. Espera en la ubicación indicada.');
          break;
        case 'in_progress':
          _addNotification('¡Tu viaje ha comenzado!');
          break;
        case 'completed':
          _addNotification('Viaje completado. Gracias por usar MoveNow.');
          break;
      }
    }
  }

  /// Actualizar ubicación del conductor
  void updateDriverLocation(double latitude, double longitude) {
    if (_currentTrip != null) {
      _currentTrip = _currentTrip!.copyWith(
        driverLatitude: latitude,
        driverLongitude: longitude,
      );
    }
  }

  /// Actualizar tiempo estimado
  void updateEstimatedTime(int minutes) {
    if (_currentTrip != null) {
      _currentTrip = _currentTrip!.copyWith(estimatedMinutes: minutes);
    }
  }

  /// Finalizar el viaje actual
  void completeTrip() {
    _currentTrip = null;
  }

  /// Obtener todas las notificaciones
  List<String> getNotifications() => List.unmodifiable(_notifications);

  /// Agregar una notificación
  void _addNotification(String message) {
    _notifications.add(message);
  }

  /// Limpiar notificaciones
  void clearNotifications() {
    _notifications.clear();
  }

  /// Verificar si hay un viaje activo
  bool hasActiveTrip() => _currentTrip != null;
}
