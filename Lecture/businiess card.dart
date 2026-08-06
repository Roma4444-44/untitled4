import 'package:flutter/material.dart';
class BusinessCard extends StatefulWidget {
  const BusinessCard({super.key});
  State<BusinessCard> createState() => _BusinessCardState();
}
class _BusinessCardState extends State<BusinessCard> {
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text("Business Card"),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          width: 350,
          height: 700,
          decoration: BoxDecoration(
            color: const Color(0xff11141B),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 70,
                backgroundImage: const AssetImage("assets/profile.jpg"),
              ),
              const SizedBox(height: 20),
              const Text(
                "Ahmed Mohamed",
                style: TextStyle(
                  fontSize: 28,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Flutter Developer",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xffD6B34C),
                ),
              ),
              const SizedBox(height: 20),
              const Divider(
                color: Color(0xff6F5A24),
                thickness: 1,
                indent: 30,
                endIndent: 30,
              ),
              const SizedBox(height: 20),
              infoCard(
                Icons.phone,
                "+20 100 123 4567",
                "Mobile",
              ),
              const SizedBox(height: 12),
              infoCard(
                Icons.email,
                "ahmed@email.com",
                "Email",
              ),
              const SizedBox(height: 12),
              infoCard(
                Icons.location_on,
                "Alexandria, Egypt",
                "Location",
              ),
              const SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  socialIcon(Icons.facebook),
                  const SizedBox(width: 20),
                  socialIcon(Icons.link),
                  const SizedBox(width: 20),
                  socialIcon(Icons.favorite),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget infoCard(IconData icon, String title, String subtitle) {
    return Container(
      width: 300,
      height: 70,
      decoration: BoxDecoration(
        color: const Color(0xff1B1E26),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          const SizedBox(width: 15),
          CircleAvatar(
            radius: 25,
            backgroundColor: const Color(0xff11141B),
            child: Icon(
              icon,
              color: const Color(0xffD6B34C),
            ),
          ),
          const SizedBox(width: 20),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  Widget socialIcon(IconData icon) {
    return CircleAvatar(
      radius: 28,
      backgroundColor: const Color(0xff11141B),
      child: Icon(
        icon,
        color: const Color(0xffD6B34C),
      ),
    );
  }
}
