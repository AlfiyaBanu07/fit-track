import 'package:flutter/material.dart';

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  final heightController = TextEditingController();
  final weightController = TextEditingController();

  double bmi = 0;
  String result = "";
  String suggestion = "";
  Color resultColor = Colors.blue;

  void calculateBMI() {
    if (heightController.text.isEmpty || weightController.text.isEmpty) {
      return;
    }

    double height = double.parse(heightController.text) / 100;
    double weight = double.parse(weightController.text);

    bmi = weight / (height * height);

    if (bmi < 18.5) {
      result = "Underweight";
      suggestion = "Eat nutritious food and increase your calorie intake.";
      resultColor = Colors.orange;
    } else if (bmi < 25) {
      result = "Normal";
      suggestion = "Excellent! Maintain your healthy lifestyle.";
      resultColor = Colors.green;
    } else if (bmi < 30) {
      result = "Overweight";
      suggestion = "Exercise regularly and maintain a balanced diet.";
      resultColor = Colors.deepOrange;
    } else {
      result = "Obese";
      suggestion = "Consult a fitness trainer and follow a healthy routine.";
      resultColor = Colors.red;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BMI Calculator ⚖"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const Icon(
              Icons.monitor_weight,
              size: 90,
              color: Colors.green,
            ),

            const SizedBox(height: 20),

            TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Height (cm)",
                prefixIcon: const Icon(Icons.height),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Weight (kg)",
                prefixIcon: const Icon(Icons.monitor_weight),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton.icon(
                onPressed: calculateBMI,
                icon: const Icon(Icons.calculate),
                label: const Text(
                  "Calculate BMI",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),

            const SizedBox(height: 30),

            if (bmi > 0)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: resultColor.withOpacity(.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: resultColor),
                ),

                child: Column(
                  children: [

                    Text(
                      bmi.toStringAsFixed(1),
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: resultColor,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      result,
                      style: TextStyle(
                        fontSize: 22,
                        color: resultColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      suggestion,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}