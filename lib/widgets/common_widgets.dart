import 'package:flutter/material.dart';
import '../models/models.dart';

/// App-wide brand palette for the ERP.
class AppColors {
  static const navy = Color(0xFF0F2540);
  static const navyLight = Color(0xFF1B3A5C);
  static const teal = Color(0xFF12B7B0);
  static const bg = Color(0xFFF4F6F9);
  static const cardBorder = Color(0xFFE4E8EE);

  static const success = Color(0xFF2E9E5B);
  static const warning = Color(0xFFE0A82E);
  static const danger = Color(0xFFD8484A);
  static const neutral = Color(0xFF8A94A6);
}

Color statusColor(Object status) {
  if (status is VehicleStatus) {
    switch (status) {
      case VehicleStatus.available:
        return AppColors.success;
      case VehicleStatus.onTrip:
        return AppColors.teal;
      case VehicleStatus.inShop:
        return AppColors.warning;
      case VehicleStatus.inactive:
        return AppColors.neutral;
    }
  }
  if (status is DriverStatus) {
    switch (status) {
      case DriverStatus.available:
        return AppColors.success;
      case DriverStatus.onTrip:
        return AppColors.teal;
      case DriverStatus.offDuty:
        return AppColors.neutral;
      case DriverStatus.suspended:
        return AppColors.danger;
    }
  }
  if (status is TripStatus) {
    switch (status) {
      case TripStatus.scheduled:
        return AppColors.warning;
      case TripStatus.ongoing:
        return AppColors.teal;
      case TripStatus.completed:
        return AppColors.success;
      case TripStatus.cancelled:
        return AppColors.danger;
    }
  }
  if (status is MaintenanceStatus) {
    switch (status) {
      case MaintenanceStatus.scheduled:
        return AppColors.warning;
      case MaintenanceStatus.inProgress:
        return AppColors.teal;
      case MaintenanceStatus.completed:
        return AppColors.success;
      case MaintenanceStatus.overdue:
        return AppColors.danger;
    }
  }
  return AppColors.neutral;
}

String statusLabel(Object status) {
  if (status is VehicleStatus) return status.label;
  if (status is DriverStatus) return status.label;
  if (status is TripStatus) return status.label;
  if (status is MaintenanceStatus) return status.label;
  return status.toString();
}

class StatusChip extends StatelessWidget {
  final Object status;
  const StatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final c = statusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: c.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: c.withOpacity(0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: c, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            statusLabel(status),
            style: TextStyle(
              color: c,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String? subtitle;

  const KpiCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const Spacer(),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: const TextStyle(
              fontSize: 12.5,
              color: AppColors.neutral,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: TextStyle(
                fontSize: 11.5,
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.navy,
          ),
        ),
        if (actionLabel != null)
          TextButton(
            onPressed: onAction,
            child: Text(actionLabel!,
                style: const TextStyle(
                    color: AppColors.teal, fontWeight: FontWeight.w600)),
          ),
      ],
    );
  }
}

class SearchFilterBar extends StatelessWidget implements PreferredSizeWidget {
  final String hint;
  final ValueChanged<String> onSearch;
  final VoidCallback? onFilterTap;

  const SearchFilterBar({
    super.key,
    required this.hint,
    required this.onSearch,
    this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: onSearch,
              decoration: InputDecoration(
                hintText: hint,
                prefixIcon: const Icon(Icons.search, size: 20),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.cardBorder),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.cardBorder),
                ),
              ),
            ),
          ),
          if (onFilterTap != null) ...[
            const SizedBox(width: 10),
            InkWell(
              onTap: onFilterTap,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: const Icon(Icons.tune, size: 20, color: AppColors.navy),
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}
