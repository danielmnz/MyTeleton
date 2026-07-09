import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
// import 'package:myteleton/authgate.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:myteleton/firebase_options.dart';
import 'package:myteleton/ui/screens/splash_screen.dart';
import 'package:myteleton/ui/theme/theme.dart';
import 'package:myteleton/ui/theme/util.dart';
import 'package:myteleton/ui/widgets/connectivity_banner.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:myteleton/l10n/app_localizations.dart';
import 'package:myteleton/core/locale_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('es_ES', null);
  await initializeDateFormatting('en_US', null);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await localeController.cargarGuardado();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = createTextTheme(context, "Inter", "ADLaM Display");

    MaterialTheme theme = MaterialTheme(textTheme);

    return ValueListenableBuilder<Locale>(
      valueListenable: localeController,
      builder: (context, locale, _) {
        return MaterialApp(
          title: 'MyVolunteer',
          debugShowCheckedModeBanner: false,
          theme: theme.light(),
          locale: locale,
          supportedLocales: const [Locale('es'), Locale('en')],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const SplashScreen(),
          builder: (context, child) => ConnectivityBanner(child: child!),
        );
      },
    );
  }
}
