import 'package:flutter/material.dart';

void main() => runApp(const GunjonApp());

const kGreen = Color(0xFF1ED760);
const kBlack = Color(0xFF121212);
const kCard = Color(0xFF282828);

class GunjonApp extends StatelessWidget {
  const GunjonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gunjon',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: kBlack,
        colorScheme: const ColorScheme.dark(primary: kGreen),
        useMaterial3: true,
      ),
      home: const Shell(),
    );
  }
}

class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int _tab = 0;
  bool _playing = false;

  static const _pages = <Widget>[
    Center(child: Text('Home')),
    Center(child: Text('Search')),
    Center(child: Text('Your Library')),
    Center(child: Text('Premium')),
    Center(child: Text('Create')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _pages[_tab]),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _miniPlayer(),
          NavigationBar(
            backgroundColor: kBlack,
            indicatorColor: Colors.transparent,
            selectedIndex: _tab,
            onDestinationSelected: (i) => setState(() => _tab = i),
            destinations: const [
              NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
              NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
              NavigationDestination(icon: Icon(Icons.library_music_outlined), selectedIcon: Icon(Icons.library_music), label: 'Your Library'),
              NavigationDestination(icon: Icon(Icons.workspace_premium_outlined), label: 'Premium'),
              NavigationDestination(icon: Icon(Icons.add), label: 'Create'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniPlayer() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFF5C1111),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: kCard, borderRadius: BorderRadius.circular(4)),
            child: const Icon(Icons.music_note),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Matir Roud', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('Aftermath Bangladesh', style: TextStyle(color: Colors.white70, fontSize: 13)),
              ],
            ),
          ),
          IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () {}),
          IconButton(
            icon: Icon(_playing ? Icons.pause : Icons.play_arrow),
            onPressed: () => setState(() => _playing = !_playing),
          ),
        ],
      ),
    );
  }
}
