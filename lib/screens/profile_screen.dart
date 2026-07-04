import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
final nameController = TextEditingController();
final ageController = TextEditingController();
final heightController = TextEditingController();
final weightController = TextEditingController();
final goalController = TextEditingController();

double bmi = 0;

String bmiStatus = "Unknown";

@override
void initState() {
super.initState();
loadProfile();
}

Future<void> loadProfile() async {
final prefs = await SharedPreferences.getInstance();

nameController.text = prefs.getString("name") ?? "";
ageController.text = prefs.getString("age") ?? "";
heightController.text = prefs.getString("height") ?? "";
weightController.text = prefs.getString("weight") ?? "";
goalController.text = prefs.getString("goal") ?? "";

calculateBMI();

setState(() {});
}

void calculateBMI() {
double height =
double.tryParse(heightController.text) ?? 0;

double weight =
double.tryParse(weightController.text) ?? 0;

if (height == 0 || weight == 0) {
bmi = 0;
bmiStatus = "Unknown";
return;
}

bmi = weight / ((height / 100) * (height / 100));

if (bmi < 18.5) {
bmiStatus = "Underweight";
} else if (bmi < 25) {
bmiStatus = "Normal";
} else if (bmi < 30) {
bmiStatus = "Overweight";
} else {
bmiStatus = "Obese";
}
}

Future<void> saveProfile() async {
final prefs = await SharedPreferences.getInstance();

await prefs.setString("name", nameController.text);
await prefs.setString("age", ageController.text);
await prefs.setString("height", heightController.text);
await prefs.setString("weight", weightController.text);
await prefs.setString("goal", goalController.text);

calculateBMI();

setState(() {});

ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text("Profile Saved Successfully"),
),
);
}

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: const Color(0xffF6F8FB),

appBar: AppBar(
elevation: 0,
centerTitle: true,
title: const Text("My Profile 👤"),
),

body: SingleChildScrollView(
padding: const EdgeInsets.all(20),

child: Column(
children: [

CircleAvatar(
radius: 55,
backgroundColor: Colors.green.shade100,
child: const Icon(
Icons.person,
size: 60,
color: Colors.green,
),
),

const SizedBox(height: 15),

Text(
nameController.text.isEmpty
? "Fitness User"
: nameController.text,
style: const TextStyle(
fontSize: 24,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 5),

Text(
goalController.text.isEmpty
? "Stay Healthy 💪"
: goalController.text,
style: const TextStyle(
color: Colors.grey,
fontSize: 16,
),
),

const SizedBox(height: 30),

Container(
padding: const EdgeInsets.all(18),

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

child: Row(
mainAxisAlignment:
MainAxisAlignment.spaceAround,

children: [

Column(
children: [

const Text(
"BMI",
style: TextStyle(
color: Colors.grey,
),
),

const SizedBox(height: 8),

Text(
bmi == 0
? "--"
: bmi.toStringAsFixed(1),
style: const TextStyle(
fontWeight: FontWeight.bold,
fontSize: 22,
),
),
],
),

Container(
width: 1,
height: 55,
color: Colors.grey.shade300,
),

Column(
children: [

const Text(
"Status",
style: TextStyle(
color: Colors.grey,
),
),

const SizedBox(height: 8),

Text(
bmiStatus,
style: const TextStyle(
color: Colors.green,
fontWeight: FontWeight.bold,
fontSize: 18,
),
),
],
),
],
),
),

const SizedBox(height: 30),

  buildField(
    nameController,
    "Name",
    Icons.person,
  ),

  buildField(
    ageController,
    "Age",
    Icons.calendar_today,
  ),

  buildField(
    heightController,
    "Height (cm)",
    Icons.height,
  ),

  buildField(
    weightController,
    "Weight (kg)",
    Icons.monitor_weight,
  ),

  buildField(
    goalController,
    "Fitness Goal",
    Icons.flag,
  ),

  const SizedBox(height: 25),

  SizedBox(
    width: double.infinity,
    height: 55,
    child: ElevatedButton.icon(
      onPressed: saveProfile,
      icon: const Icon(Icons.save),
      label: const Text(
        "Save Profile",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    ),
  ),

  const SizedBox(height: 25),

  Container(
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
    child: Column(
      children: [
        const Icon(
          Icons.emoji_events,
          color: Colors.white,
          size: 45,
        ),
        const SizedBox(height: 12),
        const Text(
          "Stay Consistent!",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          goalController.text.isEmpty
              ? "Set your fitness goal and achieve it one workout at a time."
              : "Goal: ${goalController.text}",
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
);
}

Widget buildField(
    TextEditingController controller,
    String label,
    IconData icon,
    ) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: TextField(
      controller: controller,
      keyboardType: label == "Name" || label == "Fitness Goal"
          ? TextInputType.text
          : TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(
            color: Colors.grey.shade300,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(
            color: Colors.green,
            width: 2,
          ),
        ),
      ),
    ),
  );
}
}