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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Name: $name",
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),
            Text(
              "Blood Group: $bloodGroup",
              style: const TextStyle(fontSize: 22),
            ),
          ],
        ),
      ),
    );
  }
}
