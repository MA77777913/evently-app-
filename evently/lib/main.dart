import 'package:evently/core/add_event_screen/add_event_screen.dart';
import 'package:evently/core/main_layout/main_layout.dart';
import 'package:evently/core/tabs/profile_tab/profile_tab.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/logic_event_provider.dart';
import 'package:evently/provider/event_provider.dart';
import 'package:evently/provider/localizations_provider.dart';
import 'package:evently/provider/them_provider.dart';
import 'package:evently/utlis/app_routes.dart';
import 'package:evently/utlis/app_them.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/details_event/details_event.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  print('Firebase initialized');
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeProvider>(create: (_) => ThemeProvider()),
        ChangeNotifierProvider<LocalizationsProvider>(create: (_) => LocalizationsProvider()),
        ChangeNotifierProvider<HomeProvider>(create: (_) => HomeProvider()),
        ChangeNotifierProvider<EventProvider>(create: (_) => EventProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final localizationProvider = context.watch<LocalizationsProvider>();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(localizationProvider.currentLang),
      title: 'evently',
      darkTheme: AppThem.darkThem,
      theme: AppThem.lightThem,
      themeMode: themeProvider.themeMode,
      initialRoute: AppRoutes.mainLayout,
      routes: {
        AppRoutes.mainLayout:(_)=> MainLayout(),
        AppRoutes.proFile:(_)=> ProfileTab(),
        AppRoutes.addEvent:(_)=> AddEventScreen(),
        AppRoutes.details:(_)=> DetailsEvent(),
      },
    );
  }
}
