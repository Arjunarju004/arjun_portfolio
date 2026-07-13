import 'package:arjun_portfolio/hover_card.dart';
import 'package:flutter/material.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  final List<Map<String, dynamic>> skills = const [
    {
      "icon": Icons.flutter_dash,
      "title": "Flutter",
      "level": 95,
      "color": Colors.blue,
    },
    {
      "icon": Icons.code,
      "title": "Dart",
      "level": 90,
      "color": Colors.cyan,
    },
    {
      "icon": Icons.local_fire_department,
      "title": "Firebase",
      "level": 88,
      "color": Colors.orange,
    },
    {
      "icon": Icons.account_tree,
      "title": "Riverpod",
      "level": 85,
      "color": Colors.green,
    },
    {
      "icon": Icons.api,
      "title": "REST API",
      "level": 85,
      "color": Colors.purple,
    },
    {
      "icon": Icons.source,
      "title": "Git",
      "level": 90,
      "color": Colors.red,
    },
    {
      "icon": Icons.code_off,
      "title": "GitHub",
      "level": 90,
      "color": Colors.white,
    },
    {
      "icon": Icons.devices,
      "title": "Responsive UI",
      "level": 92,
      "color": Colors.teal,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return HoverCard(
        child:Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
        vertical: 90,
      ),
      child: Column(
        children: [
          const Text(
            "Skills & Technologies",
            style: TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            "Technologies I use to build modern applications",
            style: TextStyle(
              fontSize: 18,
              color: Colors.blueAccent,
            ),
          ),

          const SizedBox(height: 50),

          Wrap(
            spacing: 25,
            runSpacing: 25,
            alignment: WrapAlignment.center,
            children: skills.map((skill) {
              return Container(
                width: 220,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.05),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white12,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      skill["icon"],
                      size: 45,
                      color: skill["color"],
                    ),

                    const SizedBox(height: 18),

                    Text(
                      skill["title"],
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 18),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: (skill["level"] as int) / 100,
                        minHeight: 8,
                        backgroundColor: Colors.white10,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          skill["color"] as Color,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "${skill["level"]}%",
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    )
    );
  }
}
