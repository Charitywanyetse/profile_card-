import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(ProfileCardApp());
}

class ProfileCardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Profile Card App"),
          centerTitle: true,
          backgroundColor: Colors.blueAccent,
        ),
        body: ProfileCard(), // <-- removed const
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  ProfileCard({super.key});

  final String whatsappNumber = "256706192292";
  final String phoneNumber = "+256394859960";
  final String emailAddress = "wanyetsecharity@gmail.com";

  void openWhatsApp() async {
    final url = Uri.parse("https://wa.me/$whatsappNumber");
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      print("Could not launch WhatsApp");
    }
  }

  void callPhone() async {
    final Uri callUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(callUri)) {
      await launchUrl(callUri);
    } else {
      print("Could not launch phone call");
    }
  }

  void sendEmail() async {
    final Uri emailUri = Uri(scheme: 'mailto', path: emailAddress);
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      print("Could not launch email");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 700,
        height: 450,
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage("assets/images/profile.jpg"),
                ),
                const SizedBox(height: 10),
                const Text(
                  "WANYETSE CHARITY",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent,
                  ),
                ),
                const Text(
                  "Mobile App Developer",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 20),
                const Divider(thickness: 1),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.phone, color: Colors.blueAccent),
                      onPressed: callPhone,
                      tooltip: "Call",
                    ),
                    const SizedBox(width: 10),
                    InkWell(onTap: callPhone, child: Text(phoneNumber)),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const FaIcon(FontAwesomeIcons.whatsapp,
                          color: Colors.green),
                      onPressed: openWhatsApp,
                      tooltip: "Chat on WhatsApp",
                    ),
                    const SizedBox(width: 10),
                    InkWell(
                        onTap: openWhatsApp,
                        child: const Text("+256 746230684")),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.email, color: Colors.blueAccent),
                      onPressed: sendEmail,
                      tooltip: "Send Email",
                    ),
                    const SizedBox(width: 10),
                    InkWell(onTap: sendEmail, child: Text(emailAddress)),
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
