enum VehicleStatus { available, onTrip, inShop, inactive }

enum DriverStatus { available, onTrip, offDuty, suspended }

enum TripStatus { scheduled, ongoing, completed, cancelled }

enum MaintenanceStatus { scheduled, inProgress, completed, overdue }

extension VehicleStatusX on VehicleStatus {
  String get label => switch (this) {
        VehicleStatus.available => 'Available',
        VehicleStatus.onTrip => 'On Trip',
        VehicleStatus.inShop => 'In Shop',
        VehicleStatus.inactive => 'Inactive',
      };
}

extension DriverStatusX on DriverStatus {
  String get label => switch (this) {
        DriverStatus.available => 'Available',
        DriverStatus.onTrip => 'On Trip',
        DriverStatus.offDuty => 'Off Duty',
        DriverStatus.suspended => 'Suspended',
      };
}

extension TripStatusX on TripStatus {
  String get label => switch (this) {
        TripStatus.scheduled => 'Scheduled',
        TripStatus.ongoing => 'Ongoing',
        TripStatus.completed => 'Completed',
        TripStatus.cancelled => 'Cancelled',
      };
}

extension MaintenanceStatusX on MaintenanceStatus {
  String get label => switch (this) {
        MaintenanceStatus.scheduled => 'Scheduled',
        MaintenanceStatus.inProgress => 'In Progress',
        MaintenanceStatus.completed => 'Completed',
        MaintenanceStatus.overdue => 'Overdue',
      };
}

class Vehicle {
  final String id;
  final String plateNumber;
  final String make;
  final String model;
  final int year;
  final String type; // Bus, Van, Truck, Car
  final VehicleStatus status;
  final double odometerKm;
  final double fuelLevelPct;
  final DateTime? nextServiceDue;

  Vehicle({
    required this.id,
    required this.plateNumber,
    required this.make,
    required this.model,
    required this.year,
    required this.type,
    required this.status,
    required this.odometerKm,
    required this.fuelLevelPct,
    this.nextServiceDue,
  });
}

class Driver {
  final String id;
  final String name;
  final String licenseNumber;
  final String licenseClass;
  final DateTime licenseExpiry;
  final DriverStatus status;
  final double rating;
  final int completedTrips;
  final String phone;

  Driver({
    required this.id,
    required this.name,
    required this.licenseNumber,
    required this.licenseClass,
    required this.licenseExpiry,
    required this.status,
    required this.rating,
    required this.completedTrips,
    required this.phone,
  });

  bool get licenseValid => licenseExpiry.isAfter(DateTime.now());
}

class Trip {
  final String id;
  final String origin;
  final String destination;
  final DateTime scheduledStart;
  final DateTime scheduledEnd;
  final String vehicleId;
  final String vehiclePlate;
  final String driverId;
  final String driverName;
  final TripStatus status;
  final double distanceKm;

  Trip({
    required this.id,
    required this.origin,
    required this.destination,
    required this.scheduledStart,
    required this.scheduledEnd,
    required this.vehicleId,
    required this.vehiclePlate,
    required this.driverId,
    required this.driverName,
    required this.status,
    required this.distanceKm,
  });
}

class MaintenanceJob {
  final String id;
  final String vehicleId;
  final String vehiclePlate;
  final String jobType; // Oil Change, Tire Rotation, Inspection, Repair
  final DateTime scheduledDate;
  final MaintenanceStatus status;
  final double estimatedCost;
  final String workshop;

  MaintenanceJob({
    required this.id,
    required this.vehicleId,
    required this.vehiclePlate,
    required this.jobType,
    required this.scheduledDate,
    required this.status,
    required this.estimatedCost,
    required this.workshop,
  });
}

class FuelLog {
  final String id;
  final String vehiclePlate;
  final DateTime date;
  final double liters;
  final double costPerLiter;
  final double odometerKm;

  FuelLog({
    required this.id,
    required this.vehiclePlate,
    required this.date,
    required this.liters,
    required this.costPerLiter,
    required this.odometerKm,
  });

  double get totalCost => liters * costPerLiter;
}

class ExpenseEntry {
  final String id;
  final String category; // Toll, Parking, Repair, Fine, Other
  final String vehiclePlate;
  final DateTime date;
  final double amount;
  final String note;

  ExpenseEntry({
    required this.id,
    required this.category,
    required this.vehiclePlate,
    required this.date,
    required this.amount,
    required this.note,
  });
}
