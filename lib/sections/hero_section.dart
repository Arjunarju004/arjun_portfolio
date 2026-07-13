import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../responsive.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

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
      constraints: const BoxConstraints(minHeight: 760),
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: Responsive.isMobile(context) ? 80 : 120,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(.12),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: Colors.greenAccent,
                  ),
                ),
                child: const Text(
                  "🟢 Available for Work",
                  style: TextStyle(
                    color: Colors.greenAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 40),

               Text(
                "Hello, I'm",
                style: TextStyle(
                  color: Colors.white60,
                    fontSize: Responsive.heroTitleSize(context),
                ),
              ),

              const SizedBox(height: 15),

              ShaderMask(
                shaderCallback: (bounds) {
                  return const LinearGradient(
                    colors: [
                      Color(0xff00C6FF),
                      Color(0xff7F5AF0),
                      Color(0xff00E5FF),
                    ],
                  ).createShader(bounds);
                },
                child: Text(
                  "Arjun Raj",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: Responsive.nameSize(context),
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.05),
                  borderRadius: BorderRadius.circular(30),
                ),
                child:Text(
                  "Flutter Developer • Kerala, India",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: Responsive.subtitleSize(context),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 30),
              SizedBox(
                width: Responsive.isMobile(context) ? double.infinity : 720,
                child:Text(
                  "Flutter Developer specializing in Android, iOS and Web applications using Flutter, Dart, Firebase, Provider and REST APIs. Passionate about creating responsive, scalable and user-friendly applications with clean architecture and modern UI design.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: Responsive.bodySize(context),
                    height: 1.8,
                  ),
                ),
              ),

              const SizedBox(height: 50),

              Wrap(
                alignment: WrapAlignment.center,
                spacing: 18,
                runSpacing: 18,
                children: [
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 18,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: _email,
                    icon: const Icon(Icons.email_outlined),
                    label: const Text("Contact Me"),
                  ),

                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(
                        color: Colors.white24,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 18,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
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
                      side: const BorderSide(
                        color: Colors.white24,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 18,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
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

              const SizedBox(height: 60),

              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.phone_android,
                    color: Colors.blueAccent,
                  ),
                  SizedBox(width: 8),
                  Text(
                    "Android",
                    style: TextStyle(color: Colors.white70),
                  ),

                  SizedBox(width: 25),

                  Icon(
                    Icons.language,
                    color: Colors.greenAccent,
                  ),
                  SizedBox(width: 8),
                  Text(
                    "Web",
                    style: TextStyle(color: Colors.white70),
                  ),

                  SizedBox(width: 25),

                  Icon(
                    Icons.cloud,
                    color: Colors.orange,
                  ),
                  SizedBox(width: 8),
                  Text(
                    "Firebase",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),

              const SizedBox(height: 70),

              const Icon(
                Icons.keyboard_double_arrow_down_rounded,
                color: Colors.white38,
                size: 40,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
