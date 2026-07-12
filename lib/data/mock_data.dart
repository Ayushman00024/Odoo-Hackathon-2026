import '../models/models.dart';

/// Mock data layer. Replace each method with an Odoo JSON-RPC / XML-RPC
/// call (e.g. via odoo_rpc package) hitting your `transitops.*` models.
class MockData {
  static final List<Vehicle> vehicles = [
    Vehicle(
      id: 'V-001',
      plateNumber: 'HR-26-AB-1234',
      make: 'Tata',
      model: 'Starbus',
      year: 2021,
      type: 'Bus',
      status: VehicleStatus.onTrip,
      odometerKm: 82340,
      fuelLevelPct: 0.62,
      nextServiceDue: DateTime.now().add(const Duration(days: 12)),
    ),
    Vehicle(
      id: 'V-002',
      plateNumber: 'HR-26-CD-5678',
      make: 'Mahindra',
      model: 'Bolero',
      year: 2022,
      type: 'Van',
      status: VehicleStatus.available,
      odometerKm: 41200,
      fuelLevelPct: 0.88,
      nextServiceDue: DateTime.now().add(const Duration(days: 40)),
    ),
    Vehicle(
      id: 'V-003',
      plateNumber: 'HR-26-EF-9012',
      make: 'Ashok Leyland',
      model: 'Dost',
      year: 2019,
      type: 'Truck',
      status: VehicleStatus.inShop,
      odometerKm: 130500,
      fuelLevelPct: 0.15,
      nextServiceDue: DateTime.now().add(const Duration(days: 2)),
    ),
    Vehicle(
      id: 'V-004',
      plateNumber: 'HR-26-GH-3456',
      make: 'Toyota',
      model: 'Innova',
      year: 2023,
      type: 'Car',
      status: VehicleStatus.available,
      odometerKm: 15800,
      fuelLevelPct: 0.95,
      nextServiceDue: DateTime.now().add(const Duration(days: 75)),
    ),
    Vehicle(
      id: 'V-005',
      plateNumber: 'HR-26-IJ-7890',
      make: 'Tata',
      model: '407',
      year: 2018,
      type: 'Truck',
      status: VehicleStatus.inactive,
      odometerKm: 210300,
      fuelLevelPct: 0.05,
    ),
  ];

  static final List<Driver> drivers = [
    Driver(
      id: 'D-001',
      name: 'Rajesh Kumar',
      licenseNumber: 'HR0619850001234',
      licenseClass: 'HMV',
      licenseExpiry: DateTime.now().add(const Duration(days: 400)),
      status: DriverStatus.onTrip,
      rating: 4.7,
      completedTrips: 312,
      phone: '+91 98765 43210',
    ),
    Driver(
      id: 'D-002',
      name: 'Suresh Yadav',
      licenseNumber: 'HR0619900005678',
      licenseClass: 'LMV',
      licenseExpiry: DateTime.now().add(const Duration(days: 20)),
      status: DriverStatus.available,
      rating: 4.3,
      completedTrips: 178,
      phone: '+91 98765 11223',
    ),
    Driver(
      id: 'D-003',
      name: 'Amit Sharma',
      licenseNumber: 'HR0619880009012',
      licenseClass: 'HMV',
      licenseExpiry: DateTime.now().subtract(const Duration(days: 5)),
      status: DriverStatus.suspended,
      rating: 3.9,
      completedTrips: 245,
      phone: '+91 98765 99887',
    ),
    Driver(
      id: 'D-004',
      name: 'Vikram Singh',
      licenseNumber: 'HR0619950003456',
      licenseClass: 'LMV',
      licenseExpiry: DateTime.now().add(const Duration(days: 600)),
      status: DriverStatus.offDuty,
      rating: 4.9,
      completedTrips: 402,
      phone: '+91 98765 55667',
    ),
  ];

  static final List<Trip> trips = [
    Trip(
      id: 'T-1001',
      origin: 'Gurugram Depot',
      destination: 'Manesar Warehouse',
      scheduledStart: DateTime.now().subtract(const Duration(hours: 1)),
      scheduledEnd: DateTime.now().add(const Duration(hours: 2)),
      vehicleId: 'V-001',
      vehiclePlate: 'HR-26-AB-1234',
      driverId: 'D-001',
      driverName: 'Rajesh Kumar',
      status: TripStatus.ongoing,
      distanceKm: 38,
    ),
    Trip(
      id: 'T-1002',
      origin: 'Gurugram Depot',
      destination: 'Delhi Airport',
      scheduledStart: DateTime.now().add(const Duration(hours: 3)),
      scheduledEnd: DateTime.now().add(const Duration(hours: 5)),
      vehicleId: 'V-004',
      vehiclePlate: 'HR-26-GH-3456',
      driverId: 'D-002',
      driverName: 'Suresh Yadav',
      status: TripStatus.scheduled,
      distanceKm: 32,
    ),
    Trip(
      id: 'T-1000',
      origin: 'Manesar Warehouse',
      destination: 'Gurugram Depot',
      scheduledStart: DateTime.now().subtract(const Duration(days: 1)),
      scheduledEnd: DateTime.now().subtract(const Duration(days: 1, hours: -2)),
      vehicleId: 'V-002',
      vehiclePlate: 'HR-26-CD-5678',
      driverId: 'D-004',
      driverName: 'Vikram Singh',
      status: TripStatus.completed,
      distanceKm: 38,
    ),
    Trip(
      id: 'T-0998',
      origin: 'Gurugram Depot',
      destination: 'Sohna Yard',
      scheduledStart: DateTime.now().subtract(const Duration(days: 2)),
      scheduledEnd: DateTime.now().subtract(const Duration(days: 2, hours: -3)),
      vehicleId: 'V-003',
      vehiclePlate: 'HR-26-EF-9012',
      driverId: 'D-003',
      driverName: 'Amit Sharma',
      status: TripStatus.cancelled,
      distanceKm: 21,
    ),
  ];

