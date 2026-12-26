import 'package:flutter_templet/injection_container.dart' as di;
import 'package:flutter_templet/injection_container.dart';
import 'package:flutter_templet/src/config/localization/language/languages.dart';
import 'package:flutter_templet/src/core/utils/app_colors.dart';
import 'package:flutter_templet/src/core/utils/app_strings.dart';
import 'package:flutter_templet/src/core/utils/extension_navigator.dart';
import 'package:flutter_templet/src/data/auth/presentation/cubit/login_cubit.dart';
import 'package:flutter_templet/src/view/auth/main_auth_page.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Adjust this path to where you save the file.
import 'app_nav_bar.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedPageIndex = 0;

  void _onItemTapped(int index) {
    final token = di.sl<SharedPreferences>().getString(AppStrings.token);
    final isGuest =
        di.sl<SharedPreferences>().getBool(AppStrings.isGuest) ?? true;

    if ((token == null || isGuest == true) && index == 3) {
      context.push(
        BlocProvider(
          create: (context) => LoginCubit(sl()),
          child: MainAuthPage(isGuest: true),
        ),
      );
      return;
    }
    HapticFeedback.lightImpact();
    setState(() => _selectedPageIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final loc = Languages.of(context)!;

    // Placeholders: replace each one with the real page.
    final List<Widget> pages = [
      // MultiBlocProvider(
      //   providers: [
      //     BlocProvider(create: (context) => DashboardCubit(sl())),
      //     BlocProvider(create: (context) => context.read<CartCubit>()),
      //   ],
      //   child: DashboardPage(onNavigateToTab: _onItemTapped),
      // ),
      // BlocProvider(create: (context) => MenuCubit(sl()), child: MainMenuPage()),
      Center(child: Text(loc.menu)),
      Center(child: Text(loc.orders)),
      Center(child: Text(loc.account)),
    ];

    return Scaffold(
      body: Stack(
        children: [
          IndexedStack(index: _selectedPageIndex, children: pages),

          // BlocBuilder<CartCubit, CartState>(
          //   builder: (context, state) {
          //     if (state is CartSuccess) {
          //       if (context.read<CartCubit>().cart!.itemCount == 0) {
          //         return Container();
          //       } else {
          //         return Positioned(
          //           bottom: 10,
          //           child: Container(
          //             color: AppColors.primary,
          //             child: Text(
          //               context.read<CartCubit>().cart!.itemCount.toString(),
          //             ),
          //           ),
          //         );
          //       }
          //     }
          //     return Container();
            // },
          // ),
        ],
      ),
      bottomNavigationBar: AppNavBar(
        selectedIndex: _selectedPageIndex,
        onSelected: (index) => _onItemTapped(index),
      ),
    );
  }
}
