import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  Future<void> _email() async {
    final uri = Uri(
      scheme: "mailto",
      path: "arj.raj004@gmail.com",
      queryParameters: {
        "subject": "Job Opportunity",
      },
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
        vertical: 90,
      ),
      child: Column(
        children: [
          const Text(
            "Let's Work Together",
            style: TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            "Have a project or job opportunity?\nI'd love to hear from you.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              color: Colors.white70,
            ),
          ),

          const SizedBox(height: 50),

          Container(
            constraints: const BoxConstraints(maxWidth: 800),
            padding: const EdgeInsets.all(35),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.05),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: Colors.white12),
            ),
            child: Column(
              children: [
                ListTile(
                  onTap: _email,
                  leading: const CircleAvatar(
                    backgroundColor: Colors.blue,
                    child: Icon(
                      Icons.email,
                      color: Colors.white,
                    ),
                  ),
                  title: const Text(
                    "Email",
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: const Text(
                    "arj.raj004@gmail.com",
                    style: TextStyle(color: Colors.white70),
                  ),
                  trailing: const Icon(
                    Icons.open_in_new,
                    color: Colors.blueAccent,
                  ),
                ),

                const Divider(color: Colors.white24),

                ListTile(
                  onTap: () => _open(
                    "https://github.com/Arjunarju004",
                  ),
                  leading: const CircleAvatar(
                    backgroundColor: Colors.black,
                    child: Icon(
                      Icons.code,
                      color: Colors.white,
                    ),
                  ),
                  title: const Text(
                    "GitHub",
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: const Text(
                    "github.com/Arjunarju004",
                    style: TextStyle(color: Colors.white70),
                  ),
                  trailing: const Icon(
                    Icons.open_in_new,
                    color: Colors.blueAccent,
                  ),
                ),

                const Divider(color: Colors.white24),

                ListTile(
                  onTap: () => _open(
                    "https://www.linkedin.com/in/arjunraj004",
                  ),
                  leading: const CircleAvatar(
                    backgroundColor: Colors.blueAccent,
                    child: Icon(
                      Icons.work,
                      color: Colors.white,
                    ),
                  ),
                  title: const Text(
                    "LinkedIn",
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: const Text(
                    "linkedin.com/in/arjunraj004",
                    style: TextStyle(color: Colors.white70),
                  ),
                  trailing: const Icon(
                    Icons.open_in_new,
                    color: Colors.blueAccent,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 50),

          Wrap(
            alignment: WrapAlignment.center,
            spacing: 20,
            runSpacing: 20,
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 18,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _email,
                icon: const Icon(Icons.email_outlined),
                label: const Text("Email Me"),
              ),

              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: Colors.white24),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 18,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => _open(
                  "https://github.com/Arjunarju004",
                ),
                icon: const Icon(Icons.code),
                label: const Text("GitHub"),
              ),

              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: Colors.white24),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 18,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => _open(
                  "https://www.linkedin.com/in/arjunraj004",
                ),
                icon: const Icon(Icons.work_outline),
                label: const Text("LinkedIn"),
              ),
            ],
          ),

          const SizedBox(height: 80),

          const Divider(color: Colors.white12),

          const SizedBox(height: 20),

          const Text(
            "© 2026 Arjun Raj • Built with Flutter",
            style: TextStyle(
              color: Colors.white54,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}