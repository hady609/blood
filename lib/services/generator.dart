import 'dart:math';

class Generator {
  final List<String> centers = [
    "Beirut College School",
    "Saint Joseph School",
    "Antonine School",
    "Mount Lebanon School",
    "Rafic Hariri School",
    "Red Cross School",
    "American Community School",
    "Collège Notre Dame"
  ];

  final Random random = Random();

  String getCenter() => centers[random.nextInt(centers.length)];

  String getTime() {
    final hour = random.nextInt(12) + 1;
    final minute = random.nextInt(60);
    final period = random.nextBool() ? "AM" : "PM";
    return "$hour:${minute.toString().padLeft(2,'0')} $period";
  }
}
