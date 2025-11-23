import 'package:flutter/material.dart';
import '../services/generator.dart';
import 'history_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  final Generator generator = Generator();
  final List<Map<String, String>> history = [];

  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  String? bloodType;

  Map<String, String>? currentSlot;

  final List<String> bloodTypes = ["A+", "A-", "B+", "B-", "O+", "O-", "AB+", "AB-"];

  void generateSlot() {
    if (_formKey.currentState!.validate() && bloodType != null) {
      setState(() {
        currentSlot = {
          "name": nameController.text,
          "age": ageController.text,
          "blood": bloodType!,
          "hospital": generator.getHospital(),
          "time": generator.getTime(),
        };
        history.add(currentSlot!);
      });
    }
  }

  void goToHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => HistoryPage(history: history)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Blood Donation"),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: "Name",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => value!.isEmpty ? "Enter name" : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: ageController,
                    decoration: const InputDecoration(
                      labelText: "Age",
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) =>
                        value!.isEmpty ? "Enter age" : null,
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "Blood Type",
                      border: OutlineInputBorder(),
                    ),
                    items: bloodTypes
                        .map((bt) =>
                            DropdownMenuItem(value: bt, child: Text(bt)))
                        .toList(),
                    onChanged: (val) => setState(() => bloodType = val),
                    validator: (value) =>
                        value == null ? "Select blood type" : null,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: generateSlot,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 15)),
                    child: const Text("Generate Slot"),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: goToHistory,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 15)),
                    child: const Text("View History"),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            if (currentSlot != null)
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        currentSlot!["name"]!,
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      Text("Age: ${currentSlot!["age"]}"),
                      Text("Blood Type: ${currentSlot!["blood"]}"),
                      const SizedBox(height: 10),
                      Text("Hospital: ${currentSlot!["hospital"]}"),
                      Text("Time: ${currentSlot!["time"]}"),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
