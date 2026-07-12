# TransitOps — Flutter UI

Mobile UI for the TransitOps fleet management platform. Built to sit on top
of an **Odoo-based ERP backend** — right now it runs on realistic mock data
so you can see and test the full experience before wiring up the API.

## Screens included

- **Login** — RBAC-style sign-in screen (Admin / Dispatcher / Driver)
- **Dashboard** — KPI cards, fleet status breakdown (pie chart), active/upcoming
  trips, maintenance alerts
- **Vehicles** — searchable/filterable list, status badges (Available / On Trip /
  In Shop / Inactive), detail sheet with trip & maintenance history, add-vehicle form
- **Drivers** — list with rating, trip count, license validity warnings
- **Trips** — tabbed by status (All / Scheduled / Ongoing / Completed), and a
  "Schedule Trip" form that **live-validates business rules**: vehicle must be
  Available, driver must be Available with a valid license
- **Maintenance / Fuel / Expenses** — tabbed tracking views

## Run it

```bash
flutter pub get
flutter run
```

Requires Flutter 3.x+ (Dart SDK ≥3.0). Uses `fl_chart` for the dashboard chart
and `intl` for date/currency formatting.

## Wiring to the Odoo backend

All data currently comes from `lib/data/mock_data.dart`. To connect it to Odoo:

1. Add an RPC client (e.g. [`odoo_rpc`](https://pub.dev/packages/odoo_rpc)) for
   JSON-RPC/XML-RPC calls against your Odoo instance.
2. Replace `MockData` with a repository layer that calls `search_read`, `create`,
   `write`, `unlink` on your custom models, e.g.:
   - `transitops.vehicle`
   - `transitops.driver`
   - `transitops.trip`
   - `transitops.maintenance`
   - `transitops.fuel.log`
   - `transitops.expense`
3. `LoginScreen._login()` has a `TODO` marking where to call
   `web_session_authenticate` (or a custom auth endpoint) and load the user's role.
4. `_ScheduleTripForm` in `trips_screen.dart` does client-side validation for UX
   responsiveness (vehicle availability, driver eligibility) — the Odoo server
   should still be the source of truth and re-validate on `create()` to prevent
   race conditions/double-booking.
5. Vehicle/driver/trip status transitions (Available → On Trip → In Shop) should
   be driven by Odoo automated actions / state machine methods; the Flutter layer
   just reflects whatever `status` field comes back from the API.

## Project structure

```
lib/
  main.dart                 # App entry + theme
  models/models.dart        # Vehicle, Driver, Trip, MaintenanceJob, FuelLog, ExpenseEntry
  data/mock_data.dart        # Mock data layer (swap for Odoo RPC repository)
  screens/
    login_screen.dart
    home_shell.dart          # Bottom nav shell
    dashboard_screen.dart
    vehicles_screen.dart
    drivers_screen.dart
    trips_screen.dart
    maintenance_fuel_screen.dart
  widgets/common_widgets.dart # AppColors, StatusChip, KpiCard, SectionHeader, SearchFilterBar
```
