import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'sos_screen.dart';
import 'contacts_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF8F9FD),

      appBar: AppBar(

        automaticallyImplyLeading: false,

        title: const Text(
          "Alert Mate",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [

          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),

          const SizedBox(width: 8),

        ],

      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(

              "Hello Krishna 👋",

              style: TextStyle(

                fontSize: 28,
                fontWeight: FontWeight.bold,

              ),

            ),

            const SizedBox(height: 5),

            const Text(

              "Stay Safe, Stay Connected",

              style: TextStyle(

                color: Colors.grey,
                fontSize: 16,

              ),

            ),

            const SizedBox(height: 30),

            //----------------------------------
            // SOS BUTTON
            //----------------------------------

            Center(

              child: GestureDetector(

                onTap: () {

                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder: (_) => const SosScreen(),

                    ),

                  );

                },

                child: Container(

                  height: 220,

                  width: 220,

                  decoration: BoxDecoration(

                    color: Colors.red,

                    shape: BoxShape.circle,

                    boxShadow: [

                      BoxShadow(

                        color: Colors.red.withOpacity(.4),

                        blurRadius: 35,

                        spreadRadius: 8,

                      )

                    ],

                  ),

                  child: const Center(

                    child: Column(

                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [

                        Icon(

                          Icons.warning_rounded,

                          color: Colors.white,

                          size: 65,

                        ),

                        SizedBox(height: 10),

                        Text(

                          "SOS",

                          style: TextStyle(

                            color: Colors.white,

                            fontSize: 38,

                            fontWeight: FontWeight.bold,

                          ),

                        ),

                      ],

                    ),

                  ),

                ),

              ),

            ),

            const SizedBox(height: 30),

            //----------------------------------
            // LIVE LOCATION
            //----------------------------------

            Container(

              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius: BorderRadius.circular(20),

              ),

              child: Row(

                children: [

                  Container(

                    height: 60,

                    width: 60,

                    decoration: BoxDecoration(

                      color: Colors.red.shade50,

                      borderRadius: BorderRadius.circular(15),

                    ),

                    child: const Icon(

                      Icons.location_on,

                      color: Colors.red,

                      size: 32,

                    ),

                  ),

                  const SizedBox(width: 18),

                  const Expanded(

                    child: Column(

                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        Text(

                          "Live Location",

                          style: TextStyle(

                            fontWeight: FontWeight.bold,

                            fontSize: 18,

                          ),

                        ),

                        SizedBox(height: 5),

                        Text(

                          "PSG Tech, Coimbatore",

                          style: TextStyle(

                            color: Colors.grey,

                          ),

                        ),

                      ],

                    ),

                  ),

                  ElevatedButton(

                    onPressed: () {},

                    style: ElevatedButton.styleFrom(

                      backgroundColor: AppTheme.primaryColor,

                    ),

                    child: const Text(

                      "Share",

                      style: TextStyle(color: Colors.white),

                    ),

                  )

                ],

              ),

            ),

            const SizedBox(height: 25),

            //----------------------------------
            // QUICK ACTIONS
            //----------------------------------

            const Text(

              "Quick Actions",

              style: TextStyle(

                fontSize: 22,

                fontWeight: FontWeight.bold,

              ),

            ),

            const SizedBox(height: 15),

            Row(

              children: [

                Expanded(

                  child: actionCard(

                    Icons.local_police,

                    "Police",

                    Colors.blue,

                  ),

                ),

                const SizedBox(width: 12),

                Expanded(

                  child: actionCard(

                    Icons.local_hospital,

                    "Ambulance",

                    Colors.red,

                  ),

                ),

              ],

            ),

            const SizedBox(height: 12),

            Row(

              children: [

                Expanded(

                  child: actionCard(

                    Icons.fire_truck,

                    "Fire",

                    Colors.orange,

                  ),

                ),

                const SizedBox(width: 12),

                Expanded(

                  child: actionCard(

                    Icons.family_restroom,

                    "Guardian",

                    Colors.green,

                  ),

                ),

              ],

            ),

            const SizedBox(height: 25),