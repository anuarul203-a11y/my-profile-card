
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MiriamProfileApp());
}

class MiriamProfileApp extends StatelessWidget {
  const MiriamProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Miriam Profile Card',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F0E6),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF795548),
        ),
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> openEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'anuarul203@gmail.com',
      query: 'subject=Hello Miriam',
    );

    await launchUrl(emailUri);
  }

  Future<void> openLinkedIn() async {
    final Uri linkedInUri = Uri.parse(
      'https://www.linkedin.com/in/miriam-anusha-4730573aa/',
    );

    await launchUrl(
      linkedInUri,
      mode: LaunchMode.externalApplication,
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.bold,
          color: Color(0xFF5D4037),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final skills = ['Java', 'Python', 'C'];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF795548),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'My Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
            child: Card(
              elevation: 8,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Miriam's Profile Photo
                    CircleAvatar(
                      radius: 65,
                      backgroundColor: const Color(0xFFE8D5C4),
                      backgroundImage: const AssetImage(
                        'assets/images/miriam.jpeg',
                      ),
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      'Miriam Anusha A',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4E342E),
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'B.Tech Information Technology Student',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.brown,
                      ),
                    ),

                    const SizedBox(height: 25),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: sectionTitle('About Me'),
                    ),

                    const Text(
                      'I am an Information Technology student '
                      'interested in programming and learning '
                      'new technologies. I enjoy improving my '
                      'technical skills and building applications.',
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.6,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 22),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: sectionTitle('Education'),
                    ),

                    const ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        Icons.school,
                        color: Color(0xFF795548),
                        size: 30,
                      ),
                      title: Text(
                        'B.Tech Information Technology',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        'V.S.B. Engineering College, Karur',
                      ),
                    ),

                    const SizedBox(height: 18),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: sectionTitle('My Skills'),
                    ),

                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: skills.map((skill) {
                        return Chip(
                          label: Text(skill),
                          backgroundColor: const Color(0xFFE8D5C4),
                          labelStyle: const TextStyle(
                            color: Color(0xFF4E342E),
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: openEmail,
                        icon: const Icon(Icons.email),
                        label: const Text('Contact Me'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF795548),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.all(15),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: openLinkedIn,
                        icon: const Icon(Icons.link),
                        label: const Text('LinkedIn Profile'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF795548),
                          side: const BorderSide(
                            color: Color(0xFF795548),
                          ),
                          padding: const EdgeInsets.all(15),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
