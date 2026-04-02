import 'package:ecomm/features/shared/enums/home_tab_enums.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final providerOfHomeTab =
    NotifierProvider.autoDispose<HomeTabNotifier, HomeTabEnums>(
      HomeTabNotifier.new,
    );

class HomeTabNotifier extends Notifier<HomeTabEnums> {
  @override
  HomeTabEnums build() => HomeTabEnums.home;

  void updateTab(HomeTabEnums value) => state = value;

  void currentTab() => state;
}
