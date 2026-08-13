import 'package:flutter/material.dart';
import 'package:news/core/provider/lang_provider.dart';
import 'package:news/core/provider/provider_theme.dart';
import 'package:news/core/screen/home_screen.dart';
import 'package:news/l10n/app_localizations.dart';
import 'package:news/utils/app_routes.dart';
import 'package:news/utils/app_theme.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<ProviderTheme>(create: (_) => ProviderTheme()),
        ChangeNotifierProvider<LangProvider>(create: (_) => LangProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ProviderTheme>();
    final lang = context.watch<LangProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales:AppLocalizations.supportedLocales,
      locale: Locale(lang.currentLang),
      title: "newsApp",
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode:theme.themeMode ,
      initialRoute: AppRoutes.homeScreen,
      routes: {AppRoutes.homeScreen: (_) => HomeScreen()},
    );
  }
}
