import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
        vertical: 100,
      ),
      child: Column(
        children: [
          const Text(
            "About Me",
            style: TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            "Passionate Flutter Developer",
            style: TextStyle(
              fontSize: 18,
              color: Colors.blueAccent,
            ),
          ),

          const SizedBox(height: 50),

          Container(
            constraints: const BoxConstraints(maxWidth: 1000),
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: Colors.white12,
              ),
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.blue,
                  child: Icon(
                    Icons.person,
                    color: Colors.white,
                    size: 60,
                  ),
                ),

                const SizedBox(height: 30),

                const Text(
                  "Hi, I'm Arjun Raj 👋",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  "I'm a Flutter Developer from India who loves creating beautiful, fast and scalable applications for Android, iOS and Web.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white70,
                    height: 1.8,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "My primary technologies include Flutter, Dart, Firebase, Riverpod, REST APIs and Responsive UI. I enjoy solving real-world problems through clean architecture and modern design.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.white60,
                    height: 1.8,
                  ),
                ),

                const SizedBox(height: 40),

                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 25,
                  runSpacing: 25,
                  children: const [
                    _StatCard(
                      number: "3+",
                      title: "Projects",
                    ),
                    _StatCard(
                      number: "8+",
                      title: "Technologies",
                    ),
                    _StatCard(
                      number: "100%",
                      title: "Dedication",
                    ),
                    _StatCard(
                      number: "24/7",
                      title: "Learning",
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String number;
  final String title;

  const _StatCard({
    required this.number,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      height: 120,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white12,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            number,
            style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}