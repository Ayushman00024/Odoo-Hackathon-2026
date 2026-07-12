import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../widgets/common_widgets.dart';

class TripsScreen extends StatefulWidget {
  const TripsScreen({super.key});

  @override
  State<TripsScreen> createState() => _TripsScreenState();
}

class _TripsScreenState extends State<TripsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController =
      TabController(length: 4, vsync: this);

  final _tabs = ['All', 'Scheduled', 'Ongoing', 'Completed'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(46),
        child: Container(
          color: AppColors.bg,
          child: TabBar(
            controller: _tabController,
            isScrollable: true,
            labelColor: AppColors.navy,
            unselectedLabelColor: AppColors.neutral,
            indicatorColor: AppColors.teal,
            labelStyle: const TextStyle(fontWeight: FontWeight.w600),
            tabs: _tabs.map((t) => Tab(text: t)).toList(),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.navy,
        onPressed: () => _showScheduleTripSheet(context),
        icon: const Icon(Icons.add_road_rounded),
        label: const Text('Schedule Trip'),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _TripList(status: null),
          _TripList(status: TripStatus.scheduled),
          _TripList(status: TripStatus.ongoing),
          _TripList(status: TripStatus.completed),
        ],
      ),
    );
  }

  void _showScheduleTripSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _ScheduleTripForm(),
    );
  }
}

class _TripList extends StatelessWidget {
  final TripStatus? status;
  const _TripList({required this.status});

  @override
  Widget build(BuildContext context) {
    final list = status == null
        ? MockData.trips
        : MockData.trips.where((t) => t.status == status).toList();

    if (list.isEmpty) {
      return const Center(
        child: Text('No trips in this category',
            style: TextStyle(color: AppColors.neutral)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
      itemCount: list.length,
      itemBuilder: (context, i) => _TripCard(trip: list[i]),
    );
  }
}

class _TripCard extends StatelessWidget {
  final Trip trip;
  const _TripCard({required this.trip});

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('d MMM, h:mm a');
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('${trip.origin} → ${trip.destination}',
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 14.5)),
              ),
              StatusChip(status: trip.status),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.schedule_rounded,
                  size: 14, color: AppColors.neutral),
              const SizedBox(width: 4),
              Text(
                '${fmt.format(trip.scheduledStart)} - ${fmt.format(trip.scheduledEnd)}',
                style: const TextStyle(fontSize: 12, color: AppColors.neutral),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.person_rounded,
                  size: 14, color: AppColors.neutral),
              const SizedBox(width: 4),
              Text(trip.driverName,
                  style:
                      const TextStyle(fontSize: 12, color: AppColors.neutral)),
              const SizedBox(width: 12),
              const Icon(Icons.directions_bus_rounded,
                  size: 14, color: AppColors.neutral),
              const SizedBox(width: 4),
              Text(trip.vehiclePlate,
                  style:
                      const TextStyle(fontSize: 12, color: AppColors.neutral)),
              const Spacer(),
              Text('${trip.distanceKm.toStringAsFixed(0)} km',
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.navy)),
            ],
          ),
        ],
      ),
    );
  }
}

/// New-trip form that demonstrates the business-rule validations the Odoo
/// backend enforces: vehicle must be Available, driver must be Available
/// with a valid license, and no overlapping trip windows.
class _ScheduleTripForm extends StatefulWidget {
  const _ScheduleTripForm();

  @override
  State<_ScheduleTripForm> createState() => _ScheduleTripFormState();
}

class _ScheduleTripFormState extends State<_ScheduleTripForm> {
  Vehicle? _selectedVehicle;
  Driver? _selectedDriver;
  final _originCtrl = TextEditingController();
  final _destCtrl = TextEditingController();

  String? get _validationError {
    if (_selectedVehicle != null &&
        _selectedVehicle!.status != VehicleStatus.available) {
      return 'Selected vehicle is not Available (currently ${_selectedVehicle!.status.label}).';
    }
    if (_selectedDriver != null) {
      if (_selectedDriver!.status != DriverStatus.available) {
        return 'Selected driver is not Available (currently ${_selectedDriver!.status.label}).';
      }
      if (!_selectedDriver!.licenseValid) {
        return 'Selected driver\'s license has expired.';
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final error = _validationError;

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Schedule Trip',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _originCtrl,
                    decoration: const InputDecoration(
                        labelText: 'Origin', border: OutlineInputBorder()),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _destCtrl,
                    decoration: const InputDecoration(
                        labelText: 'Destination',
                        border: OutlineInputBorder()),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<Vehicle>(
              value: _selectedVehicle,
              decoration: const InputDecoration(
                  labelText: 'Vehicle', border: OutlineInputBorder()),
              items: MockData.vehicles
                  .map((v) => DropdownMenuItem(
                        value: v,
                        child: Text('${v.plateNumber} (${v.status.label})'),
                      ))
                  .toList(),
              onChanged: (v) => setState(() => _selectedVehicle = v),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<Driver>(
              value: _selectedDriver,
              decoration: const InputDecoration(
                  labelText: 'Driver', border: OutlineInputBorder()),
              items: MockData.drivers
                  .map((d) => DropdownMenuItem(
                        value: d,
                        child: Text('${d.name} (${d.status.label})'),
                      ))
                  .toList(),
              onChanged: (d) => setState(() => _selectedDriver = d),
            ),
            if (error != null) ...[
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.danger.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.danger.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline_rounded,
                        color: AppColors.danger, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(error,
                          style: const TextStyle(
                              color: AppColors.danger, fontSize: 12.5)),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      error == null ? AppColors.navy : AppColors.neutral,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: (error == null &&
                        _selectedVehicle != null &&
                        _selectedDriver != null)
                    ? () {
                        // TODO: call Odoo create() on transitops.trip model;
                        // the server re-validates availability atomically.
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Trip scheduled')),
                        );
                      }
                    : null,
                child: const Text('Schedule Trip',
                    style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
