import 'package:flutter/material.dart';

class DataPage extends StatelessWidget {
  final String name;
  final String bloodGroup;

  const DataPage({
    super.key,
    required this.name,
    required this.bloodGroup,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Your Information")),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.red.shade50,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ❌ Removed the cup/drop image here

              const SizedBox(height: 10),

              Text(
                "Name: $name",
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 15),

              Text(
                "Blood Group: $bloodGroup",
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
