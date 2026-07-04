import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../models/workout_model.dart';
import '../services/storage_service.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
final StorageService storage = StorageService();

List<WorkoutModel> workouts = [];

bool loading = true;

@override
void initState() {
super.initState();
loadData();
}

Future<void> loadData() async {
workouts = await storage.getWorkouts();

setState(() {
loading = false;
});
}

@override
Widget build(BuildContext context) {
int totalCalories = 0;
int totalMinutes = 0;
int todayWorkout = 0;

final today = DateTime.now();

for (var workout in workouts) {
totalCalories += workout.calories;
totalMinutes += workout.duration;

if (workout.date.year == today.year &&
workout.date.month == today.month &&
workout.date.day == today.day) {
todayWorkout++;
}
}

double avgCalories =
workouts.isEmpty ? 0 : totalCalories / workouts.length;

double avgDuration =
workouts.isEmpty ? 0 : totalMinutes / workouts.length;

double weeklyProgress =
workouts.length >= 7 ? 1 : workouts.length / 7;

return Scaffold(
backgroundColor: const Color(0xffF6F8FB),

appBar: AppBar(
elevation: 0,
centerTitle: true,
title: const Text("Progress Tracker 📈"),
),

body: loading
? const Center(
child: CircularProgressIndicator(),
)
: RefreshIndicator(
onRefresh: loadData,

child: SingleChildScrollView(
physics: const AlwaysScrollableScrollPhysics(),

padding: const EdgeInsets.all(18),

child: Column(
children: [

buildCard(
"Total Workouts",
workouts.length.toString(),
Icons.fitness_center,
Colors.green,
),

const SizedBox(height: 15),

buildCard(
"Calories Burned",
"$totalCalories kcal",
Icons.local_fire_department,
Colors.orange,
),

const SizedBox(height: 15),

buildCard(
"Workout Time",
"$totalMinutes mins",
Icons.timer,
Colors.blue,
),

const SizedBox(height: 15),

buildCard(
"Today's Workouts",
"$todayWorkout",
Icons.today,
Colors.purple,
),

const SizedBox(height: 15),

buildCard(
"Average Calories",
"${avgCalories.toStringAsFixed(1)} kcal",
Icons.whatshot,
Colors.deepOrange,
),

const SizedBox(height: 15),

buildCard(
"Average Duration",
"${avgDuration.toStringAsFixed(1)} mins",
Icons.schedule,
Colors.teal,
),

const SizedBox(height: 30),

Container(
padding: const EdgeInsets.all(20),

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

child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,

children: [

const Text(
"Weekly Goal",
style: TextStyle(
fontSize: 20,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 15),

LinearProgressIndicator(
value: weeklyProgress,
minHeight: 12,
borderRadius:
BorderRadius.circular(20),
),

const SizedBox(height: 12),

Text(
"${(weeklyProgress * 100).toInt()}% Completed",
style: const TextStyle(
fontWeight: FontWeight.bold,
),
),
],
),
),

const SizedBox(height: 30),

const Text(
"Workout Statistics",
style: TextStyle(
fontSize: 22,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 25),

SizedBox(
height: 280,

child: PieChart(
PieChartData(

centerSpaceRadius: 50,

sectionsSpace: 4,

sections: [                             PieChartSectionData(
  value: totalCalories == 0
      ? 1
      : totalCalories.toDouble(),
  color: Colors.orange,
  title: "Calories",
  radius: 75,
  titleStyle: const TextStyle(
    color: Colors.white,
    fontWeight: FontWeight.bold,
    fontSize: 12,
  ),
),

  PieChartSectionData(
    value: totalMinutes == 0
        ? 1
        : totalMinutes.toDouble(),
    color: Colors.blue,
    title: "Minutes",
    radius: 75,
    titleStyle: const TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: 12,
    ),
  ),

  PieChartSectionData(
    value: workouts.isEmpty
        ? 1
        : workouts.length.toDouble(),
    color: Colors.green,
    title: "Workouts",
    radius: 75,
    titleStyle: const TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: 12,
    ),
  ),
],
),
),
),

  const SizedBox(height: 35),

  Container(
    width: double.infinity,
    padding: const EdgeInsets.all(22),

    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [
          Colors.green,
          Colors.teal,
        ],
      ),
      borderRadius: BorderRadius.circular(20),
    ),

    child: Column(
      children: [

        const Icon(
          Icons.emoji_events,
          color: Colors.white,
          size: 50,
        ),

        const SizedBox(height: 15),

        const Text(
          "Excellent Progress!",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        Text(
          workouts.isEmpty
              ? "Start your fitness journey by adding your first workout."
              : "You've completed ${workouts.length} workouts and burned $totalCalories calories.",
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),
      ],
    ),
  ),

  const SizedBox(height: 40),
],
),
),
),
);
}

Widget buildCard(
    String title,
    String value,
    IconData icon,
    Color color,
    ) {
  return Container(
    padding: const EdgeInsets.all(18),

    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.shade300,
          blurRadius: 8,
          offset: const Offset(0, 3),
        ),
      ],
    ),

    child: Row(
      children: [

        CircleAvatar(
          radius: 28,
          backgroundColor: color.withOpacity(.15),
          child: Icon(
            icon,
            color: color,
          ),
        ),

        const SizedBox(width: 18),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                title,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
}