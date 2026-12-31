import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../core/auth/app_user.dart';
import '../core/auth/auth_controller.dart';
import '../features/accounts/presentation/accounts_screen.dart';
import '../features/inventory/presentation/screens/stock_places_screen.dart';
import '../features/settings/presentation/screens/settings_screen.dart';
import '../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../features/inventory/presentation/screens/inventory_screen.dart';
import '../features/masters/presentation/screens/all_masters_screen.dart';
import '../features/masters/presentation/screens/category_master_screen.dart';
import '../features/masters/presentation/screens/manufacturer_master_screen.dart';
import '../features/masters/presentation/screens/material_master_screen.dart';
import '../features/masters/presentation/screens/packaging_master_screen.dart';
import '../features/masters/presentation/screens/supplier_master_screen.dart';
import '../features/masters/presentation/screens/license_holder_master_screen.dart';
import '../features/purchase/presentation/screens/purchase_bill_screen.dart';
import '../features/purchase/presentation/screens/purchase_return_screen.dart';
import '../features/reports/presentation/screens/brandwise_report_screen.dart';
import '../features/reports/presentation/screens/reports_screen.dart';
import '../features/sales/presentation/screens/sales_billing_screen.dart';
import '../features/sales/presentation/screens/sales_return_screen.dart';
import '../features/sync/presentation/screens/sync_center_screen.dart';
import '../shared/widgets/layout/app_shell.dart';

/// StatefulShellRoute keeps the sidebar/header/status bar (built once
/// in AppShell) alive across navigation — only the active branch's
/// content swaps. Each branch also keeps its own Navigator, so a
/// screen's local state (e.g. the Sales cart) survives switching away
/// and back, instead of resetting every time like a plain GoRoute would.
///
/// Branch order here MUST match `_branchMeta` in app_shell.dart and
/// [kBranchRoutes] below.
const kBranchRoutes = [
  '/dashboard',
  '/sales',
  '/purchase',
  '/supplier',
  '/material',
  '/category',
  '/manufacturer',
  '/masters',
  '/inventory',
  '/reports',
  '/brandwise-report',
  '/sync',
  '/sales-return',
  '/purchase-return',
  '/packaging',
  '/license-holder',
  '/settings',
  '/accounts',
  '/stock-places',
];

/// One router per signed-in user, so a cashier never inherits the
/// previous user's screen stack. Routes the role can't open redirect home.
final appRouterProvider = Provider<GoRouter>((ref) {
  final role = ref.watch(currentUserProvider.select((u) => u?.role)) ?? UserRole.cashier;
  final router = buildAppRouter(role);
  ref.onDispose(router.dispose);
  return router;
});

GoRouter buildAppRouter(UserRole role) => GoRouter(
  initialLocation: Permissions.homeRoute(role),
  redirect: (context, state) {
    final path = state.uri.path;
    return Permissions.canOpen(role, path) ? null : Permissions.homeRoute(role);
  },
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(path: '/dashboard', builder: (context, state) => const DashboardScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/sales', builder: (context, state) => const SalesBillingScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/purchase', builder: (context, state) => const PurchaseBillScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/supplier', builder: (context, state) => const SupplierMasterScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/material', builder: (context, state) => const MaterialMasterScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/category', builder: (context, state) => const CategoryMasterScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/manufacturer', builder: (context, state) => const ManufacturerMasterScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/masters', builder: (context, state) => const AllMastersScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/inventory', builder: (context, state) => const InventoryScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/reports', builder: (context, state) => const ReportsScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/brandwise-report', builder: (context, state) => const BrandwiseReportScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/sync', builder: (context, state) => const SyncCenterScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/sales-return', builder: (context, state) => const SalesReturnScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/purchase-return', builder: (context, state) => const PurchaseReturnScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/packaging', builder: (context, state) => const PackagingMasterScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/license-holder', builder: (context, state) => const LicenseHolderMasterScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/settings', builder: (context, state) => const SettingsScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/accounts', builder: (context, state) => const AccountsScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/stock-places', builder: (context, state) => const StockPlacesScreen()),
        ]),
      ],
    ),
  ],
);