  static final List<MaintenanceJob> maintenanceJobs = [
    MaintenanceJob(
      id: 'M-501',
      vehicleId: 'V-003',
      vehiclePlate: 'HR-26-EF-9012',
      jobType: 'Engine Repair',
      scheduledDate: DateTime.now(),
      status: MaintenanceStatus.inProgress,
      estimatedCost: 18500,
      workshop: 'City Auto Works',
    ),
    MaintenanceJob(
      id: 'M-502',
      vehicleId: 'V-001',
      vehiclePlate: 'HR-26-AB-1234',
      jobType: 'Oil Change',
      scheduledDate: DateTime.now().add(const Duration(days: 12)),
      status: MaintenanceStatus.scheduled,
      estimatedCost: 2200,
      workshop: 'Tata Service Center',
    ),
    MaintenanceJob(
      id: 'M-499',
      vehicleId: 'V-005',
      vehiclePlate: 'HR-26-IJ-7890',
      jobType: 'Full Inspection',
      scheduledDate: DateTime.now().subtract(const Duration(days: 3)),
      status: MaintenanceStatus.overdue,
      estimatedCost: 5000,
      workshop: 'RTO Approved Center',
    ),
    MaintenanceJob(
      id: 'M-495',
      vehicleId: 'V-002',
      vehiclePlate: 'HR-26-CD-5678',
      jobType: 'Tire Rotation',
      scheduledDate: DateTime.now().subtract(const Duration(days: 10)),
      status: MaintenanceStatus.completed,
      estimatedCost: 1800,
      workshop: 'Mahindra Service Center',
    ),
  ];

  static final List<FuelLog> fuelLogs = [
    FuelLog(
      id: 'F-2001',
      vehiclePlate: 'HR-26-AB-1234',
      date: DateTime.now().subtract(const Duration(days: 1)),
      liters: 65,
      costPerLiter: 96.5,
      odometerKm: 82200,
    ),
    FuelLog(
      id: 'F-2002',
      vehiclePlate: 'HR-26-GH-3456',
      date: DateTime.now().subtract(const Duration(days: 2)),
      liters: 40,
      costPerLiter: 102.1,
      odometerKm: 15700,
    ),
    FuelLog(
      id: 'F-2003',
      vehiclePlate: 'HR-26-CD-5678',
      date: DateTime.now().subtract(const Duration(days: 3)),
      liters: 55,
      costPerLiter: 96.5,
      odometerKm: 41000,
    ),
  ];

  static final List<ExpenseEntry> expenses = [
    ExpenseEntry(
      id: 'E-301',
      category: 'Toll',
      vehiclePlate: 'HR-26-AB-1234',
      date: DateTime.now().subtract(const Duration(days: 1)),
      amount: 450,
      note: 'NH-48 toll plaza',
    ),
    ExpenseEntry(
      id: 'E-302',
      category: 'Repair',
      vehiclePlate: 'HR-26-EF-9012',
      date: DateTime.now(),
      amount: 18500,
      note: 'Engine repair - City Auto Works',
    ),
    ExpenseEntry(
      id: 'E-303',
      category: 'Fine',
      vehiclePlate: 'HR-26-CD-5678',
      date: DateTime.now().subtract(const Duration(days: 4)),
      amount: 1000,
      note: 'Overspeeding challan',
    ),
    ExpenseEntry(
      id: 'E-304',
      category: 'Parking',
      vehiclePlate: 'HR-26-GH-3456',
      date: DateTime.now().subtract(const Duration(days: 2)),
      amount: 150,
      note: 'Airport parking',
    ),
  ];

  static int vehicleCountByStatus(VehicleStatus s) =>
      vehicles.where((v) => v.status == s).length;

  static int driverCountByStatus(DriverStatus s) =>
      drivers.where((d) => d.status == s).length;

  static double totalFuelSpendLast30d() =>
      fuelLogs.fold(0, (sum, f) => sum + f.totalCost);

  static double totalExpensesLast30d() =>
      expenses.fold(0, (sum, e) => sum + e.amount);

  static int tripsCompletedThisWeek() =>
      trips.where((t) => t.status == TripStatus.completed).length;

  static int openMaintenanceJobs() => maintenanceJobs
      .where((m) =>
          m.status == MaintenanceStatus.scheduled ||
          m.status == MaintenanceStatus.inProgress ||
          m.status == MaintenanceStatus.overdue)
      .length;
}
