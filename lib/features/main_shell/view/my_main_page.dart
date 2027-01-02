import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/widgets/app_bottom_nav_bar.dart';
import '../../cart/view/cart_view.dart';
import '../../categories/view/categories_view.dart';
import '../../home/view/home_view.dart';
import '../../orders/view/orders_view.dart';
import '../../profile/view/profile_view.dart';
import '../view_model/main_shell_viewmodel.dart';

/// Unified main shell hosting all 5 primary tabs (Home, Categories, Cart,
/// My Orders, Profile) with smooth directional tab transitions and an animated
/// bottom navigation bar.
class MyMainPage extends StatelessWidget {
  const MyMainPage({
    super.key,
    this.initialIndex,
  });

  final int? initialIndex;

  static const List<Widget> _pages = <Widget>[
    HomeView(key: ValueKey<int>(0)),
    CategoriesView(key: ValueKey<int>(1)),
    CartView(key: ValueKey<int>(2)),
    OrdersView(key: ValueKey<int>(3)),
    ProfileView(key: ValueKey<int>(4)),
  ];

  @override
  Widget build(BuildContext context) {
    final shellVm = context.watch<MainShellViewModel>();
    final currentIndex = shellVm.currentIndex;
    final movingForward = shellVm.isMovingForward;

    return PopScope(
      canPop: currentIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && currentIndex != 0) {
          context.read<MainShellViewModel>().resetToHome();
        }
      },
      child: Scaffold(
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 280),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          transitionBuilder: (child, animation) {
            final isIncoming = child.key == ValueKey<int>(currentIndex);
            final beginOffset = isIncoming
                ? Offset(movingForward ? 0.045 : -0.045, 0)
                : Offset(movingForward ? -0.045 : 0.045, 0);

            return FadeTransition(
              opacity: CurvedAnimation(
                parent: animation,
                curve: Curves.easeOut,
              ),
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: beginOffset,
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            );
          },
          child: _pages[currentIndex],
        ),
        bottomNavigationBar: AppBottomNavBar(
          selectedIndex: currentIndex,
          onTap: (index) => context.read<MainShellViewModel>().setTab(index),
        ),
      ),
    );
  }
}
