import 'package:flutter/material.dart';
import '../models/workout_model.dart';
import '../services/storage_service.dart';
import 'add_workout_screen.dart';

class WorkoutScreen extends StatefulWidget {
  const WorkoutScreen({super.key});

  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {

  final StorageService storage = StorageService();

  List<WorkoutModel> workouts = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    workouts = await storage.getWorkouts();
    setState(() {});
  }

  void deleteWorkout(int index) async {
    workouts.removeAt(index);
    await storage.saveWorkouts(workouts);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("My Workouts 💪"),
      ),

      body: workouts.isEmpty
          ? const Center(
        child: Text(
          "No workouts added yet!",
          style: TextStyle(fontSize: 18),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: workouts.length,
        itemBuilder: (context, index) {

          final workout = workouts[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            elevation: 4,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.green.shade100,
                child: const Icon(
                  Icons.fitness_center,
                  color: Colors.green,
                ),
              ),

              title: Text(workout.name),

              subtitle: Text(
                "${workout.category}\n${workout.duration} mins • ${workout.calories} kcal",
              ),

              isThreeLine: true,

              trailing: IconButton(
                icon: const Icon(
                  Icons.delete,
                  color: Colors.red,
                ),
                onPressed: () {
                  deleteWorkout(index);
                },
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {

          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddWorkoutScreen(),
            ),
          );

          loadData();
        },

        child: const Icon(Icons.add),
      ),
    );
  }
}