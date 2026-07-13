import 'package:flutter/material.dart';

class ResponsiveAppBar extends StatelessWidget {
  final VoidCallback onHome;
  final VoidCallback onAbout;
  final VoidCallback onSkills;
  final VoidCallback onProjects;
  final VoidCallback onContact;

  const ResponsiveAppBar({
    super.key,
    required this.onHome,
    required this.onAbout,
    required this.onSkills,
    required this.onProjects,
    required this.onContact,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return SafeArea(
      child: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 10,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 25),
          constraints: const BoxConstraints(maxWidth: 1200),
          height: 65,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.08),
            borderRadius: BorderRadius.circular(50),
            border: Border.all(color: Colors.white12),
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: onHome,
                child: const Text(
                  "Arjun Raj",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),

              const Spacer(),

              if (!isMobile) ...[
                _navButton("About", onAbout),
                _navButton("Skills", onSkills),
                _navButton("Projects", onProjects),
                _navButton("Contact", onContact),

                const SizedBox(width: 15),

                ElevatedButton(
                  onPressed: onContact,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text("Hire Me"),
                ),
              ] else
                PopupMenuButton<String>(
                  color: const Color(0xff1A1A1A),
                  icon: const Icon(
                    Icons.menu,
                    color: Colors.white,
                  ),
                  onSelected: (value) {
                    switch (value) {
                      case "About":
                        onAbout();
                        break;
                      case "Skills":
                        onSkills();
                        break;
                      case "Projects":
                        onProjects();
                        break;
                      case "Contact":
                        onContact();
                        break;
                    }
                  },
                  itemBuilder: (_) => const [
                    PopupMenuItem(
                      value: "About",
                      child: Text("About"),
                    ),
                    PopupMenuItem(
                      value: "Skills",
                      child: Text("Skills"),
                    ),
                    PopupMenuItem(
                      value: "Projects",
                      child: Text("Projects"),
                    ),
                    PopupMenuItem(
                      value: "Contact",
                      child: Text("Contact"),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navButton(String text, VoidCallback onTap) {
    return TextButton(
      onPressed: onTap,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
        ),
      ),
    );
  }
}