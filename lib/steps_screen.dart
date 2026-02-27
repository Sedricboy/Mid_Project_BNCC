import 'package:flutter/material.dart';
import 'data_store.dart';

class StepsScreen extends StatefulWidget {
  const StepsScreen({super.key});

  @override
 State<StepsScreen> createState() => _StepsScreenState();
}

class _StepsScreenState extends State<StepsScreen> {

  String getCategory(int steps) {
    if (steps < 4000) return "Bad";
    if (steps <= 8000) return "Average";
    return "Good";
  }

  void addData() {
    TextEditingController dateController = TextEditingController();
    TextEditingController stepController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Steps"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: dateController,
              decoration: const InputDecoration(labelText: "Date"),
            ),
            TextField(
              controller: stepController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Steps"),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {

              String date = dateController.text;
              int steps = int.parse(stepController.text);

              // Validasi 1 hari 1 data
              if (DataStore.stepsList.any((e) => e.date == date)) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Data already exists")),
                );
                return;
              }

              setState(() {
                DataStore.stepsList.add(StepData(date, steps));
              });

              Navigator.pop(context);
            },
            child: const Text("Save"),
          )
        ],
      ),
    );
  }

  void editData(int index) {

    TextEditingController stepController =
        TextEditingController(text: DataStore.stepsList[index].steps.toString());

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Steps"),
        content: TextField(
          controller: stepController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: "Steps"),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {

              int newSteps = int.parse(stepController.text);

              setState(() {
                DataStore.stepsList[index].steps = newSteps;
              });

              Navigator.pop(context);
            },
            child: const Text("Update"),
          )
        ],
      ),
    );
  }

  void deleteData(int index) {
    setState(() {
      DataStore.stepsList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Steps Tracker"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: addData,
        child: const Icon(Icons.add),
      ),

      body: DataStore.stepsList.isEmpty
          ? const Center(
              child: Text(
                "No data yet\nPress + to add steps",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: DataStore.stepsList.length,
              itemBuilder: (_, index) {

                final data = DataStore.stepsList[index];

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: const Icon(Icons.directions_walk),
                    title: Text("${data.steps} steps"),
                    subtitle: Text("${data.date} - ${getCategory(data.steps)}"),

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => editData(index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => deleteData(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}