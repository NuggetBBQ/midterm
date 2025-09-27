import 'package:flutter/material.dart';
import 'package:midterm_app/pages/P00_home_page.dart';
import 'package:midterm_app/pages/P01_createbill_page.dart';
import 'package:midterm_app/pages/P02_mysublist_page.dart';
import 'package:midterm_app/pages/P03_createsubbill_page.dart';
import 'package:midterm_app/pages/P04_blankpage.dart';
import 'package:midterm_app/pages/P05_blankpage.dart';
import 'package:midterm_app/pages/P11_SelectForm_page.dart';
import 'package:midterm_app/pages/P99_blankpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 18, 100, 59)
          ),
      ),
      initialRoute: '/00',
      routes: {
        '/00' : (context) => homepage(),
        '/01' : (context) => createbill(),
        '/02' : (context) => mysublist(),
        '/03' : (context) => const createsubbill(subscriptions: [],),
        '/04' : (context) => blankpage4(),
        '/05' : (context) => blankpage5(),
        '/99' : (context) => blankpage(),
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
