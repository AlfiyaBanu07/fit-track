import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool darkMode = false;

  @override
  void initState() {
    super.initState();
    loadTheme();
  }

  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    darkMode = prefs.getBool("darkMode") ?? false;
    setState(() {});
  }

  Future<void> saveTheme(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("darkMode", value);

    setState(() {
      darkMode = value;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Theme preference saved")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings ⚙️"),
      ),
      body: ListView(
        children: [
          SwitchListTile(
            value: darkMode,
            title: const Text("Dark Mode"),
            subtitle: const Text("Enable dark theme"),
            secondary: const Icon(Icons.dark_mode),
            onChanged: saveTheme,
          ),

          const Divider(),

          const ListTile(
            leading: Icon(Icons.info),
            title: Text("App Version"),
            subtitle: Text("1.0.0"),
          ),

          const Divider(),

          const ListTile(
            leading: Icon(Icons.favorite),
            title: Text("About FitTrack"),
            subtitle: Text(
              "FitTrack helps you monitor workouts, BMI, water intake and fitness progress.",
            ),
          ),
        ],
      ),
    );
  }
}