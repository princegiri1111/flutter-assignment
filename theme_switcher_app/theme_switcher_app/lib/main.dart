import 'package:flutter/material.dart';
import 'screens/image_picker_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: isDark ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(title: const Text('Theme Switcher App')),
        body: AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          color: isDark ? Colors.black : Colors.white,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isDark ? Icons.dark_mode : Icons.light_mode,
                  color: isDark ? Colors.white : Colors.black,
                  size: 100,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      isDark = !isDark;
                    });
                  },
                  child: Text(
                    isDark ? 'Switch to Light Theme' : 'Switch to Dark Theme',
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ImagePickerPage(),
                      ),
                    );
                  },
                  child: const Text("Open Image Picker"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
