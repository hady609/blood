import 'package:flutter/material.dart';
import 'data_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedBloodGroup = "A+";
  final List<String> bloodGroups = [
    "A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-"
  ];

  TextEditingController controller = TextEditingController();
  String name = "";

  // Online images (cup/drop removed)
  final String topImage =
      "https://images.unsplash.com/photo-1584515933487-779824d29309?w=800";

  final String hospitalImage =
      "https://images.unsplash.com/photo-1586773860418-d37222d8fce3?w=800";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Blood Donation App")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Top image (kept)
            Image.network(topImage, height: 180, fit: BoxFit.cover),

            const SizedBox(height: 20),

            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Enter Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Select Blood Group",
              ),
              initialValue: selectedBloodGroup,
              items: bloodGroups.map((group) {
                return DropdownMenuItem(
                  value: group,
                  child: Text(group),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedBloodGroup = value!;
                });
              },
            ),

            const SizedBox(height: 25),

            // ❌ Removed the cup/drop image here

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                setState(() {
                  name = controller.text;
                });

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DataPage(
                      name: name,
                      bloodGroup: selectedBloodGroup,
                    ),
                  ),
                );
              },
              child: const Text(
                "Continue",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),

            const SizedBox(height: 30),

            // Bottom image (kept)
            Image.network(hospitalImage, height: 100),
          ],
        ),
      ),
    );
  }
}
