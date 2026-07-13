import 'package:arjun_portfolio/hover_card.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return HoverCard(
        child: Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
        vertical: 90,
      ),
      child: Column(
        children: [
          const Text(
            "Featured Projects",
            style: TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            "Some of my recent Flutter applications",
            style: TextStyle(
              fontSize: 18,
              color: Colors.blueAccent,
            ),
          ),

          const SizedBox(height: 50),

          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: const [
              ProjectCard(
                icon: Icons.shopping_cart,
                iconColor: Colors.blue,
                title: "E-Commerce User App",
                description:
                "Flutter shopping application featuring authentication, product browsing, cart, wishlist and order management.",
                technologies:
                "Flutter • Firebase • Riverpod • REST API",
                githubUrl:
                "https://github.com/Arjunarju004/ecommerce-user-app",
              ),

              ProjectCard(
                icon: Icons.admin_panel_settings,
                iconColor: Colors.deepPurple,
                title: "E-Commerce Admin App",
                description:
                "Admin dashboard for managing products, users, categories and orders with Firebase.",
                technologies:
                "Flutter • Firebase • Admin Panel",
                githubUrl:
                "https://github.com/Arjunarju004/ecommerce-admin-app",
              ),

              ProjectCard(
                icon: Icons.local_shipping,
                iconColor: Colors.orange,
                title: "E-Commerce Delivery App",
                description:
                "Delivery partner application for order tracking, delivery updates and order management.",
                technologies:
                "Flutter • Firebase • Maps",
                githubUrl:
                "https://github.com/Arjunarju004/ecommerce-delivery-app",
              ),

              ProjectCard(
                icon: Icons.people,
                iconColor: Colors.green,
                title: "User Directory",
                description:
                "Responsive Flutter application using REST APIs with search functionality and clean architecture.",
                technologies:
                "Flutter • REST API • Responsive UI",
                githubUrl:
                "https://github.com/Arjunarju004/user_directory_app",
              ),
            ],
          ),
        ],
      ),
    )
    );
  }
}

class ProjectCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String description;
  final String technologies;
  final String githubUrl;

  const ProjectCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.description,
    required this.technologies,
    required this.githubUrl,
  });

  Future<void> _openGitHub(BuildContext context) async {
    final uri = Uri.parse(githubUrl);

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Unable to open GitHub repository"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 390,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: iconColor,
            size: 60,
          ),

          const SizedBox(height: 25),

          Text(
            title,
            style: const TextStyle(
              fontSize: 26,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 18),

          Text(
            description,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white70,
              height: 1.7,
            ),
          ),

          const SizedBox(height: 22),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              technologies,
              style: const TextStyle(
                color: Colors.blueAccent,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 30),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding:
                const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: () => _openGitHub(context),
              icon: const Icon(Icons.code),
              label: const Text(
                "View Source Code",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
