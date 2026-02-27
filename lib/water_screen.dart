import 'package:flutter/material.dart';
import 'data_store.dart';

class WaterScreen extends StatefulWidget {
  const WaterScreen({super.key});

  @override
  State<WaterScreen> createState() => _WaterScreenState();
}

class _WaterScreenState extends State<WaterScreen> {

  String getCategory(double liter) {
    if (liter < 1.5) return "Bad";
    if (liter <= 2) return "Average";
    return "Good";
  }

  void addData() {

    TextEditingController dateController = TextEditingController();
    TextEditingController literController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Water"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: dateController,
              decoration: const InputDecoration(labelText: "Date"),
            ),
            TextField(
              controller: literController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Liter"),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {

              String date = dateController.text;
              double liter = double.parse(literController.text);

              if (DataStore.waterList.any((e) => e.date == date)) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Data already exists")),
                );
                return;
              }

              setState(() {
                DataStore.waterList.add(WaterData(date, liter));
              });

              Navigator.pop(context);
            },
            child: const Text("Save"),
          )
        ],
      ),
    );
  }

  void deleteData(int index) {
    setState(() {
      DataStore.waterList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Water Tracker"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: addData,
        child: const Icon(Icons.add),
      ),

      body: DataStore.waterList.isEmpty
          ? const Center(
              child: Text(
                "No data yet\nPress + to add water",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: DataStore.waterList.length,
              itemBuilder: (_, index) {

                final data = DataStore.waterList[index];

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: const Icon(Icons.water_drop),

                    title: Text("${data.liter} L"),
                    subtitle: Text("${data.date} - ${getCategory(data.liter)}"),

                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => deleteData(index),
                    ),
                  ),
                );
              },
            ),
    );
  }
}