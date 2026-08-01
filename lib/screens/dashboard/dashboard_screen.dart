import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff081229),

      appBar: AppBar(
        backgroundColor: const Color(0xff102A43),
        title: const Text(
          "CityEye AI",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "Welcome, Admin",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 25),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 1.4,

              children: const [

                DashboardCard("Cameras", "245", Icons.videocam, Colors.cyan),
                DashboardCard("Alerts", "12", Icons.warning, Colors.red),
                DashboardCard("Police", "24", Icons.local_police, Colors.blue),
                DashboardCard("Fire", "8", Icons.local_fire_department, Colors.orange),
                DashboardCard("Ambulance", "15", Icons.medical_services, Colors.green),
                DashboardCard("AI Accuracy", "98%", Icons.psychology, Colors.purple),

              ],
            ),

            const SizedBox(height: 30),

            const Text(
              "Recent Incidents",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            incidentTile(
              Icons.local_fire_department,
              "Fire Detected",
              "Railway Station",
              Colors.red,
            ),

            incidentTile(
              Icons.car_crash,
              "Accident",
              "National Highway",
              Colors.orange,
            ),

            incidentTile(
              Icons.security,
              "Theft Detected",
              "City Market",
              Colors.blue,
            ),

            incidentTile(
              Icons.groups,
              "Crowd Detected",
              "Bus Stand",
              Colors.purple,
            ),

          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xff102A43),
        selectedItemColor: Colors.cyan,
        unselectedItemColor: Colors.white60,

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: "Dashboard",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.videocam),
            label: "Cameras",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: "Alerts",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),

        ],
      ),
    );
  }

  static Widget incidentTile(
      IconData icon,
      String title,
      String location,
      Color color,
      ) {
    return Card(
      color: const Color(0xff102A43),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        subtitle: Text(location,
            style: const TextStyle(color: Colors.white70)),
        trailing: const Icon(Icons.arrow_forward_ios,
            color: Colors.white54, size: 16),
      ),
    );
  }
}

class DashboardCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const DashboardCard(
      this.title,
      this.value,
      this.icon,
      this.color, {
        super.key,
      });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xff102A43),
      elevation: 5,

      child: Padding(
        padding: const EdgeInsets.all(15),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Icon(icon, color: color, size: 35),

            const SizedBox(height: 10),

            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              title,
              style: const TextStyle(color: Colors.white70),
            ),

          ],
        ),
      ),
    );
  }
}