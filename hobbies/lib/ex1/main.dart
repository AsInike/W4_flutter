import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:device_preview/device_preview.dart';

void main() => runApp(
  DevicePreview(enabled: !kReleaseMode, builder: (context) => MyApp()),
);

/// A small example app used by tests.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey[200],
        body: Padding(
          padding: const EdgeInsets.all(80),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              HobbyWidget(
                hobbyName: "Travelling",
                hobbyIcon: Icons.travel_explore,
              ),
              SizedBox(height: 20),
              HobbyWidget(hobbyName: "Skating", hobbyIcon: Icons.skateboarding),
              SizedBox(height: 20),
              HobbyWidget(hobbyName: "Music", hobbyIcon: Icons.music_note),
            ],
          ),
        ),
      ),
    );
  }
}

class HobbyWidget extends StatelessWidget {
  final String hobbyName;
  final IconData hobbyIcon;

  const HobbyWidget({
    super.key,
    required this.hobbyName,
    required this.hobbyIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1500,
      height: 120,
      padding: const EdgeInsets.all(40),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(80)),
        color: Colors.green,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Icon(hobbyIcon, color: Colors.white, size: 30.0),
          const SizedBox(width: 10),
          Text(
            hobbyName,
            style: const TextStyle(fontSize: 20, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
