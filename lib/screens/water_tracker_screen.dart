import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WaterTrackerScreen extends StatefulWidget {
  const WaterTrackerScreen({super.key});

  @override
  State<WaterTrackerScreen> createState() => _WaterTrackerScreenState();
}

class _WaterTrackerScreenState extends State<WaterTrackerScreen> {
  int glasses = 0;
  final int goal = 8;

  @override
  void initState() {
    super.initState();
    loadWater();
  }

  Future<void> loadWater() async {
    final prefs = await SharedPreferences.getInstance();
    glasses = prefs.getInt("water") ?? 0;
    setState(() {});
  }

  Future<void> saveWater() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt("water", glasses);
  }

  void addGlass() {
    if (glasses < goal) {
      setState(() {
        glasses++;
      });
      saveWater();
    }
  }

  void removeGlass() {
    if (glasses > 0) {
      setState(() {
        glasses--;
      });
      saveWater();
    }
  }

  @override
  Widget build(BuildContext context) {
    double progress = glasses / goal;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Water Tracker 💧"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const SizedBox(height: 20),

            Stack(
              alignment: Alignment.center,

              children: [

                SizedBox(
                  width: 220,
                  height: 220,

                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 15,
                    backgroundColor: Colors.grey.shade300,
                    color: Colors.blue,
                  ),
                ),

                Column(
                  children: [

                    const Icon(
                      Icons.water_drop,
                      size: 60,
                      color: Colors.blue,
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "$glasses / $goal",
                      style: const TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Text(
                      "Glasses",
                      style: TextStyle(fontSize: 18),
                    )
                  ],
                ),
              ],
            ),

            const SizedBox(height: 40),

            Text(
              "${(progress * 100).toInt()}% Completed",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Drink enough water to stay healthy.",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const Spacer(),

            Row(
              children: [

                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),

                    onPressed: removeGlass,

                    icon: const Icon(Icons.remove),

                    label: const Text("Remove"),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),

                    onPressed: addGlass,

                    icon: const Icon(Icons.add),

                    label: const Text("Add"),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}