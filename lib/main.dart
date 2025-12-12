import 'package:cat_facts_app/api_catfact.dart';
import 'package:flutter/material.dart';
import 'catFact.dart';
import 'catfact_item.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cat Facts',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(


        colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyan),
        scaffoldBackgroundColor: Color(0xFFF6E86C),
      ),
      home: const MyHomePage(title: 'Cat Fact Page'),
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
  late Future<CatFact> _catfactFuture;

  @override
  void initState() {
    super.initState();
    _catfactFuture = fetchCatFact();
  }

  void _refreshCatFact() {
    setState(() {
      _catfactFuture = fetchCatFact();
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
        child: FutureBuilder<CatFact>(
          future: _catfactFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text("Error: ${snapshot.error}");
            } else if (snapshot.hasData) {
              return CatFactItem(item: snapshot.data!);
            } else {
              return const Text("No data available");
            }
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _refreshCatFact,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
