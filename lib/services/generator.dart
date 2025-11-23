import 'dart:math';

class Generator {
  final List<String> hospitals = [
    "Saint George Hospital",
    "City Medical Center",
    "Rafic Hariri Hospital",
    "Beirut General Hospital",
    "Red Cross Center",
    "Mount Lebanon Hospital",
    "Al Zahraa Hospital",
    "Rasoul Aazam Hospital"
  ];

  final Random random = Random();

  String getHospital() => hospitals[random.nextInt(hospitals.length)];

  String getTime() {
    final hour = random.nextInt(12) + 1;
    final minute = random.nextInt(60);
    final period = random.nextBool() ? "AM" : "PM";
    return "$hour:${minute.toString().padLeft(2,'0')} $period";
  }
}
