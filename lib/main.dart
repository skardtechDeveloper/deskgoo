import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ticketing_system/app/modeuls/support/controller/support_controller.dart';
import 'package:ticketing_system/app/modeuls/transaction/controller/transaction_controller.dart';
import 'package:ticketing_system/app/modeuls/video/controller/video_controller.dart';

import 'app/routes/app_route.dart';
import 'app/themes/app_theme.dart';
import 'app/utils/bottom_navigation/controller/bottom_navigation_controller.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final ValueNotifier<ThemeMode> _notifier = ValueNotifier(ThemeMode.light);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: _notifier,
      builder: (_, mode, _) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider(
              create: (context) => BottomNavigationProvider(),
            ),
            ChangeNotifierProvider(
              create: (context) => SupportController(),
            ),
            ChangeNotifierProvider(
              create: (context) => VideoController(),
            ),
            ChangeNotifierProvider(
              create: (context) => TransactionController(),
            ),
          ],
          child: Builder(
            builder: (BuildContext context) {
              return MaterialApp.router(
                title: 'Flutter Demo',
                debugShowCheckedModeBanner: false,
                // themeMode: themeChangeController.themeMode,
                themeMode: ThemeMode.system,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                routerConfig: appRouter,
              );
            },
          ),
        );
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
