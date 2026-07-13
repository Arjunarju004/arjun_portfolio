import 'package:flutter/material.dart';

import 'animated_backgroud.dart';
import 'fade_in_widget.dart';
import 'sections/about_section.dart';
import 'sections/contact_section.dart';
import 'sections/hero_section.dart';
import 'sections/project_section.dart';
import 'sections/skill_section.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _showButton = false;
  final ScrollController _scrollController = ScrollController();

  final GlobalKey heroKey = GlobalKey();
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey skillsKey = GlobalKey();
  final GlobalKey projectsKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      if (_scrollController.offset > 500 && !_showButton) {
        setState(() {
          _showButton = true;
        });
      } else if (_scrollController.offset <= 500 && _showButton) {
        setState(() {
          _showButton = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void scrollTo(GlobalKey key) {
    final context = key.currentContext;

    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOut,
      );
    }
  }

  Widget navButton(String title, GlobalKey key) {
    return TextButton(
      onPressed: () => scrollTo(key),
      style: TextButton.styleFrom(
        foregroundColor: Colors.white,
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff09090B),
      extendBodyBehindAppBar: true,

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(90),
        child: LayoutBuilder(
          builder: (context, constraints) {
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
                        onTap: () => scrollTo(heroKey),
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
                        navButton("About", aboutKey),
                        navButton("Skills", skillsKey),
                        navButton("Projects", projectsKey),
                        navButton("Contact", contactKey),

                        const SizedBox(width: 15),

                        ElevatedButton(
                          onPressed: () => scrollTo(contactKey),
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
                          icon: const Icon(
                            Icons.menu,
                            color: Colors.white,
                          ),
                          color: const Color(0xff1A1A1A),
                          onSelected: (value) {
                            switch (value) {
                              case "About":
                                scrollTo(aboutKey);
                                break;
                              case "Skills":
                                scrollTo(skillsKey);
                                break;
                              case "Projects":
                                scrollTo(projectsKey);
                                break;
                              case "Contact":
                                scrollTo(contactKey);
                                break;
                              case "Hire":
                                scrollTo(contactKey);
                                break;
                            }
                          },
                          itemBuilder: (context) => const [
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
                            PopupMenuItem(
                              value: "Hire",
                              child: Text("Hire Me"),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: _showButton
          ? FloatingActionButton(
        backgroundColor: Colors.blue,
        elevation: 8,
        tooltip: "Back to Top",
        onPressed: () {
          _scrollController.animateTo(
            0,
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeInOut,
          );
        },
        child: const Icon(
          Icons.keyboard_arrow_up_rounded,
          color: Colors.white,
        ),
      )
          : null,

      body: Stack(
        children: [
          const AnimatedBackground(),

          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                Container(
                  key: heroKey,
                  child: const FadeInWidget(
                    child: HeroSection(),
                  ),
                ),

                Container(
                  key: aboutKey,
                  child: const FadeInWidget(
                    child: AboutSection(),
                  ),
                ),

                Container(
                  key: skillsKey,
                  child: const FadeInWidget(
                    child: SkillsSection(),
                  ),
                ),

                Container(
                  key: projectsKey,
                  child: const FadeInWidget(
                    child: ProjectsSection(),
                  ),
                ),

                Container(
                  key: contactKey,
                  child: const FadeInWidget(
                    child: ContactSection(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
