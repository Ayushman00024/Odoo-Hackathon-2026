import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../widgets/common_widgets.dart';

class VehiclesScreen extends StatefulWidget {
  const VehiclesScreen({super.key});

  @override
  State<VehiclesScreen> createState() => _VehiclesScreenState();
}

class _VehiclesScreenState extends State<VehiclesScreen> {
  String _query = '';
  VehicleStatus? _filter;

  @override
  Widget build(BuildContext context) {
    final list = MockData.vehicles.where((v) {
      final matchesQuery = _query.isEmpty ||
          v.plateNumber.toLowerCase().contains(_query.toLowerCase()) ||
          v.model.toLowerCase().contains(_query.toLowerCase());
      final matchesFilter = _filter == null || v.status == _filter;
      return matchesQuery && matchesFilter;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.navy,
        onPressed: () => _showAddVehicleSheet(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Vehicle'),
      ),
      body: Column(
        children: [
          SearchFilterBar(
            hint: 'Search plate or model...',
            onSearch: (v) => setState(() => _query = v),
            onFilterTap: () => _showFilterSheet(context),
          ),
          if (_filter != null)
            Padding(
              padding: const EdgeInsets.only(left: 16, bottom: 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Chip(
                  label: Text('Status: ${_filter!.label}'),
                  onDeleted: () => setState(() => _filter = null),
                  backgroundColor: Colors.white,
                ),
              ),
            ),
          Expanded(
            child: list.isEmpty
                ? const Center(child: Text('No vehicles found'))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 90),
                    itemCount: list.length,
                    itemBuilder: (context, i) =>
                        _VehicleCard(vehicle: list[i]),
                  ),
          ),
        ],
      ),
    );
  }

  void _showFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('Filter by status',
                  style: TextStyle(fontWeight: FontWeight.w700)),
            ),
            ...VehicleStatus.values.map((s) => ListTile(
                  leading: StatusChip(status: s),
                  onTap: () {
                    setState(() => _filter = s);
                    Navigator.pop(context);
                  },
                )),
            ListTile(
              title: const Text('Clear filter'),
              onTap: () {
                setState(() => _filter = null);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAddVehicleSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _AddVehicleForm(),
    );
  }
}

class _VehicleCard extends StatelessWidget {
  final Vehicle vehicle;
  const _VehicleCard({required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _showDetail(context),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.navy.withOpacity(0.06),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(_iconForType(vehicle.type),
                        color: AppColors.navy, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(vehicle.plateNumber,
                            style: const TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 14.5)),
                        const SizedBox(height: 2),
                        Text('${vehicle.make} ${vehicle.model} · ${vehicle.year}',
                            style: const TextStyle(
                                fontSize: 12.5, color: AppColors.neutral)),
                      ],
                    ),
                  ),
                  StatusChip(status: vehicle.status),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _MetricPill(
                    icon: Icons.speed_rounded,
                    label: '${vehicle.odometerKm.toStringAsFixed(0)} km',
                  ),
                  const SizedBox(width: 8),
                  _MetricPill(
                    icon: Icons.local_gas_station_rounded,
                    label: '${(vehicle.fuelLevelPct * 100).round()}% fuel',
                  ),
                  const SizedBox(width: 8),
                  if (vehicle.nextServiceDue != null)
                    _MetricPill(
                      icon: Icons.event_rounded,
                      label:
                          'Svc ${DateFormat('d MMM').format(vehicle.nextServiceDue!)}',
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _iconForType(String type) {
    switch (type) {
      case 'Bus':
        return Icons.directions_bus_filled_rounded;
      case 'Van':
        return Icons.airport_shuttle_rounded;
      case 'Truck':
        return Icons.local_shipping_rounded;
      default:
        return Icons.directions_car_filled_rounded;
    }
  }

  void _showDetail(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _VehicleDetailSheet(vehicle: vehicle),
    );
  }
}

class _MetricPill extends StatelessWidget {
  final IconData icon;
  final String label;
  const _MetricPill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: AppColors.neutral),
          const SizedBox(width: 4),
          Text(label,
              style: const TextStyle(fontSize: 11, color: AppColors.neutral)),
        ],
      ),
    );
  }
}

class _VehicleDetailSheet extends StatelessWidget {
  final Vehicle vehicle;
  const _VehicleDetailSheet({required this.vehicle});

  @override
  Widget build(BuildContext context) {
    final trips = MockData.trips.where((t) => t.vehicleId == vehicle.id);
    final jobs =
        MockData.maintenanceJobs.where((m) => m.vehicleId == vehicle.id);

    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      maxChildSize: 0.95,
      minChildSize: 0.5,
      builder: (context, scrollCtrl) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: ListView(
          controller: scrollCtrl,
          padding: const EdgeInsets.all(20),
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.cardBorder,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(vehicle.plateNumber,
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.w700)),
                ),
                StatusChip(status: vehicle.status),
              ],
            ),
            Text('${vehicle.make} ${vehicle.model} · ${vehicle.type} · ${vehicle.year}',
                style: const TextStyle(color: AppColors.neutral)),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: KpiCard(
                    title: 'Odometer',
                    value: '${vehicle.odometerKm.toStringAsFixed(0)} km',
                    icon: Icons.speed_rounded,
                    color: AppColors.navy,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: KpiCard(
                    title: 'Fuel Level',
                    value: '${(vehicle.fuelLevelPct * 100).round()}%',
                    icon: Icons.local_gas_station_rounded,
                    color: AppColors.teal,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const SectionHeader(title: 'Trip History'),
            const SizedBox(height: 8),
            if (trips.isEmpty)
              const Text('No trips recorded.',
                  style: TextStyle(color: AppColors.neutral)),
            ...trips.map((t) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.alt_route_rounded,
                      color: AppColors.teal),
                  title: Text('${t.origin} → ${t.destination}'),
                  subtitle: Text(t.driverName),
                  trailing: StatusChip(status: t.status),
                )),
            const SizedBox(height: 12),
            const SectionHeader(title: 'Maintenance Records'),
            const SizedBox(height: 8),
            if (jobs.isEmpty)
              const Text('No maintenance jobs recorded.',
                  style: TextStyle(color: AppColors.neutral)),
            ...jobs.map((m) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading:
                      const Icon(Icons.build_rounded, color: AppColors.warning),
                  title: Text(m.jobType),
                  subtitle: Text(m.workshop),
                  trailing: StatusChip(status: m.status),
                )),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.navy,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.edit_rounded, color: Colors.white),
                label: const Text('Edit Vehicle',
                    style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddVehicleForm extends StatefulWidget {
  const _AddVehicleForm();

  @override
  State<_AddVehicleForm> createState() => _AddVehicleFormState();
}

class _AddVehicleFormState extends State<_AddVehicleForm> {
  final _formKey = GlobalKey<FormState>();
  String _type = 'Bus';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Add Vehicle',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                  labelText: 'Plate Number', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                        labelText: 'Make', border: OutlineInputBorder()),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                        labelText: 'Model', border: OutlineInputBorder()),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _type,
              decoration: const InputDecoration(
                  labelText: 'Vehicle Type', border: OutlineInputBorder()),
              items: const ['Bus', 'Van', 'Truck', 'Car']
                  .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                  .toList(),
              onChanged: (v) => setState(() => _type = v ?? _type),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.navy,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  // TODO: call Odoo create() on fleet.vehicle model
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Vehicle added')),
                  );
                },
                child: const Text('Save Vehicle',
                    style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
