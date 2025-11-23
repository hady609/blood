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
  final TextEditingController amountController = TextEditingController();

  Map<String, String>? currentDonation;

  void generateDonation() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        currentDonation = {
          "name": nameController.text,
          "age": ageController.text,
          "amount": amountController.text,
          "center": generator.getCenter(),
          "time": generator.getTime(),
        };
        history.add(currentDonation!);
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
        title: const Text("Money Donation"),
        backgroundColor: Colors.green[700],
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Motivational speech before donation
            const Text(
              "Your contribution matters! Even a small donation can make a big difference in someone's life. 💚",
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // Form for user input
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
                    validator: (value) =>
                        value!.isEmpty ? "Enter your name" : null,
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
                        value!.isEmpty ? "Enter your age" : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: amountController,
                    decoration: const InputDecoration(
                      labelText: "Donation Amount (USD)",
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) =>
                        value!.isEmpty ? "Enter donation amount" : null,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: generateDonation,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[700],
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 15)),
                    child: const Text("Donate"),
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

            // Display donation card with thank you message
            if (currentDonation != null)
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        "Thank you for your donation! 💚",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.green[700]),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Name: ${currentDonation!["name"]}",
                        style: const TextStyle(fontSize: 16),
                      ),
                      Text(
                        "Age: ${currentDonation!["age"]}",
                        style: const TextStyle(fontSize: 16),
                      ),
                      Text(
                        "Donation Amount: \$${currentDonation!["amount"]}",
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Donation Center: ${currentDonation!["center"]}",
                        style: const TextStyle(fontSize: 16),
                      ),
                      Text(
                        "Scheduled Time: ${currentDonation!["time"]}",
                        style: const TextStyle(fontSize: 16),
                      ),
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
