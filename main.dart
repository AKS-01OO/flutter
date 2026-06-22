import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Color appColor = Colors.green;
  double textSize = 18;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: appColor.withOpacity(0.15),
        colorScheme: ColorScheme.fromSeed(
          seedColor: appColor,
        ),
      ),
      home: HomePage(
        appColor: appColor,
        textSize: textSize,
        onColorChanged: (color) {
          setState(() {
            appColor = color;
          });
        },
        onTextSizeChanged: (size) {
          setState(() {
            textSize = size;
          });
        },
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  final Color appColor;
  final double textSize;
  final Function(Color) onColorChanged;
  final Function(double) onTextSizeChanged;

  const HomePage({
    super.key,
    required this.appColor,
    required this.textSize,
    required this.onColorChanged,
    required this.onTextSizeChanged,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int counter = 0;
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: widget.appColor,
        title: const Text("Home"),
      ),

      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: widget.appColor),
              child: const Text(
                "Navigation Menu",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProfilePage(
                      textSize: widget.textSize,
                    ),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SettingsPage(
                      appColor: widget.appColor,
                      textSize: widget.textSize,
                      onColorChanged: widget.onColorChanged,
                      onTextSizeChanged: widget.onTextSizeChanged,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Counter Value",
              style: TextStyle(
                fontSize: widget.textSize + 6,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "$counter",
              style: TextStyle(fontSize: widget.textSize + 10),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() => counter++);
                  },
                  child: const Text("Add"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    setState(() => counter--);
                  },
                  child: const Text("Subtract"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    setState(() => counter = 0);
                  },
                  child: const Text("Reset"),
                ),
              ],
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() => selectedIndex = index);

          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProfilePage(
                  textSize: widget.textSize,
                ),
              ),
            );
          }

          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => SettingsPage(
                  appColor: widget.appColor,
                  textSize: widget.textSize,
                  onColorChanged: widget.onColorChanged,
                  onTextSizeChanged: widget.onTextSizeChanged,
                ),
              ),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  final double textSize;

  const ProfilePage({
    super.key,
    required this.textSize,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Text(
            '''
Welcome to our website. We are dedicated to providing users with a simple and engaging digital experience. Our platform focuses on delivering useful information and interactive features for everyone.

Our mission is to make technology accessible and easy to understand. We continuously improve our services by listening to user feedback and adopting modern development practices.

Thank you for visiting our website. We value your support and look forward to providing new features and improvements that enhance your experience.
''',
            style: TextStyle(fontSize: textSize),
          ),
        ),
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  final Color appColor;
  final double textSize;
  final Function(Color) onColorChanged;
  final Function(double) onTextSizeChanged;

  const SettingsPage({
    super.key,
    required this.appColor,
    required this.textSize,
    required this.onColorChanged,
    required this.onTextSizeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Change Background Color",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                ElevatedButton(
                  onPressed: () => onColorChanged(Colors.green),
                  child: const Text("Green"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => onColorChanged(Colors.blue),
                  child: const Text("Blue"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => onColorChanged(Colors.orange),
                  child: const Text("Orange"),
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              "Text Size",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    onTextSizeChanged(textSize - 2);
                  },
                  child: const Text("-"),
                ),
                const SizedBox(width: 15),
                Text(
                  textSize.toStringAsFixed(0),
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(width: 15),
                ElevatedButton(
                  onPressed: () {
                    onTextSizeChanged(textSize + 2);
                  },
                  child: const Text("+"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}