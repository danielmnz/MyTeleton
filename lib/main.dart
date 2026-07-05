import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
// import 'package:myteleton/authgate.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:myteleton/firebase_options.dart';
import 'package:myteleton/ui/screens/splash_screen.dart';
import 'package:myteleton/ui/theme/theme.dart';
import 'package:myteleton/ui/theme/util.dart';
import 'package:myteleton/ui/widgets/connectivity_banner.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('es_ES', null);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = createTextTheme(context, "Inter", "ADLaM Display");

    MaterialTheme theme = MaterialTheme(textTheme);

    return MaterialApp(
      title: 'MyVolunteer',
      debugShowCheckedModeBanner: false,

      theme: theme.light(),

      home: const SplashScreen(),
      builder: (context, child) {
        return ConnectivityBanner(child: child!);
      },
    );
  }
}
