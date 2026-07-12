import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../data/mock_data.dart';
import '../widgets/common_widgets.dart';

class MaintenanceFuelScreen extends StatefulWidget {
  const MaintenanceFuelScreen({super.key});

  @override
  State<MaintenanceFuelScreen> createState() => _MaintenanceFuelScreenState();
}

class _MaintenanceFuelScreenState extends State<MaintenanceFuelScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController =
      TabController(length: 3, vsync: this);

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
            labelColor: AppColors.navy,
            unselectedLabelColor: AppColors.neutral,
            indicatorColor: AppColors.teal,
            labelStyle: const TextStyle(fontWeight: FontWeight.w600),
            tabs: const [
              Tab(text: 'Maintenance'),
              Tab(text: 'Fuel Logs'),
              Tab(text: 'Expenses'),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          _MaintenanceTab(),
          _FuelTab(),
          _ExpenseTab(),
        ],
      ),
    );
  }
}

class _MaintenanceTab extends StatelessWidget {
  const _MaintenanceTab();

  @override
  Widget build(BuildContext context) {
    final jobs = MockData.maintenanceJobs;
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      itemCount: jobs.length,
      itemBuilder: (context, i) {
        final job = jobs[i];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: statusColor(job.status).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.build_rounded,
                    color: statusColor(job.status), size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${job.jobType} · ${job.vehiclePlate}',
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 13.5)),
                    const SizedBox(height: 3),
                    Text(
                        '${job.workshop} · ${DateFormat('d MMM yyyy').format(job.scheduledDate)}',
                        style: const TextStyle(
                            fontSize: 12, color: AppColors.neutral)),
                    const SizedBox(height: 3),
                    Text('₹${job.estimatedCost.toStringAsFixed(0)}',
                        style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.navy)),
                  ],
                ),
              ),
              StatusChip(status: job.status),
            ],
          ),
        );
      },
    );
  }
}

class _FuelTab extends StatelessWidget {
  const _FuelTab();

  @override
  Widget build(BuildContext context) {
    final logs = MockData.fuelLogs;
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      itemCount: logs.length,
      itemBuilder: (context, i) {
        final f = logs[i];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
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
                child: const Icon(Icons.local_gas_station_rounded,
                    color: AppColors.teal, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(f.vehiclePlate,
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 13.5)),
                    const SizedBox(height: 3),
                    Text(
                        '${f.liters.toStringAsFixed(1)} L @ ₹${f.costPerLiter}/L · ${DateFormat('d MMM').format(f.date)}',
                        style: const TextStyle(
                            fontSize: 12, color: AppColors.neutral)),
                  ],
                ),
              ),
              Text('₹${f.totalCost.toStringAsFixed(0)}',
                  style: const TextStyle(
                      fontWeight: FontWeight.w700, color: AppColors.navy)),
            ],
          ),
        );
      },
    );
  }
}

class _ExpenseTab extends StatelessWidget {
  const _ExpenseTab();

  @override
  Widget build(BuildContext context) {
    final expenses = MockData.expenses;
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      itemCount: expenses.length,
      itemBuilder: (context, i) {
        final e = expenses[i];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.warning.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.receipt_long_rounded,
                    color: AppColors.warning, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${e.category} · ${e.vehiclePlate}',
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 13.5)),
                    const SizedBox(height: 3),
                    Text(e.note,
                        style: const TextStyle(
                            fontSize: 12, color: AppColors.neutral)),
                  ],
                ),
              ),
              Text('₹${e.amount.toStringAsFixed(0)}',
                  style: const TextStyle(
                      fontWeight: FontWeight.w700, color: AppColors.navy)),
            ],
          ),
        );
      },
    );
  }
}
