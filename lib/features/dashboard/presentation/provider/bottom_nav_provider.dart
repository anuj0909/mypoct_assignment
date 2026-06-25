import 'package:riverpod/riverpod.dart';
import '../../../../core/constants/humanoid_assets.dart';
import '../../data/models/bottom_nav_item_data.dart';

final bottomNavItemsProvider = Provider<List<BottomNavItemData>>((ref) {
  return const <BottomNavItemData>[
    BottomNavItemData(label: 'Home', iconAsset: HumanoidAssets.navHome),
    BottomNavItemData(
        label: 'Customers', iconAsset: HumanoidAssets.navCustomers),
    BottomNavItemData(label: 'Khata', iconAsset: HumanoidAssets.navKhata),
    BottomNavItemData(label: 'Orders', iconAsset: HumanoidAssets.navOrders),
  ];
});

final selectedNavIndexProvider = StateProvider<int>((ref) => 0);
