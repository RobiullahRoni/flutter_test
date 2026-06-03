import 'package:flutter/material.dart';
import 'home_page.dart';
import 'about_page.dart';
import 'profile_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Object? get primarySwatch => null;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage1(),
      initialRoute: '/',
      routes: {
        '/home': (context) => HomePage(),
        '/about': (context) => AboutPage(),
        '/profile': (context) => ProfilePage(),
      },
      title: "My Flutter App",
      theme: ThemeData(appBarTheme: AppBarTheme(backgroundColor: Colors.blue)),
      darkTheme: ThemeData.dark(),
      navigatorKey: GlobalKey<NavigatorState>(),
      supportedLocales: [Locale('en', 'US'), Locale('es', 'ES')],
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return child!;
      },
    );
  }
}

class HomePage1 extends StatelessWidget {
  const HomePage1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Page 1')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, '/home');
          },
          child: Text('Go to Home Page'),
        ),
      ),
    );
  }
}
