import 'package:evently/core/tabs/home_tap/events_list_view.dart';
import 'package:evently/utlis/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../provider/logic_event_provider.dart';
import '../../../provider/event_provider.dart';
import 'home_header.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    final homeProvider = context.read<HomeProvider>();

    _tabController = TabController(
      length: homeProvider.categories.length,
      vsync: this,
    );

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        context.read<EventProvider>().getEventsByCategory(
          homeProvider.categories[_tabController.index].name,
        );
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<EventProvider>().getEventsByCategory('All');
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = context.watch<HomeProvider>();

    final eventProvider = context.watch<EventProvider>();

    final isDark = Theme.of(context).brightness == Brightness.dark;

    final selectedImage = homeProvider.getSelectedImage(isDark);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeHeader(
              categories: homeProvider.categories,
              tabController: _tabController,
            ),

            Expanded(
              child: eventProvider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : TabBarView(
                    controller: _tabController,
                    children: [
                      for (final _ in homeProvider.categories)
                        EventsListView(
                          event: eventProvider.events,
                          emptyStateImage: selectedImage,
                        ),
                    ],
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
