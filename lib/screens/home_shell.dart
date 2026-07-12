import 'package:flutter/material.dart';
import '../widgets/common_widgets.dart';
import 'dashboard_screen.dart';
import 'drivers_screen.dart';
import 'maintenance_fuel_screen.dart';
import 'trips_screen.dart';
import 'vehicles_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  final _titles = [
    'Dashboard',
    'Vehicles',
    'Drivers',
    'Trips',
    'Maintenance',
  ];

  final _screens = const [
    DashboardScreen(),
    VehiclesScreen(),
    DriversScreen(),
    TripsScreen(),
    MaintenanceFuelScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.navy,
        elevation: 0,
        title: Text(_titles[_index],
            style: const TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.teal.withOpacity(0.2),
            child: const Text('FM',
                style: TextStyle(
                    color: AppColors.teal,
                    fontSize: 12,
                    fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: 14),
        ],
      ),
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        backgroundColor: Colors.white,
        indicatorColor: AppColors.teal.withOpacity(0.15),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.dashboard_rounded), label: 'Dashboard'),
          NavigationDestination(
              icon: Icon(Icons.directions_bus_filled_rounded),
              label: 'Vehicles'),
          NavigationDestination(
              icon: Icon(Icons.people_alt_rounded), label: 'Drivers'),
          NavigationDestination(
              icon: Icon(Icons.alt_route_rounded), label: 'Trips'),
          NavigationDestination(
              icon: Icon(Icons.build_rounded), label: 'Maintenance'),
        ],
      ),
    );
  }
}
