import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../widgets/common_widgets.dart';

class DriversScreen extends StatefulWidget {
  const DriversScreen({super.key});

  @override
  State<DriversScreen> createState() => _DriversScreenState();
}

class _DriversScreenState extends State<DriversScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final list = MockData.drivers
        .where((d) => d.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.navy,
        onPressed: () {},
        icon: const Icon(Icons.person_add_alt_1_rounded),
        label: const Text('Add Driver'),
      ),
      body: Column(
        children: [
          SearchFilterBar(
            hint: 'Search driver name...',
            onSearch: (v) => setState(() => _query = v),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 90),
              itemCount: list.length,
              itemBuilder: (context, i) => _DriverCard(driver: list[i]),
            ),
          ),
        ],
      ),
    );
  }
}

class _DriverCard extends StatelessWidget {
  final Driver driver;
  const _DriverCard({required this.driver});

  @override
  Widget build(BuildContext context) {
    final expiringSoon = driver.licenseExpiry
        .isBefore(DateTime.now().add(const Duration(days: 30)));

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
              CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.navy.withOpacity(0.08),
                child: Text(
                  driver.name.trim().isNotEmpty
                      ? driver.name.trim()[0]
                      : '?',
                  style: const TextStyle(
                      color: AppColors.navy, fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(driver.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 14.5)),
                    const SizedBox(height: 2),
                    Text('${driver.licenseClass} License · ${driver.phone}',
                        style: const TextStyle(
                            fontSize: 12.5, color: AppColors.neutral)),
                  ],
                ),
              ),
              StatusChip(status: driver.status),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.star_rounded, size: 16, color: AppColors.warning),
              const SizedBox(width: 4),
              Text(driver.rating.toStringAsFixed(1),
                  style: const TextStyle(
                      fontSize: 12.5, fontWeight: FontWeight.w600)),
              const SizedBox(width: 14),
              const Icon(Icons.check_circle_rounded,
                  size: 15, color: AppColors.neutral),
              const SizedBox(width: 4),
              Text('${driver.completedTrips} trips',
                  style: const TextStyle(
                      fontSize: 12.5, color: AppColors.neutral)),
              const Spacer(),
              if (!driver.licenseValid)
                _WarnTag(text: 'License Expired', color: AppColors.danger)
              else if (expiringSoon)
                _WarnTag(
                  text:
                      'Expires ${DateFormat('d MMM').format(driver.licenseExpiry)}',
                  color: AppColors.warning,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WarnTag extends StatelessWidget {
  final String text;
  final Color color;
  const _WarnTag({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline_rounded, size: 12, color: color),
          const SizedBox(width: 4),
          Text(text,
              style: TextStyle(
                  fontSize: 10.5, color: color, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
