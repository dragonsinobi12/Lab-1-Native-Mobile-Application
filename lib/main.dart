import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const StudentProfileApp());
}

class StudentProfileApp extends StatelessWidget {
  const StudentProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfilePage(),
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        fontFamily: 'Roboto',
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text('Student Profile'),
        centerTitle: true,
      ),
      body: Center(
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 55,
                  backgroundImage: NetworkImage(
                    'https://scontent.fbkk29-7.fna.fbcdn.net/v/t39.30808-6/340270071_927444728398189_3288974455923095488_n.jpg?_nc_cat=106&_nc_cb=99be929b-ad57045b&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=db1dUlkxa3IQ7kNvwEN8h-_&_nc_oc=AdkDx580vPUNA7o4F4nOxP5GWqsxdV--B29MzPEenZHjhSzhL2QumSvO2gBbfHdfd6c&_nc_zt=23&_nc_ht=scontent.fbkk29-7.fna&_nc_gid=LVaANDajzOMlOiOl8Qjrfw&oh=00_AfnW8MMnbuzjNvW_8nOASRVrfL3dDXEqKtK94H_OcltF5Q&oe=69471772', // เปลี่ยนเป็นรูปคุณ
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Ronnakit Sakeaw',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Student ID: 663450351-5',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 10),
                const Divider(),
                const ListTile(
                  leading: Icon(Icons.school),
                  title: Text('Computer and Information Science'),
                  subtitle: Text('Khon Kaen University, Nong Khai Campus'),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.code),
                      color: Colors.black,
                      onPressed: () =>
                          _launchUrl('https://github.com/dragonsinobi12'),
                    ),
                    IconButton(
                      icon: const Icon(Icons.facebook),
                      color: Colors.blue,
                      onPressed: () =>
                          _launchUrl('https://www.facebook.com/ronnakit.sakeow'),
                    ),
                    IconButton(
                      icon: const Icon(Icons.camera_alt),
                      color: Colors.purple,
                      onPressed: () =>
                          _launchUrl('https://www.instagram.com/pungpon_rnkllll/?hl=en'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
