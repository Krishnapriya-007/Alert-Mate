import 'package:flutter/material.dart';

class SosScreen extends StatefulWidget {
  const SosScreen({super.key});

  @override
  State<SosScreen> createState() => _SosScreenState();
}

class _SosScreenState extends State<SosScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;
  late Animation<double> animation;

  bool sending = false;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );

    animation = Tween<double>(
      begin: 1,
      end: 1.15,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ),
    );

    controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void triggerSOS() {

    setState(() {
      sending = true;
    });

    Future.delayed(const Duration(seconds: 3), () {

      setState(() {
        sending = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(

          backgroundColor: Colors.green,

          content: Text(
            "Emergency Alert Sent Successfully!",
          ),

        ),

      );

    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffFFF5F5),

      appBar: AppBar(
        title: const Text("Emergency SOS"),
        centerTitle: true,
      ),

      body: Center(

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            const Icon(
              Icons.warning_amber_rounded,
              color: Colors.red,
              size: 90,
            ),

            const SizedBox(height: 20),

            const Text(

              "Emergency Alert",

              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),

            ),

            const SizedBox(height: 10),

            const Text(

              "Press and hold the SOS button\nfor immediate assistance.",

              textAlign: TextAlign.center,

              style: TextStyle(
                color: Colors.grey,
                fontSize: 17,
              ),

            ),

            const SizedBox(height: 50),

            ScaleTransition(

              scale: animation,

              child: GestureDetector(

                onLongPress: triggerSOS,

                child: Container(

                  height: 220,
                  width: 220,

                  decoration: BoxDecoration(

                    color: Colors.red,

                    shape: BoxShape.circle,

                    boxShadow: [

                      BoxShadow(

                        color: Colors.red.withOpacity(.5),

                        blurRadius: 40,

                        spreadRadius: 10,

                      )

                    ],

                  ),

                  child: Center(

                    child: sending

                        ? const CircularProgressIndicator(
                            color: Colors.white,
                          )

                        : const Text(

                            "SOS",

                            style: TextStyle(

                              color: Colors.white,

                              fontSize: 50,

                              fontWeight: FontWeight.bold,

                            ),

                          ),

                  ),

                ),

              ),

            ),

            const SizedBox(height: 40),

            const Card(

              margin: EdgeInsets.symmetric(horizontal: 25),

              child: Padding(

                padding: EdgeInsets.all(20),

                child: Column(

                  children: [

                    ListTile(

                      leading: Icon(
                        Icons.location_on,
                        color: Colors.red,
                      ),

                      title: Text("Live Location"),

                      subtitle: Text(
                        "Automatically shared",
                      ),

                    ),

                    Divider(),

                    ListTile(

                      leading: Icon(
                        Icons.people,
                        color: Colors.blue,
                      ),

                      title: Text("Trusted Contacts"),

                      subtitle: Text(
                        "Alert will be sent",
                      ),

                    ),

                    Divider(),

                    ListTile(

                      leading: Icon(
                        Icons.sms,
                        color: Colors.green,
                      ),

                      title: Text("Emergency SMS"),

                      subtitle: Text(
                        "Sent instantly",
                      ),

                    ),

                  ],

                ),

              ),

            )

          ],

        ),

      ),

    );

  }

}