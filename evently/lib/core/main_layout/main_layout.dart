import 'package:evently/core/tabs/favorite_tab/favorite_tab.dart';
import 'package:evently/core/tabs/home_tap/home_tab.dart';
import 'package:evently/core/tabs/map-tab/map_tab.dart';
import 'package:evently/core/tabs/profile_tab/profile_tab.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/utlis/app_routes.dart';
import 'package:flutter/material.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int currentIndex = 0;
   final List<Widget> tabs = [HomeTab(),MapTab(),FavoriteTab(),ProfileTab()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:tabs[currentIndex],
      floatingActionButton: FloatingActionButton(
        onPressed: () {
         Navigator.of(context).pushNamed(AppRoutes.addEvent);
        },
        backgroundColor: Theme.of(context).primaryColor,
        shape: const CircleBorder(
          side: BorderSide(color: Colors.white, width: 4),
        ),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: _BottomNav(
        currentIndex: currentIndex, onTab: (index) =>
          setState(() {
            currentIndex = index;
          })
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({required this.currentIndex, required this.onTab});

  final int currentIndex;
  final ValueChanged<int> onTab;

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: CircularNotchedRectangle(),
      notchMargin: 0,
      padding: EdgeInsets.zero,
      color: Theme
          .of(context)
          .primaryColor,
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTab,
        elevation: 0,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        selectedFontSize: 15,
        unselectedFontSize: 13,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700,),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w400,),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.transparent,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined),
            activeIcon: const Icon(Icons.home),
            label: AppLocalizations.of(context)!
                .home, // يمكنك استبدالها بـ localizations.home إذا كانت معرّفة
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.location_on_outlined),
            activeIcon: const Icon(Icons.location_on),
            label: AppLocalizations.of(context)!.map,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.favorite_outline),
            activeIcon: const Icon(Icons.favorite),
            label: AppLocalizations.of(context)!.favorites,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_outline),
            activeIcon: const Icon(Icons.person),
            label: AppLocalizations.of(context)!.profile,
          ),
        ],
      ),
    );
  }
}
