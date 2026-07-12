import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../widgets/common_widgets.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(locale: 'en_IN', symbol: '₹');

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Fleet Overview',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            DateFormat('EEEE, d MMMM yyyy').format(DateTime.now()),
            style: const TextStyle(color: AppColors.neutral, fontSize: 13),
          ),
          const SizedBox(height: 16),

          // KPI grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.5,
            children: [
              KpiCard(
                title: 'Vehicles Available',
                value:
                    '${MockData.vehicleCountByStatus(VehicleStatus.available)}/${MockData.vehicles.length}',
                icon: Icons.directions_bus_filled_rounded,
                color: AppColors.success,
              ),
              KpiCard(
                title: 'Drivers On Trip',
                value: '${MockData.driverCountByStatus(DriverStatus.onTrip)}',
                icon: Icons.person_pin_circle_rounded,
                color: AppColors.teal,
              ),
              KpiCard(
                title: 'Open Maintenance',
                value: '${MockData.openMaintenanceJobs()}',
                icon: Icons.build_rounded,
                color: AppColors.warning,
                subtitle: 'Needs attention',
              ),
              KpiCard(
                title: 'Fuel Spend (30d)',
                value: currency.format(MockData.totalFuelSpendLast30d()),
                icon: Icons.local_gas_station_rounded,
                color: AppColors.navyLight,
              ),
            ],
          ),

          const SizedBox(height: 24),
          const SectionHeader(title: 'Fleet Status Breakdown'),
          const SizedBox(height: 12),
          _FleetStatusChart(),

          const SizedBox(height: 24),
          const SectionHeader(title: 'Active & Upcoming Trips'),
          const SizedBox(height: 8),
          ...MockData.trips
              .where((t) =>
                  t.status == TripStatus.ongoing ||
                  t.status == TripStatus.scheduled)
              .map((t) => _TripTile(trip: t)),

          const SizedBox(height: 24),
          const SectionHeader(title: 'Maintenance Alerts'),
          const SizedBox(height: 8),
          ...MockData.maintenanceJobs
              .where((m) =>
                  m.status == MaintenanceStatus.overdue ||
                  m.status == MaintenanceStatus.inProgress)
              .map((m) => _MaintenanceAlertTile(job: m)),
        ],
      ),
    );
  }
}

class _FleetStatusChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final counts = {
      for (final s in VehicleStatus.values) s: MockData.vehicleCountByStatus(s)
    };
    final total = MockData.vehicles.length;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            height: 120,
            child: PieChart(
              PieChartData(
                sectionsSpace: 2,
                centerSpaceRadius: 32,
                sections: counts.entries.where((e) => e.value > 0).map((e) {
                  return PieChartSectionData(
                    value: e.value.toDouble(),
                    color: statusColor(e.key),
                    radius: 22,
                    showTitle: false,
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: counts.entries.map((e) {
                final pct = total == 0 ? 0 : (e.value / total * 100).round();
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Container(
                        width: 9,
                        height: 9,
                        decoration: BoxDecoration(
                          color: statusColor(e.key),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(e.key.label,
                            style: const TextStyle(fontSize: 12.5)),
                      ),
                      Text('${e.value} · $pct%',
                          style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.navy)),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _TripTile extends StatelessWidget {
  final Trip trip;
  const _TripTile({required this.trip});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.teal.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.alt_route_rounded,
                color: AppColors.teal, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${trip.origin} → ${trip.destination}',
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 13.5)),
                const SizedBox(height: 3),
                Text('${trip.driverName} · ${trip.vehiclePlate}',
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.neutral)),
              ],
            ),
          ),
          StatusChip(status: trip.status),
        ],
      ),
    );
  }
}

class _MaintenanceAlertTile extends StatelessWidget {
  final MaintenanceJob job;
  const _MaintenanceAlertTile({required this.job});

  @override
  Widget build(BuildContext context) {
    final overdue = job.status == MaintenanceStatus.overdue;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: overdue ? AppColors.danger.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
            color: overdue
                ? AppColors.danger.withOpacity(0.3)
                : AppColors.cardBorder),
      ),
      child: Row(
        children: [
          Icon(
            overdue ? Icons.warning_rounded : Icons.build_circle_rounded,
            color: statusColor(job.status),
            size: 22,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${job.jobType} · ${job.vehiclePlate}',
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 13.5)),
                const SizedBox(height: 3),
                Text(job.workshop,
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.neutral)),
              ],
            ),
          ),
          StatusChip(status: job.status),
        ],
      ),
    );
  }
}
