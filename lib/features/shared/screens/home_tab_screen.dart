import 'package:ecomm/core/theme/app_colors.dart';
import 'package:ecomm/core/widgets/login_required_dialog.dart';
import 'package:ecomm/features/auth/presentation/provider/auth_notifier.dart';
import 'package:ecomm/features/shared/enums/home_tab_enums.dart';
import 'package:ecomm/features/shared/providers/home_tab_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeTabScreen extends ConsumerStatefulWidget {
  const HomeTabScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomeTabScreenState();
}

class _HomeTabScreenState extends ConsumerState<HomeTabScreen> {
  @override
  Widget build(BuildContext context) {
    final currentScreen = ref.watch(providerOfHomeTab).screen;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) {
                  final offsetAnimation = Tween<Offset>(
                    begin: const Offset(0.1, 0),
                    end: Offset.zero,
                  ).animate(animation);

                  return SlideTransition(
                    position: offsetAnimation,
                    child: FadeTransition(opacity: animation, child: child),
                  );
                },
                child: Padding(
                  key: ValueKey(currentScreen.runtimeType),
                  padding: EdgeInsets.zero,
                  child: currentScreen,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    final selectedTab = ref.watch(providerOfHomeTab);
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10.spMin),
      decoration: BoxDecoration(color: Theme.of(context).colorScheme.surface),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          ...List.generate(HomeTabEnums.values.length, (i) {
            final isSelected = selectedTab == HomeTabEnums.values[i];
            final currentTab = HomeTabEnums.values[i];
            return GestureDetector(
              onTap: () => _handleOnPressed(currentTab),
              behavior: HitTestBehavior.translucent,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    currentTab.icon,
                    color: isSelected ? AppColors.primary : AppColors.iconMuted,
                    size: 22,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    currentTab.title,
                    style: TextStyle(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.iconMuted,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  /// Handles bottom navigation tab press with auth guard.
  ///
  /// Switches to [currentTab] directly if it's [HomeTabEnums.home].
  /// For all other tabs, checks if the user is authenticated —
  /// shows [LoginRequiredDialog] if not, otherwise switches the tab.
  void _handleOnPressed(HomeTabEnums currentTab) {
    if (currentTab == HomeTabEnums.home) {
      ref.read(providerOfHomeTab.notifier).updateTab(currentTab);
    } else {
      final userId = ref.read(authNotifierProvider).cachedUserId;
      if (userId == null) {
        LoginRequiredDialog.show(context);
      } else {
        ref.read(providerOfHomeTab.notifier).updateTab(currentTab);
      }
    }
  }
}
