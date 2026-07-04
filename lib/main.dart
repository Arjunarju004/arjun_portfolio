import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Arjun Portfolio',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F0F0F),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white70),
        ),
      ),
      home: const PortfolioHome(),
    );
  }
}

class PortfolioHome extends StatefulWidget {
  const PortfolioHome({super.key});

  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  final ScrollController _controller = ScrollController();

  final aboutKey = GlobalKey();
  final skillsKey = GlobalKey();
  final projectKey = GlobalKey();
  final contactKey = GlobalKey();

  void scrollTo(GlobalKey key) {
    final context = key.currentContext;
    if (context == null) return;

    Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  void scrollTop() {
    _controller.animateTo(
      0,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F0F0F),
        elevation: 0,
        title: const Text("Arjun Portfolio"),
        actions: [
          TextButton(
            onPressed: scrollTop,
            child: const Text("Home", style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () {
              Future.delayed(const Duration(milliseconds: 50), () {
                scrollTo(aboutKey);
              });
            },
            child: const Text("About", style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () {
              Future.delayed(const Duration(milliseconds: 50), () {
                scrollTo(skillsKey);
              });
            },
            child: const Text("Skills", style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () {
              Future.delayed(const Duration(milliseconds: 50), () {
                scrollTo(projectKey);
              });
            },
            child: const Text("Projects", style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () {
              Future.delayed(const Duration(milliseconds: 50), () {
                scrollTo(contactKey);
              });
            },
            child: const Text("Contact", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),

      body: SingleChildScrollView(
        controller: _controller,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            const SizedBox(height: 90),

            // HERO
            Column(
              children: [
                const Text(
                  "Hi, I'm",
                  style: TextStyle(fontSize: 20, color: Colors.grey),
                ),

                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [Colors.blue, Colors.purple, Colors.cyan],
                  ).createShader(bounds),
                  child: const Text(
                    "Arjun",
                    style: TextStyle(
                      fontSize: 52,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Flutter Developer | E-Commerce Systems | Mobile & Web Apps",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: Colors.grey),
                ),
              ],
            ),

            const SizedBox(height: 70),

            // ABOUT
            Container(
              key: aboutKey,
              child: const _SectionTitle("About Me"),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
              child: Text(
                "I am a Flutter developer focused on building scalable real-world applications "
                    "including multi-role e-commerce systems with User, Admin, and Delivery modules.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white70,
                  height: 1.6,
                ),
              ),
            ),

            const SizedBox(height: 60),

            // SKILLS
            Container(
              key: skillsKey,
              child: const _SectionTitle("Skills"),
            ),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 10,
              runSpacing: 10,
              children: const [
                _SkillChip("Flutter"),
                _SkillChip("Dart"),
                _SkillChip("Firebase"),
                _SkillChip("REST API"),
                _SkillChip("Riverpod"),
                _SkillChip("UI/UX"),
              ],
            ),

            const SizedBox(height: 60),

            // PROJECTS
            Container(
              key: projectKey,
              child: const _SectionTitle("Projects"),
            ),

            const _ProjectCard(
              title: "E-Commerce App",
              desc: "Multi-role system with User, Admin & Delivery modules",
            ),

            const _ProjectCard(
              title: "User Directory App",
              desc: "Manage users with search, clean UI and structured list system",
            ),

            const SizedBox(height: 60),

            // CONTACT
            Container(
              key: contactKey,
              child: const _SectionTitle("Contact"),
            ),

            const SizedBox(height: 10),

            const Text(
              "Email: arjun@example.com",
              style: TextStyle(color: Colors.white70),
            ),

            const Text(
              "GitHub: github.com/arjun",
              style: TextStyle(color: Colors.white70),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        letterSpacing: 1,
      ),
    );
  }
}

class _SkillChip extends StatelessWidget {
  final String text;
  const _SkillChip(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white12),
      ),
      child: Text(text),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final String title;
  final String desc;

  const _ProjectCard({
    required this.title,
    required this.desc,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            desc,
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}