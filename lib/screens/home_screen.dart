import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/workout_model.dart';
import '../services/storage_service.dart';
import 'add_workout_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

final StorageService storage = StorageService();

List<WorkoutModel> workouts = [];

String name = "User";

int water = 0;

double bmi = 0;

int totalCalories = 0;

int totalMinutes = 0;

@override
void initState() {
super.initState();
loadData();
}

Future<void> loadData() async {

workouts = await storage.getWorkouts();

final profile = await storage.getProfile();

name = profile["name"] ?? "User";

water = await storage.getWater();

double height =
double.tryParse(profile["height"] ?? "0") ?? 0;

double weight =
double.tryParse(profile["weight"] ?? "0") ?? 0;

if (height > 0) {
bmi = weight / ((height / 100) * (height / 100));
}

totalCalories = 0;
totalMinutes = 0;

for (var w in workouts) {
totalCalories += w.calories;
totalMinutes += w.duration;
}

setState(() {});
}

String greeting() {

int hour = DateTime.now().hour;

if (hour < 12) {
return "Good Morning ☀";
}

if (hour < 17) {
return "Good Afternoon 🌤";
}

return "Good Evening 🌙";
}

@override
Widget build(BuildContext context) {

return Scaffold(

backgroundColor: const Color(0xffF6F8FB),

body: RefreshIndicator(

onRefresh: loadData,

child: SingleChildScrollView(

physics: const AlwaysScrollableScrollPhysics(),

child: Column(

children: [

Container(

width: double.infinity,

padding: const EdgeInsets.only(
left: 20,
right: 20,
top: 60,
bottom: 30,
),

decoration: const BoxDecoration(

gradient: LinearGradient(

colors: [
Color(0xff4CAF50),
Color(0xff2E7D32),
],

begin: Alignment.topLeft,

end: Alignment.bottomRight,
),

borderRadius: BorderRadius.only(

bottomLeft: Radius.circular(35),

bottomRight: Radius.circular(35),
),
),

child: Column(

crossAxisAlignment:
CrossAxisAlignment.start,

children: [

Row(

children: [

const CircleAvatar(

radius: 28,

backgroundColor: Colors.white,

child: Icon(
Icons.person,
color: Colors.green,
size: 30,
),
),

const SizedBox(width: 15),

Expanded(

child: Column(

crossAxisAlignment:
CrossAxisAlignment.start,

children: [

Text(

greeting(),

style: const TextStyle(

color: Colors.white70,

fontSize: 16,
),
),

Text(

name,

style: const TextStyle(

color: Colors.white,

fontWeight: FontWeight.bold,

fontSize: 24,
),
),
],
),
)
],
),

const SizedBox(height: 25),

Text(

DateFormat(
"EEEE, dd MMMM yyyy",
).format(DateTime.now()),

style: const TextStyle(

color: Colors.white,

fontSize: 16,
),
),

const SizedBox(height: 20),

const Text(

"Today's Fitness Summary",

style: TextStyle(

color: Colors.white,

fontWeight: FontWeight.bold,

fontSize: 22,
),
),
],
),
),

const SizedBox(height: 20),

Padding(
padding: const EdgeInsets.symmetric(horizontal: 16),

child: GridView.count(
shrinkWrap: true,
physics: const NeverScrollableScrollPhysics(),

crossAxisCount: 2,

crossAxisSpacing: 15,
mainAxisSpacing: 15,

childAspectRatio: 1.25,

children: [

_buildCard(
title: "Calories",
value: "$totalCalories kcal",
icon: Icons.local_fire_department,
color: Colors.orange,
),

_buildCard(
title: "Workouts",
value: "${workouts.length}",
icon: Icons.fitness_center,
color: Colors.green,
),

_buildCard(
title: "Workout Time",
value: "$totalMinutes mins",
icon: Icons.timer,
color: Colors.blue,
),

_buildCard(
title: "Water",
value: "$water / 8 Glasses",
icon: Icons.water_drop,
color: Colors.cyan,
),

_buildCard(
title: "BMI",
value: bmi == 0
? "--"
: bmi.toStringAsFixed(1),
icon: Icons.monitor_weight,
color: Colors.purple,
),

_buildCard(
title: "Today's Goal",
value: workouts.length >= 1
? "Completed ✅"
: "Pending",
icon: Icons.flag,
color: Colors.red,
),

],
),
),

const SizedBox(height: 30),

Padding(
padding: const EdgeInsets.symmetric(horizontal: 20),

child: Row(

mainAxisAlignment:
MainAxisAlignment.spaceBetween,

children: [

const Text(
"Recent Workouts",
style: TextStyle(
fontSize: 22,
fontWeight: FontWeight.bold,
),
),

Text(
"${workouts.length} Total",
style: const TextStyle(
color: Colors.grey,
),
),
],
),
),

const SizedBox(height: 15),

  if (workouts.isEmpty)
    Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        children: const [
          Icon(
            Icons.fitness_center,
            size: 80,
            color: Colors.grey,
          ),
          SizedBox(height: 15),
          Text(
            "No workouts added yet!",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Tap the + button to add your first workout.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    )
  else
    ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: workouts.length > 5 ? 5 : workouts.length,
      itemBuilder: (context, index) {
        final workout = workouts[index];

        return Card(
          margin: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.green.shade100,
              child: const Icon(
                Icons.fitness_center,
                color: Colors.green,
              ),
            ),
            title: Text(
              workout.name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              "${workout.category} • ${workout.duration} mins",
            ),
            trailing: Text(
              "${workout.calories} kcal",
              style: const TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    ),

  const SizedBox(height: 30),

  Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Colors.green,
            Colors.teal,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.emoji_events,
            color: Colors.white,
            size: 45,
          ),
          SizedBox(height: 12),
          Text(
            "Keep Going!",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "Every workout brings you one step closer to your fitness goal.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
            ),
          ),
        ],
      ),
    ),
  ),

  const SizedBox(height: 100),
],
),
),
),
  floatingActionButton: FloatingActionButton(
    backgroundColor: Colors.green,
    child: const Icon(Icons.add),
    onPressed: () async {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const AddWorkoutScreen(),
        ),
      );

      loadData();
    },
  ),
);
}

Widget _buildCard({
  required String title,
  required String value,
  required IconData icon,
  required Color color,
}) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.shade300,
          blurRadius: 8,
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(.15),
            child: Icon(
              icon,
              color: color,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    ),
  );
}
}