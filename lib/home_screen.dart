import 'package:flutter/material.dart';
import 'steps_screen.dart';
import 'water_screen.dart';
import 'data_store.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int get totalSteps {
    int total = 0;
    for (var data in DataStore.stepsList) {
      total += data.steps;
    }
    return total;
  }

  double get totalWater {
    double total = 0;
    for (var data in DataStore.waterList) {
      total += data.liter;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Fitness Tracker"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const SizedBox(height: 20),

            const Text(
              "Summary",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(Icons.directions_walk, size: 40),
                title: const Text("Total Steps"),
                subtitle: Text("$totalSteps steps"),
              ),
            ),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: const Icon(Icons.water_drop, size: 40),
                title: const Text("Total Water"),
                subtitle: Text("${totalWater.toStringAsFixed(1)} L"),
              ),
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const StepsScreen(),
                  ),
                );
                setState(() {}); // refresh summary
              },
              child: const Text("Steps Tracker"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const WaterScreen(),
                  ),
                );
                setState(() {}); // refresh summary
              },
              child: const Text("Water Intake"),
            ),
          ],
        ),
      ),
    );
  }
}